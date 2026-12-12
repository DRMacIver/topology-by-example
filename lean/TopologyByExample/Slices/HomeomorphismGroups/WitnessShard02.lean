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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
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
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ (Circle × unitInterval)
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
  propLogic88 _ _ _ Shared01.fact70 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := condition0
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact66 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := condition0
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact64 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := condition0
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact59 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := condition0
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact75 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic77 _ _ _ Shared01.fact69 Shared01.fact76 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact85 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact10 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact87 fact10 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact95 Shared01.fact72 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic89 _ _ _ _ fact8 fact11 fact12 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact83 Shared01.fact67 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact71 Shared01.fact63 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ _ fact19 fact14 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h48 : Nonempty ℝ := condition0
  have _h49 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic90 _ _ _ Shared00.fact84 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact96 Shared01.fact73 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h58 : Nonempty ℝ := condition0
  have _h59 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic91 _ _ _ Shared01.fact61 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact88 Shared01.fact68 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic9 _ _ Shared00.fact79 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h67 : Nonempty ℝ := condition0
  have _h68 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic91 _ _ _ Shared01.fact65 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic23 _ _ _ Shared00.fact97 Shared01.fact74 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared01.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared01.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared01.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared01.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic66 _ _ _ Shared01.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty Unit := by
  have h83 : Nonempty Unit := inferInstance
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty Circle := by
  have h85 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h85
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h84 : Nonempty Unit := condition36
  have _h86 : Nonempty Circle := condition37
  propLogic92 _ _ _ _ _ Shared02.fact59 Shared02.fact57 Shared01.fact8 Shared01.fact23 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nontrivial Circle := by
  have h90 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h90
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h89 : Nonempty Unit := condition36
  have _h91 : Nontrivial Circle := condition39
  propLogic73 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact77 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact42 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h97 : Nonempty Unit := condition36
  have _h98 : Nonempty Circle := condition37
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact43 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic57 _ _ _ fact42 fact43 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact45 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic44 _ _ _ fact42 fact45 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic31 _ _ _ Shared02.fact65 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact68 Shared01.fact29 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h112 : Nonempty Unit := condition36
  have _h113 : Nonempty Circle := condition37
  propLogic93 _ _ _ _ Shared02.fact59 Shared02.fact66 Shared01.fact23 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic31 _ _ _ Shared02.fact72 Shared01.fact28 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic31 _ _ _ Shared02.fact60 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact53 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact75 Shared01.fact34 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact74 Shared01.fact7 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact56 Shared01.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact56 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact67 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact57 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact58 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic67 _ _ _ Shared02.fact73 Shared01.fact33 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty unitInterval := by
  have h135 : Nonempty unitInterval := inferInstance
  exact h135
