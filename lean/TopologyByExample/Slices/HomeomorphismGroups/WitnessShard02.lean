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
public import TopologyByExample.Spaces.CocountableReals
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
public import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.DomainTheorySeedValues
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KCSquare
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
private noncomputable abbrev sp1 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private theorem fact0 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic89 _ _ _ _ Shared00.fact41 Shared00.fact43 Shared00.fact45 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp1)))
private theorem fact1 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic4 _ _ Shared00.fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
private theorem fact3 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.cocountableReal_cdh
private theorem fact4 : ¬(TopologyByExample.SoberSpace (sp1)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact5 : ¬(T2Space (sp1)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp1)))
private theorem fact6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic16 _ _ _ Shared00.fact43 fact5 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact7 : TopologyByExample.AnticompactSpace (sp1) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact8 : TopologyByExample.KCSquare (sp1) :=
  propLogic26 _ _ _ Shared00.fact42 fact7 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (sp1)))
private theorem fact9 : ¬(CompactSpace (sp1)) :=
  propLogic39 _ _ _ fact8 fact5 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (sp1)))
private theorem fact10 : PreirreducibleSpace (sp1) :=
  have h17 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h17
  (by
    let X := ℝ
    let h_uncountable := h17
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
private theorem fact11 : TopologyByExample.StronglyConnectedSpace (sp1) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (sp1)))
private theorem fact12 : PreconnectedSpace (sp1) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp1)))
private theorem fact13 : LindelofSpace (sp1) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic17 _ _ _ fact13 Shared00.fact49 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty ℝ := by
  have h24 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h26 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h26
private theorem fact17 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h25 : Nonempty ℝ := condition15
  have _h27 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic90 _ _ _ Shared01.fact49 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h30 : Nonempty ℝ := condition15
  have _h31 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic90 _ _ _ Shared01.fact42 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h34 : Nonempty ℝ := condition15
  have _h35 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic90 _ _ _ Shared01.fact40 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h38 : Nonempty ℝ := condition15
  have _h39 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic90 _ _ _ Shared01.fact35 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h42 : Nonempty ℝ := condition15
  have _h43 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic90 _ _ _ Shared01.fact53 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact108 Shared01.fact48 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact23 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact24 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact25 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact110 fact24 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact116 Shared01.fact50 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic46 _ _ _ _ fact22 fact25 fact26 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact29 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact28 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact30 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact29 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact32 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact106 Shared01.fact43 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact33 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact93 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic36 _ _ _ fact33 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact35 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h68 : Nonempty ℝ := condition15
  have _h69 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic91 _ _ _ Shared00.fact107 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact37 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact38 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic8 _ _ fact29 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact39 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact117 Shared01.fact51 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact40 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h78 : Nonempty ℝ := condition15
  have _h79 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic92 _ _ _ Shared01.fact37 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact41 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact111 Shared01.fact44 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h84 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic10 _ _ Shared00.fact102 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h87 : Nonempty ℝ := condition15
  have _h88 : Nonempty (Set.Ico (0 : ℝ) 1) := condition16
  propLogic92 _ _ _ Shared01.fact41 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact44 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic35 _ _ _ Shared00.fact118 Shared01.fact52 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty Circle := by
  have h93 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty unitInterval := by
  have h95 : Nonempty unitInterval := inferInstance
  exact h95
