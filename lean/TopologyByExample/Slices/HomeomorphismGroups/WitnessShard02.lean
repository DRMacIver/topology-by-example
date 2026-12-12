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
public import TopologyByExample.Operators.OpenExtension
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp1 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact4 : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
private theorem fact5 : TopologyByExample.BihomogeneousSpace (sp1) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact6 : TopologyByExample.HomogeneousSpace (sp1) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have h12 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h12
  (by
    let X := ℝ
    let h_uncountable := h12
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact8 : ¬(Countable (sp1)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic5 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp1)))
private theorem fact10 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.cocountableReal_slh
private theorem fact11 : T1Space (sp1) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact12 : T0Space (sp1) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp1)))
private theorem fact13 : ¬(DiscreteTopology (sp1)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic3 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp1)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp1)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
private theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := TopologyByExample.HomeoGroups.cocountableReal_cdh
private theorem fact20 : ¬(TopologyByExample.SoberSpace (sp1)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact21 : ¬(T2Space (sp1)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp1)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic14 _ _ _ fact12 fact21 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact23 : TopologyByExample.AnticompactSpace (sp1) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact24 : ¬(Finite (sp1)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact25 : ¬(CompactSpace (sp1)) :=
  propLogic8 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp1)))
private theorem fact26 : PreirreducibleSpace (sp1) :=
  have h40 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h40
  (by
    let X := ℝ
    let h_uncountable := h40
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
private theorem fact27 : TopologyByExample.StronglyConnectedSpace (sp1) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (sp1)))
private theorem fact28 : PreconnectedSpace (sp1) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp1)))
private theorem fact29 : LindelofSpace (sp1) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact30 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic15 _ _ _ fact29 fact7 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition31 : Nonempty ℝ := by
  have h47 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h49 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h49
private theorem fact33 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h48 : Nonempty ℝ := condition31
  have _h50 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic85 _ _ _ Shared02.fact41 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h53 : Nonempty ℝ := condition31
  have _h54 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic85 _ _ _ Shared02.fact37 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h57 : Nonempty ℝ := condition31
  have _h58 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic85 _ _ _ Shared02.fact35 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h61 : Nonempty ℝ := condition31
  have _h62 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic85 _ _ _ Shared02.fact30 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h65 : Nonempty ℝ := condition31
  have _h66 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic85 _ _ _ Shared02.fact46 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact38 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic71 _ _ _ Shared02.fact40 Shared02.fact47 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact39 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact81 fact38 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact40 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact41 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact83 fact41 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact91 Shared02.fact43 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic86 _ _ _ _ fact39 fact42 fact43 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact47 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact46 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact79 Shared02.fact38 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact50 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact67 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic23 _ _ _ fact50 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h93 : Nonempty ℝ := condition31
  have _h94 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic87 _ _ _ Shared00.fact80 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact55 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact56 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact92 Shared02.fact44 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact57 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h103 : Nonempty ℝ := condition31
  have _h104 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic88 _ _ _ Shared02.fact32 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact58 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact84 Shared02.fact39 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact59 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h109 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic9 _ _ Shared00.fact75 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact60 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h112 : Nonempty ℝ := condition31
  have _h113 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic88 _ _ _ Shared02.fact36 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact61 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic22 _ _ _ Shared00.fact93 Shared02.fact45 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty Circle := by
  have h118 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty unitInterval := by
  have h120 : Nonempty unitInterval := inferInstance
  exact h120
