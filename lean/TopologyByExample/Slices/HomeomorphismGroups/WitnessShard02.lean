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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp2 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact4 : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
private theorem fact5 : TopologyByExample.BihomogeneousSpace (sp2) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact6 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have h12 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h12
  (by
    let X := ℝ
    let h_uncountable := h12
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact8 : ¬(Countable (sp2)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact9 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic8 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp2)))
private theorem fact10 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.cocountableReal_slh
private theorem fact11 : T1Space (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact12 : T0Space (sp2) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp2)))
private theorem fact13 : ¬(DiscreteTopology (sp2)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic38 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic89 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp2)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp2)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
private theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.cocountableReal_cdh
private theorem fact20 : ¬(TopologyByExample.SoberSpace (sp2)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact21 : ¬(T2Space (sp2)) :=
  propLogic11 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic16 _ _ _ fact12 fact21 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact23 : TopologyByExample.AnticompactSpace (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact24 : TopologyByExample.KCSquare (sp2) :=
  propLogic12 _ _ _ fact11 fact23 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (sp2)))
private theorem fact25 : ¬(CompactSpace (sp2)) :=
  propLogic30 _ _ _ fact24 fact21 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (sp2)))
private theorem fact26 : PreirreducibleSpace (sp2) :=
  have h40 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h40
  (by
    let X := ℝ
    let h_uncountable := h40
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
private theorem fact27 : TopologyByExample.StronglyConnectedSpace (sp2) :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (sp2)))
private theorem fact28 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp2)))
private theorem fact29 : LindelofSpace (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact30 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic6 _ _ _ fact29 fact7 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp2)))
private theorem fact31 : ¬(Finite (sp2)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty ℝ := by
  have h49 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h51 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h51
private theorem fact34 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h50 : Nonempty ℝ := condition32
  have _h52 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic90 _ _ _ Shared02.fact82 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h55 : Nonempty ℝ := condition32
  have _h56 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic90 _ _ _ Shared02.fact78 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h59 : Nonempty ℝ := condition32
  have _h60 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic90 _ _ _ Shared02.fact76 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h63 : Nonempty ℝ := condition32
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic90 _ _ _ Shared02.fact67 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h67 : Nonempty ℝ := condition32
  have _h68 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic90 _ _ _ Shared02.fact86 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact39 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact82 Shared02.fact81 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact40 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact41 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact84 fact41 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact90 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic91 _ _ _ _ fact39 fact42 fact43 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact47 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact46 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact80 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact50 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact68 Shared02.fact75 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic29 _ _ _ fact50 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h93 : Nonempty ℝ := condition32
  have _h94 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic92 _ _ _ Shared01.fact81 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact66 Shared02.fact73 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic21 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact56 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact57 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact91 Shared02.fact84 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact58 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h105 : Nonempty ℝ := condition32
  have _h106 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic93 _ _ _ Shared02.fact69 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact59 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact85 Shared02.fact70 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact60 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h111 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic17 _ _ Shared01.fact76 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact61 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h114 : Nonempty ℝ := condition32
  have _h115 : Nonempty (Set.Ico (0 : ℝ) 1) := condition33
  propLogic93 _ _ _ Shared02.fact77 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact62 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic15 _ _ _ Shared01.fact92 Shared02.fact85 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact63 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic48 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact9 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact14 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact2 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact68 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic48 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty (sp2) := by
  have h133 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h133
  have h132 : Nonempty (sp2) := (by
    let X := ℝ
    let h_uncountable := h133
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h132
private theorem fact70 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h134 : Nonempty (sp2) := condition69
  propLogic94 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact71 : T0Space (sp0) :=
  propLogic36 _ _ fact12 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact72 : ¬(T1Space (sp0)) :=
  have _h140 : Nonempty (sp2) := condition69
  propLogic53 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact74 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact73 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact75 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact70 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic36 _ _ fact16 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact77 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h150 : Nonempty (sp2) := condition69
  propLogic95 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact78 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact79 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact77 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact80 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic48 _ _ fact7 («conditional_rule.open-extension-separable» (X := (sp2)))
private theorem fact81 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact80 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact82 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h162 : Nonempty (sp2) := condition69
  propLogic53 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact84 : ¬(T2Space (sp0)) :=
  have _h166 : Nonempty (sp2) := condition69
  propLogic53 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact85 : CompactSpace (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact86 : PreconnectedSpace (sp0) :=
  propLogic96 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact87 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h173 : Nonempty (sp2) := condition69
  propLogic53 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact88 : ¬(DiscreteTopology (sp0)) :=
  have _h176 : Nonempty (sp2) := condition69
  propLogic53 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact89 : ¬(Finite (sp0)) :=
  propLogic48 _ _ fact31 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact90 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic68 _ _ _ Shared02.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact91 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic68 _ _ _ Shared02.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic68 _ _ _ Shared02.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact93 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic68 _ _ _ Shared02.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic68 _ _ _ Shared02.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact95 : CompactSpace (sp3) :=
  propLogic70 _ _ _ Shared02.fact10 Shared01.fact2 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact96 : T2Space (sp3) :=
  propLogic70 _ _ _ Shared02.fact36 Shared01.fact33 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact97 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic27 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact98 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic97 _ _ _ Shared03.fact9 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact99 : LocallyConnectedSpace Circle :=
  propLogic1 _ _ Shared01.fact22 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact100 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ Shared01.fact114 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact101 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic27 _ _ _ fact99 fact100 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty (ℕ → Bool) := by
  have h205 : Nonempty (ℕ → Bool) := inferInstance
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty Circle := by
  have h208 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty unitInterval := by
  have h210 : Nonempty unitInterval := inferInstance
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty (Circle × unitInterval) := by
  have h209 : Nonempty Circle := condition103
  let : Nonempty Circle := h209
  have h211 : Nonempty unitInterval := condition104
  let : Nonempty unitInterval := h211
  have h207 : Nonempty (Circle × unitInterval) := inferInstance
  exact h207
private theorem fact106 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h206 : Nonempty (ℕ → Bool) := condition102
  have _h212 : Nonempty (Circle × unitInterval) := condition105
  propLogic98 _ _ _ fact98 fact101 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact107 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact108 : ¬(PreconnectedSpace (sp3)) :=
  have _h218 : Nonempty (ℕ → Bool) := condition102
  have _h219 : Nonempty (Circle × unitInterval) := condition105
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact109 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h223 : Nonempty Circle := condition103
  have _h224 : Nonempty unitInterval := condition104
  propLogic88 _ _ _ Shared00.fact58 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact110 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic72 _ _ _ fact109 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic55 _ _ _ fact108 fact110 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact112 : ¬(DiscreteTopology (sp3)) :=
  propLogic73 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact113 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic49 _ _ _ fact108 fact112 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact114 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic45 _ _ _ Shared02.fact22 Shared01.fact9 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact115 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic72 _ _ _ Shared01.fact21 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact116 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic74 _ _ _ Shared02.fact24 Shared01.fact16 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact117 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact115 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact118 : SecondCountableTopology Circle :=
  propLogic27 _ _ _ Shared01.fact18 Shared01.fact23 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact119 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact120 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact121 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic27 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact122 : SecondCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared02.fact31 fact121 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact123 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic23 _ _ _ fact122 fact115 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact125 : T1Space (sp3) :=
  propLogic70 _ _ _ Shared02.fact35 Shared01.fact32 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact126 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic70 _ _ _ Shared02.fact26 Shared01.fact20 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact127 : ¬(Finite (sp3)) :=
  propLogic73 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact128 : T0Space (sp3) :=
  propLogic70 _ _ _ Shared02.fact4 Shared01.fact29 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact129 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact130 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact131 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact132 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact133 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic69 _ _ _ Shared01.fact35 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact134 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared00.fact1 Shared01.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact135 : T2Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact2 Shared01.fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact136 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic27 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact137 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ Shared00.fact12 Shared00.fact26 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition138 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h279 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h279
private theorem fact139 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h280 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition138
  have _h281 : Nonempty (Circle × unitInterval) := condition105
  propLogic98 _ _ _ fact137 fact101 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact140 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact141 : ¬(PreconnectedSpace (sp1)) :=
  have _h287 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition138
  have _h288 : Nonempty (Circle × unitInterval) := condition105
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact142 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic72 _ _ _ fact109 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact143 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact141 fact142 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact144 : ¬(DiscreteTopology (sp1)) :=
  propLogic73 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact145 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic49 _ _ _ fact141 fact144 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact146 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic45 _ _ _ Shared00.fact24 Shared01.fact9 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact147 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic72 _ _ _ Shared01.fact21 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact148 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic74 _ _ _ Shared00.fact25 Shared01.fact16 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact149 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact147 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact150 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic73 _ _ _ Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact151 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic7 _ _ fact150 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact152 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact153 : T1Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact31 Shared01.fact32 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic73 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact155 : ¬(Finite (sp1)) :=
  propLogic73 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact156 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared00.fact32 Shared01.fact29 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨fact1, fact3, fact9, fact14, fact2, fact0, fact6, fact5, fact4, fact15, fact16, fact17, fact18, fact10, fact19, fact22, fact11, fact21, fact25, fact28, fact30, fact13, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false fact1) (dec_false fact3) (dec_false fact9) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact6) (dec_true fact5) (dec_true fact4) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact10) (dec_true fact19) (dec_false fact22) (dec_true fact11) (dec_false fact21) (dec_false fact25) (dec_true fact28) (dec_false fact30) (dec_false fact13) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact12, realises4⟩
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact34, fact35, fact36, fact37, fact38, fact44, fact45, fact46, fact47, fact48, fact49, fact51, fact52, fact55, fact54, fact56, fact57, fact43, fact58, fact50, fact59, fact60, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact51) (dec_false fact52) (dec_false fact55) (dec_false fact54) (dec_false fact56) (dec_true fact57) (dec_true fact43) (dec_false fact58) (dec_true fact50) (dec_true fact59) (dec_false fact60) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact62, realises10⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact70, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact81, fact83, fact72, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact70) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_true fact78) (dec_false fact79) (dec_true fact81) (dec_false fact83) (dec_false fact72) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact71, realises60⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact97, fact106, fact107, fact111, fact113, fact114, fact115, fact116, fact117, fact123, fact124, fact125, fact96, fact95, fact108, fact126, fact112, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact97) (dec_false fact106) (dec_false fact107) (dec_false fact111) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_true fact96) (dec_true fact95) (dec_false fact108) (dec_true fact126) (dec_false fact112) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact128, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact129, fact130, fact131, fact132, fact133, fact136, fact139, fact140, fact143, fact145, fact146, fact147, fact148, fact149, fact151, fact152, fact153, fact135, fact134, fact141, fact154, fact144, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact136) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_true fact135) (dec_true fact134) (dec_false fact141) (dec_false fact154) (dec_false fact144) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact156, realises71⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
