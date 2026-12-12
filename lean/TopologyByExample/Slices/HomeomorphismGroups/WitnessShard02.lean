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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.WheelAdditionalProperties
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
private noncomputable abbrev sp0 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp1 := (ℕ → Bool) ⊕ (Circle × unitInterval)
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
  propLogic88 _ _ _ Shared01.fact46 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := condition0
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact42 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := condition0
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact40 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := condition0
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact35 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := condition0
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic88 _ _ _ Shared01.fact51 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic76 _ _ _ Shared01.fact45 Shared01.fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact49 fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact10 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact51 fact10 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact59 Shared01.fact48 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic89 _ _ _ _ fact8 fact11 fact12 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact47 Shared01.fact43 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact35 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic15 _ _ _ fact19 fact14 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h48 : Nonempty ℝ := condition0
  have _h49 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic90 _ _ _ Shared00.fact48 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact60 Shared01.fact49 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h58 : Nonempty ℝ := condition0
  have _h59 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic91 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact52 Shared01.fact44 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic38 _ _ Shared00.fact43 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h67 : Nonempty ℝ := condition0
  have _h68 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic91 _ _ _ Shared01.fact41 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic32 _ _ _ Shared00.fact61 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition31 : Nonempty Circle := by
  have h73 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty unitInterval := by
  have h75 : Nonempty unitInterval := inferInstance
  exact h75