private theorem fact64 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h119 : Nonempty Circle := condition62
  have _h121 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact24 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h124 : Nonempty Circle := condition62
  have _h125 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact18 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h128 : Nonempty Circle := condition62
  have _h129 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact16 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h132 : Nonempty Circle := condition62
  have _h133 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h136 : Nonempty Circle := condition62
  have _h137 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact69 : CompactSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact5 Shared03.fact75 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact70 : T2Space (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact27 Shared03.fact77 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic13 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact74 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact75 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact72 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem fact77 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact7 Shared03.fact80 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic23 _ _ _ fact77 fact72 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact79 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h156 : Nonempty Circle := condition62
  have _h157 : Nonempty unitInterval := condition63
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic6 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact81 : SecondCountableTopology Circle :=
  propLogic13 _ _ _ Shared01.fact22 Shared01.fact25 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact82 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact83 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact84 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic13 _ _ _ fact81 fact83 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact85 : CountablyCompactSpace Circle :=
  propLogic0 _ _ Shared01.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact86 : RegularSpace Circle :=
  propLogic0 _ _ Shared01.fact22 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact87 : BaireSpace Circle :=
  propLogic71 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact88 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact89 : LocallyCompactSpace unitInterval :=
  propLogic22 _ _ _ fact88 Shared03.fact75 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact90 : TopologyByExample.KCSpace unitInterval :=
  propLogic4 _ _ Shared03.fact77 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact91 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact92 : BaireSpace (Circle × unitInterval) :=
  have _h181 : Nonempty Circle := condition62
  have _h182 : Nonempty unitInterval := condition63
  propLogic90 _ _ _ _ _ _ _ fact87 fact89 fact91 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact93 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic91 _ _ _ _ _ fact77 fact84 fact92 fact72 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact95 : T1Space (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact28 Shared03.fact84 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact96 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact22 Shared03.fact76 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact97 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h192 : Nonempty unitInterval := condition63
  propLogic9 _ _ Shared01.fact10 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact98 : ¬(Finite (Circle × unitInterval)) :=
  have _h195 : Nonempty Circle := condition62
  have _h196 : Nonempty unitInterval := condition63
  propLogic92 _ _ _ Shared01.fact17 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact99 : T0Space (Circle × unitInterval) :=
  propLogic13 _ _ _ Shared01.fact26 Shared03.fact92 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic47 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp1)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact9 («conditional_rule.open-extension-countable-homeo» (X := (sp1)))
private theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact14 («conditional_rule.open-extension-abelian-homeo» (X := (sp1)))
private theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact2 («conditional_rule.open-extension-torsion-homeo» (X := (sp1)))
private theorem fact105 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic47 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty (sp1) := by
  have h214 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h214
  have h213 : Nonempty (sp1) := (by
    let X := ℝ
    let h_uncountable := h214
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h213
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h215 : Nonempty (sp1) := condition106
  propLogic93 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp1)))
private theorem fact108 : T0Space (sp0) :=
  propLogic1 _ _ fact12 («conditional_rule.open-extension-t0» (X := (sp1)))
private theorem fact109 : ¬(T1Space (sp0)) :=
  have _h221 : Nonempty (sp1) := condition106
  propLogic53 _ («conditional_rule.open-extension-not-t1» (X := (sp1)))
private theorem fact110 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact112 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact113 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic1 _ _ fact16 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp1)))
private theorem fact114 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h231 : Nonempty (sp1) := condition106
  propLogic94 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp1)))