private theorem fact60 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h134 : Nonempty Circle := condition37
  have _h136 : Nonempty unitInterval := condition59
  propLogic24 _ _ _ Shared01.fact31 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h139 : Nonempty Circle := condition37
  have _h140 : Nonempty unitInterval := condition59
  propLogic24 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h143 : Nonempty Circle := condition37
  have _h144 : Nonempty unitInterval := condition59
  propLogic24 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h147 : Nonempty Circle := condition37
  have _h148 : Nonempty unitInterval := condition59
  propLogic24 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact64 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic19 _ _ _ Shared01.fact38 Shared01.fact56 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ Shared01.fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact69 : SecondCountableTopology Circle :=
  propLogic19 _ _ _ Shared01.fact6 Shared01.fact32 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact70 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact71 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact72 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic19 _ _ _ fact69 fact71 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact73 : CountablyCompactSpace Circle :=
  propLogic0 _ _ Shared01.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact74 : RegularSpace Circle :=
  propLogic0 _ _ Shared01.fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact75 : BaireSpace Circle :=
  propLogic77 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact76 : LocallyCompactSpace unitInterval :=
  propLogic23 _ _ _ Shared01.fact46 Shared01.fact37 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact77 : TopologyByExample.KCSpace unitInterval :=
  propLogic4 _ _ Shared01.fact51 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact78 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact79 : BaireSpace (Circle × unitInterval) :=
  have _h180 : Nonempty Circle := condition37
  have _h181 : Nonempty unitInterval := condition59
  propLogic94 _ _ _ _ _ _ _ fact75 fact76 fact78 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic95 _ _ _ _ _ Shared01.fact41 fact72 fact79 Shared01.fact45 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact81 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic7 _ _ fact65 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact82 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic19 _ _ _ Shared01.fact6 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact83 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h189 : Nonempty unitInterval := condition59
  propLogic9 _ _ Shared01.fact13 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact84 : ¬(Finite (Circle × unitInterval)) :=
  have _h192 : Nonempty Circle := condition37
  have _h193 : Nonempty unitInterval := condition59
  propLogic25 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic65 _ _ _ Shared00.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ Shared00.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact87 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ Shared00.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact88 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ Shared00.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact89 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic65 _ _ _ Shared00.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact90 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared00.fact10 Shared01.fact38 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact91 : T2Space (sp0) :=
  propLogic67 _ _ _ Shared00.fact36 Shared01.fact56 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact92 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic19 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact93 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic96 _ _ _ Shared03.fact8 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty (ℕ → Bool) := by
  have h214 : Nonempty (ℕ → Bool) := inferInstance
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty (Circle × unitInterval) := by
  have h217 : Nonempty Circle := condition37
  let : Nonempty Circle := h217
  have h218 : Nonempty unitInterval := condition59
  let : Nonempty unitInterval := h218
  have h216 : Nonempty (Circle × unitInterval) := inferInstance
  exact h216
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h215 : Nonempty (ℕ → Bool) := condition94
  have _h219 : Nonempty (Circle × unitInterval) := condition95
  propLogic68 _ _ _ fact93 Shared01.fact48 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact98 : ¬(PreconnectedSpace (sp0)) :=
  have _h225 : Nonempty (ℕ → Bool) := condition94
  have _h226 : Nonempty (Circle × unitInterval) := condition95
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact99 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic69 _ _ _ Shared01.fact58 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic57 _ _ _ fact98 fact99 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact101 : ¬(DiscreteTopology (sp0)) :=
  propLogic70 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic44 _ _ _ fact98 fact101 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact103 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic31 _ _ _ Shared00.fact22 Shared01.fact42 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact104 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic69 _ _ _ Shared01.fact49 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact105 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic72 _ _ _ Shared00.fact24 Shared01.fact44 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact104 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact107 : SecondCountableTopology (sp0) :=
  propLogic67 _ _ _ Shared00.fact31 fact72 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic97 _ _ _ fact107 fact104 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact97 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact110 : T1Space (sp0) :=
  propLogic67 _ _ _ Shared00.fact35 Shared01.fact55 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact111 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic67 _ _ _ Shared00.fact26 fact82 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact112 : ¬(Finite (sp0)) :=
  propLogic70 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact113 : T0Space (sp0) :=
  propLogic67 _ _ _ Shared00.fact4 Shared01.fact54 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact2, fact3, fact4, fact5, fact6, fact13, fact14, fact15, fact16, fact17, fact18, fact20, fact21, fact22, fact23, fact24, fact25, fact12, fact26, fact19, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_true fact12) (dec_false fact26) (dec_true fact19) (dec_true fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact30, realises10⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact38, fact40, fact41, fact44, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact42, fact56, fact45, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact38) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_true fact55) (dec_false fact42) (dec_true fact56) (dec_false fact45) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact58, realises20⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact60, fact61, fact62, fact63, Shared01.fact57, fact64, Shared01.fact45, fact65, fact66, fact67, Shared01.fact42, Shared01.fact49, Shared01.fact44, fact68, fact80, fact81, Shared01.fact55, Shared01.fact56, Shared01.fact38, Shared01.fact41, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false Shared01.fact57) (dec_true fact64) (dec_false Shared01.fact45) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true Shared01.fact42) (dec_false Shared01.fact49) (dec_false Shared01.fact44) (dec_false fact68) (dec_false fact80) (dec_false fact81) (dec_true Shared01.fact55) (dec_true Shared01.fact56) (dec_true Shared01.fact38) (dec_true Shared01.fact41) (dec_true fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared01.fact54, realises57⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact85, fact86, fact87, fact88, fact89, fact92, fact96, fact97, fact100, fact102, fact103, fact104, fact105, fact106, fact108, fact109, fact110, fact91, fact90, fact98, fact111, fact101, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact92) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact91) (dec_true fact90) (dec_false fact98) (dec_true fact111) (dec_false fact101) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact113, realises63⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