private theorem fact33 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h74 : Nonempty Circle := condition31
  have _h76 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h79 : Nonempty Circle := condition31
  have _h80 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact18 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h83 : Nonempty Circle := condition31
  have _h84 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact16 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h87 : Nonempty Circle := condition31
  have _h88 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h91 : Nonempty Circle := condition31
  have _h92 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact38 : CompactSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact5 Shared00.fact85 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact39 : T2Space (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact29 Shared00.fact87 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic12 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact42 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact43 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact41 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact45 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem fact46 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact7 Shared00.fact90 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic15 _ _ _ fact46 fact41 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact48 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h111 : Nonempty Circle := condition31
  have _h112 : Nonempty unitInterval := condition32
  propLogic92 _ _ _ Shared02.fact21 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact50 : SecondCountableTopology Circle :=
  propLogic12 _ _ _ Shared02.fact22 Shared02.fact27 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact51 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact52 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact53 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic12 _ _ _ fact50 fact52 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact54 : CountablyCompactSpace Circle :=
  propLogic2 _ _ Shared02.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact55 : RegularSpace Circle :=
  propLogic2 _ _ Shared02.fact22 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact56 : BaireSpace Circle :=
  propLogic76 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact57 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact58 : LocallyCompactSpace unitInterval :=
  propLogic32 _ _ _ fact57 Shared00.fact85 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact59 : TopologyByExample.KCSpace unitInterval :=
  propLogic0 _ _ Shared00.fact87 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact60 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact61 : BaireSpace (Circle × unitInterval) :=
  have _h136 : Nonempty Circle := condition31
  have _h137 : Nonempty unitInterval := condition32
  propLogic93 _ _ _ _ _ _ _ fact56 fact58 fact60 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic94 _ _ _ _ _ fact46 fact53 fact61 fact41 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic9 _ _ fact42 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact64 : T1Space (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact30 Shared00.fact94 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact65 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact22 Shared00.fact86 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact66 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h147 : Nonempty unitInterval := condition32
  propLogic38 _ _ Shared02.fact10 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact67 : ¬(Finite (Circle × unitInterval)) :=
  have _h150 : Nonempty Circle := condition31
  have _h151 : Nonempty unitInterval := condition32
  propLogic95 _ _ _ Shared02.fact17 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact68 : T0Space (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared02.fact28 Shared00.fact102 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic66 _ _ _ Shared03.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact70 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic66 _ _ _ Shared03.fact25 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact71 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic66 _ _ _ Shared03.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact72 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic66 _ _ _ Shared03.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact73 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic66 _ _ _ Shared03.fact24 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact74 : CompactSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact10 fact38 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact75 : T2Space (sp1) :=
  propLogic68 _ _ _ Shared03.fact13 fact39 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact76 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic12 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact77 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic96 _ _ _ Shared03.fact74 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact78 : LocallyConnectedSpace Circle :=
  propLogic2 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact79 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact80 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty (ℕ → Bool) := by
  have h180 : Nonempty (ℕ → Bool) := inferInstance
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty (Circle × unitInterval) := by
  have h183 : Nonempty Circle := condition31
  let : Nonempty Circle := h183
  have h184 : Nonempty unitInterval := condition32
  let : Nonempty unitInterval := h184
  have h182 : Nonempty (Circle × unitInterval) := inferInstance
  exact h182
private theorem fact83 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h181 : Nonempty (ℕ → Bool) := condition81
  have _h185 : Nonempty (Circle × unitInterval) := condition82
  propLogic97 _ _ _ fact77 fact80 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact83 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact85 : ¬(PreconnectedSpace (sp1)) :=
  have _h191 : Nonempty (ℕ → Bool) := condition81
  have _h192 : Nonempty (Circle × unitInterval) := condition82
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact86 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h196 : Nonempty Circle := condition31
  have _h197 : Nonempty unitInterval := condition32
  propLogic95 _ _ _ Shared02.fact32 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact87 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic70 _ _ _ fact86 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact88 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic60 _ _ _ fact85 fact87 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact89 : ¬(DiscreteTopology (sp1)) :=
  propLogic71 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact90 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic48 _ _ _ fact85 fact89 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic1 _ _ _ Shared03.fact26 fact45 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic70 _ _ _ fact47 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic72 _ _ _ Shared03.fact28 fact48 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact95 : SecondCountableTopology (sp1) :=
  propLogic68 _ _ _ Shared03.fact34 fact53 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact96 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic98 _ _ _ fact95 fact92 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact84 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact98 : T1Space (sp1) :=
  propLogic68 _ _ _ Shared03.fact37 fact64 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact99 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact29 fact65 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact100 : ¬(Finite (sp1)) :=
  propLogic71 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact101 : T0Space (sp1) :=
  propLogic68 _ _ _ Shared03.fact4 fact68 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact102 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic66 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact103 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact104 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact106 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic67 _ _ _ fact37 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact107 : CompactSpace (sp0) :=
  propLogic68 _ _ _ Shared01.fact1 fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact108 : T2Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact2 fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact109 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic12 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact110 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic19 _ _ _ Shared01.fact12 Shared01.fact26 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h246 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h246
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h247 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition111
  have _h248 : Nonempty (Circle × unitInterval) := condition82
  propLogic97 _ _ _ fact110 fact80 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact112 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact114 : ¬(PreconnectedSpace (sp0)) :=
  have _h254 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition111
  have _h255 : Nonempty (Circle × unitInterval) := condition82
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact115 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic70 _ _ _ fact86 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact116 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic60 _ _ _ fact114 fact115 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact117 : ¬(DiscreteTopology (sp0)) :=
  propLogic71 _ _ _ Shared01.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact118 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic48 _ _ _ fact114 fact117 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact119 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic1 _ _ _ Shared01.fact24 fact45 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact120 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic70 _ _ _ fact47 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact121 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic72 _ _ _ Shared01.fact25 fact48 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact122 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact120 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact123 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic71 _ _ _ Shared01.fact18 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact124 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic20 _ _ fact123 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact125 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact113 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact126 : T1Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact31 fact64 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact127 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic71 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact128 : ¬(Finite (sp0)) :=
  propLogic71 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact129 : T0Space (sp0) :=
  propLogic68 _ _ _ Shared01.fact32 fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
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
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact33, fact34, fact35, fact36, fact37, fact40, fact41, fact42, fact43, fact44, fact45, fact47, fact48, fact49, fact62, fact63, fact64, fact39, fact38, fact46, fact65, fact66, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_true fact39) (dec_true fact38) (dec_true fact46) (dec_true fact65) (dec_false fact66) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, fact68, realises57⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact69, fact70, fact71, fact72, fact73, fact76, fact83, fact84, fact88, fact90, fact91, fact92, fact93, fact94, fact96, fact97, fact98, fact75, fact74, fact85, fact99, fact89, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_true fact76) (dec_false fact83) (dec_false fact84) (dec_false fact88) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact75) (dec_true fact74) (dec_false fact85) (dec_true fact99) (dec_false fact89) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact101, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact109, fact112, fact113, fact116, fact118, fact119, fact120, fact121, fact122, fact124, fact125, fact126, fact108, fact107, fact114, fact127, fact117, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact109) (dec_false fact112) (dec_false fact113) (dec_false fact116) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_false fact125) (dec_true fact126) (dec_true fact108) (dec_true fact107) (dec_false fact114) (dec_false fact127) (dec_false fact117) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact129, realises71⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