private theorem fact115 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-hfpp» (X := (sp1)))
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact117 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic47 _ _ fact7 («conditional_rule.open-extension-separable» (X := (sp1)))
private theorem fact118 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic66 _ _ fact117 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact119 : ¬(T2Space (sp0)) :=
  have _h243 : Nonempty (sp1) := condition106
  propLogic53 _ («conditional_rule.open-extension-not-t2» (X := (sp1)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ _ fact108 fact119 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact121 : CompactSpace (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-compact» (X := (sp1)))
private theorem fact122 : PreconnectedSpace (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-connected» (X := (sp1)))
private theorem fact123 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h251 : Nonempty (sp1) := condition106
  propLogic53 _ («conditional_rule.open-extension-not-metrizable» (X := (sp1)))
private theorem fact124 : ¬(DiscreteTopology (sp0)) :=
  have _h254 : Nonempty (sp1) := condition106
  propLogic53 _ («conditional_rule.open-extension-not-discrete» (X := (sp1)))
private theorem fact125 : ¬(Finite (sp0)) :=
  propLogic47 _ _ fact24 («conditional_rule.open-extension-finite» (X := (sp1)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic96 _ _ _ Shared00.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact127 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared00.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact128 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared00.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact129 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared00.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact130 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared00.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact131 : CompactSpace (sp2) :=
  propLogic77 _ _ _ Shared00.fact10 fact69 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact132 : T2Space (sp2) :=
  propLogic77 _ _ _ Shared00.fact36 fact70 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact133 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic13 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact134 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic97 _ _ _ Shared03.fact9 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact135 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ Shared01.fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact136 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact137 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic13 _ _ _ fact135 fact136 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty (ℕ → Bool) := by
  have h283 : Nonempty (ℕ → Bool) := inferInstance
  exact h283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty (Circle × unitInterval) := by
  have h286 : Nonempty Circle := condition62
  let : Nonempty Circle := h286
  have h287 : Nonempty unitInterval := condition63
  let : Nonempty unitInterval := h287
  have h285 : Nonempty (Circle × unitInterval) := inferInstance
  exact h285
private theorem fact140 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h284 : Nonempty (ℕ → Bool) := condition138
  have _h288 : Nonempty (Circle × unitInterval) := condition139
  propLogic98 _ _ _ fact134 fact137 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact141 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact142 : ¬(PreconnectedSpace (sp2)) :=
  have _h294 : Nonempty (ℕ → Bool) := condition138
  have _h295 : Nonempty (Circle × unitInterval) := condition139
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact143 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h299 : Nonempty Circle := condition62
  have _h300 : Nonempty unitInterval := condition63
  propLogic92 _ _ _ Shared01.fact30 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact144 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic76 _ _ _ fact143 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact145 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic55 _ _ _ fact142 fact144 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact146 : ¬(DiscreteTopology (sp2)) :=
  propLogic99 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact147 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic48 _ _ _ fact142 fact146 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact148 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ _ Shared00.fact22 fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact149 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic76 _ _ _ fact78 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact150 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic100 _ _ _ Shared00.fact24 fact79 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact151 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact149 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact152 : SecondCountableTopology (sp2) :=
  propLogic77 _ _ _ Shared00.fact31 fact84 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact153 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic101 _ _ _ fact152 fact149 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact154 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact155 : T1Space (sp2) :=
  propLogic77 _ _ _ Shared00.fact35 fact95 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact156 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic77 _ _ _ Shared00.fact26 fact96 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact157 : ¬(Finite (sp2)) :=
  propLogic99 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact158 : T0Space (sp2) :=
  propLogic77 _ _ _ Shared00.fact4 fact99 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1, fact3, fact9, fact14, fact2, fact0, fact6, fact5, fact4, fact15, fact16, fact17, fact18, fact10, fact19, fact22, fact11, fact21, fact25, fact28, fact30, fact13, fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false fact1) (dec_false fact3) (dec_false fact9) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact6) (dec_true fact5) (dec_true fact4) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact10) (dec_true fact19) (dec_false fact22) (dec_true fact11) (dec_false fact21) (dec_false fact25) (dec_true fact28) (dec_false fact30) (dec_false fact13) (dec_false fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact12, realises4⟩
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact33, fact34, fact35, fact36, fact37, fact44, fact45, fact46, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact43, fact57, fact50, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_true fact43) (dec_false fact57) (dec_true fact50) (dec_true fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact61, realises10⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact64, fact65, fact66, fact67, fact68, fact71, fact72, fact73, fact74, fact75, fact76, fact78, fact79, fact80, fact93, fact94, fact95, fact70, fact69, fact77, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact70) (dec_true fact69) (dec_true fact77) (dec_true fact96) (dec_false fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, fact99, realises57⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact107, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact118, fact120, fact109, fact119, fact121, fact122, fact123, fact124, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_true fact118) (dec_false fact120) (dec_false fact109) (dec_false fact119) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact108, realises60⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact126, fact127, fact128, fact129, fact130, fact133, fact140, fact141, fact145, fact147, fact148, fact149, fact150, fact151, fact153, fact154, fact155, fact132, fact131, fact142, fact156, fact146, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact133) (dec_false fact140) (dec_false fact141) (dec_false fact145) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_true fact132) (dec_true fact131) (dec_false fact142) (dec_true fact156) (dec_false fact146) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact158, realises63⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