private theorem fact47 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h94 : Nonempty Circle := condition45
  have _h96 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h99 : Nonempty Circle := condition45
  have _h100 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact18 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h103 : Nonempty Circle := condition45
  have _h104 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact16 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact50 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h107 : Nonempty Circle := condition45
  have _h108 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h111 : Nonempty Circle := condition45
  have _h112 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact52 : CompactSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact5 Shared02.fact82 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact53 : T2Space (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact29 Shared02.fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact54 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic5 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact55 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact56 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact57 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact59 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem fact60 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact7 Shared02.fact87 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic36 _ _ _ fact60 fact55 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h131 : Nonempty Circle := condition45
  have _h132 : Nonempty unitInterval := condition46
  propLogic93 _ _ _ Shared02.fact21 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ fact61 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact64 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ Shared02.fact5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
private theorem fact65 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic27 _ _ _ Shared02.fact22 fact64 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
private theorem fact66 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ Shared02.fact82 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact67 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic27 _ _ _ Shared02.fact83 fact66 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
private theorem fact68 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact69 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact27 Shared02.fact98 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact70 : LocallyCompactSpace Circle :=
  propLogic35 _ _ _ Shared02.fact13 Shared02.fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
private theorem fact71 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact72 : LocallyCompactSpace unitInterval :=
  propLogic35 _ _ _ fact71 Shared02.fact82 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact73 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ fact70 fact72 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic94 _ _ _ _ _ _ fact68 fact69 fact60 fact73 fact56 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic8 _ _ fact56 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact76 : T1Space (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact30 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact77 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact22 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact78 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h163 : Nonempty unitInterval := condition46
  propLogic10 _ _ Shared02.fact10 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact79 : ¬(Finite (Circle × unitInterval)) :=
  have _h166 : Nonempty Circle := condition45
  have _h167 : Nonempty unitInterval := condition46
  propLogic95 _ _ _ Shared02.fact17 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact80 : T0Space (Circle × unitInterval) :=
  propLogic5 _ _ _ Shared02.fact28 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic68 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact82 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic68 _ _ _ Shared00.fact25 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic68 _ _ _ Shared00.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic68 _ _ _ Shared00.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic68 _ _ _ Shared00.fact24 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact86 : CompactSpace (sp2) :=
  propLogic70 _ _ _ Shared00.fact10 fact52 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact87 : T2Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact13 fact53 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic5 _ _ _ fact86 fact87 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact89 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic96 _ _ _ Shared03.fact9 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact90 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact91 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact92 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic5 _ _ _ fact90 fact91 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty (ℕ → Bool) := by
  have h196 : Nonempty (ℕ → Bool) := inferInstance
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty (Circle × unitInterval) := by
  have h199 : Nonempty Circle := condition45
  let : Nonempty Circle := h199
  have h200 : Nonempty unitInterval := condition46
  let : Nonempty unitInterval := h200
  have h198 : Nonempty (Circle × unitInterval) := inferInstance
  exact h198
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h197 : Nonempty (ℕ → Bool) := condition93
  have _h201 : Nonempty (Circle × unitInterval) := condition94
  propLogic97 _ _ _ fact89 fact92 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic8 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact97 : ¬(PreconnectedSpace (sp2)) :=
  have _h207 : Nonempty (ℕ → Bool) := condition93
  have _h208 : Nonempty (Circle × unitInterval) := condition94
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact98 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h212 : Nonempty Circle := condition45
  have _h213 : Nonempty unitInterval := condition46
  propLogic95 _ _ _ Shared02.fact32 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact99 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic72 _ _ _ fact98 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic62 _ _ _ fact97 fact99 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact101 : ¬(DiscreteTopology (sp2)) :=
  propLogic73 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ fact97 fact101 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact103 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic13 _ _ _ Shared00.fact26 fact59 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact104 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic72 _ _ _ fact61 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact105 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic74 _ _ _ Shared00.fact28 fact62 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact107 : SecondCountableTopology Circle :=
  propLogic5 _ _ _ Shared02.fact22 Shared02.fact27 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact108 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact109 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact110 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic5 _ _ _ fact107 fact109 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact111 : SecondCountableTopology (sp2) :=
  propLogic70 _ _ _ Shared00.fact34 fact110 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact112 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic98 _ _ _ fact111 fact104 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact113 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact114 : T1Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact37 fact76 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact115 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic70 _ _ _ Shared00.fact29 fact77 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact116 : ¬(Finite (sp2)) :=
  propLogic73 _ _ _ Shared00.fact23 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact117 : T0Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact4 fact80 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact118 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic68 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact119 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact120 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact121 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic68 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact122 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact123 : CompactSpace (sp0) :=
  propLogic70 _ _ _ Shared01.fact1 fact52 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact124 : T2Space (sp0) :=
  propLogic70 _ _ _ Shared01.fact2 fact53 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact125 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic5 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact126 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic22 _ _ _ Shared01.fact12 Shared01.fact26 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h268 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h268
private theorem fact128 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h269 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition127
  have _h270 : Nonempty (Circle × unitInterval) := condition94
  propLogic97 _ _ _ fact126 fact92 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact128 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact130 : ¬(PreconnectedSpace (sp0)) :=
  have _h276 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition127
  have _h277 : Nonempty (Circle × unitInterval) := condition94
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact131 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic72 _ _ _ fact98 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact132 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic62 _ _ _ fact130 fact131 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact133 : ¬(DiscreteTopology (sp0)) :=
  propLogic73 _ _ _ Shared01.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact134 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact130 fact133 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact135 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic13 _ _ _ Shared01.fact24 fact59 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact136 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic72 _ _ _ fact61 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact137 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic74 _ _ _ Shared01.fact25 fact62 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact138 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact136 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact139 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic73 _ _ _ Shared01.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact140 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic23 _ _ fact139 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact129 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact142 : T1Space (sp0) :=
  propLogic70 _ _ _ Shared01.fact31 fact76 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact143 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic73 _ _ _ Shared01.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact144 : ¬(Finite (sp0)) :=
  propLogic73 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact145 : T0Space (sp0) :=
  propLogic70 _ _ _ Shared01.fact32 fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨Shared00.fact57, Shared00.fact55, Shared00.fact52, Shared00.fact46, Shared00.fact54, Shared00.fact44, Shared00.fact51, Shared00.fact48, Shared00.fact47, fact0, Shared00.fact56, fact1, fact2, Shared00.fact41, fact3, fact6, Shared00.fact42, fact5, fact9, fact12, fact14, Shared00.fact45, Shared00.fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false Shared00.fact57) (dec_false Shared00.fact55) (dec_false Shared00.fact52) (dec_false Shared00.fact46) (dec_false Shared00.fact54) (dec_false Shared00.fact44) (dec_true Shared00.fact51) (dec_true Shared00.fact48) (dec_true Shared00.fact47) (dec_false fact0) (dec_true Shared00.fact56) (dec_true fact1) (dec_false fact2) (dec_true Shared00.fact41) (dec_true fact3) (dec_false fact6) (dec_true Shared00.fact42) (dec_false fact5) (dec_false fact9) (dec_true fact12) (dec_false fact14) (dec_false Shared00.fact45) (dec_false Shared00.fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, Shared00.fact43, realises4⟩
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact17, fact18, fact19, fact20, fact21, fact27, fact28, fact29, fact30, fact31, fact32, fact34, fact35, fact36, fact37, fact38, fact39, fact26, fact40, fact33, fact41, fact42, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_true fact26) (dec_false fact40) (dec_true fact33) (dec_true fact41) (dec_false fact42) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact44, realises10⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact47, fact48, fact49, fact50, fact51, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact62, fact63, fact74, fact75, fact76, fact53, fact52, fact60, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact53) (dec_true fact52) (dec_true fact60) (dec_true fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, fact80, realises57⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact81, fact82, fact83, fact84, fact85, fact88, fact95, fact96, fact100, fact102, fact103, fact104, fact105, fact106, fact112, fact113, fact114, fact87, fact86, fact97, fact115, fact101, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact88) (dec_false fact95) (dec_false fact96) (dec_false fact100) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_true fact87) (dec_true fact86) (dec_false fact97) (dec_true fact115) (dec_false fact101) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact117, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact125, fact128, fact129, fact132, fact134, fact135, fact136, fact137, fact138, fact140, fact141, fact142, fact124, fact123, fact130, fact143, fact133, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact125) (dec_false fact128) (dec_false fact129) (dec_false fact132) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact140) (dec_false fact141) (dec_true fact142) (dec_true fact124) (dec_true fact123) (dec_false fact130) (dec_false fact143) (dec_false fact133) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact145, realises71⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
