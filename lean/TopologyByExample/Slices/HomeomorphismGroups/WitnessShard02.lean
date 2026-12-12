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
public import TopologyByExample.Spaces.CofiniteNat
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
  propLogic15 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic101 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp2)))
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
  propLogic21 _ _ _ fact12 fact21 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact23 : TopologyByExample.AnticompactSpace (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact24 : ¬(Finite (sp2)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact25 : ¬(CompactSpace (sp2)) :=
  propLogic17 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp2)))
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
  propLogic102 _ _ _ Shared01.fact36 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h53 : Nonempty ℝ := condition31
  have _h54 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic102 _ _ _ Shared01.fact32 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h57 : Nonempty ℝ := condition31
  have _h58 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic102 _ _ _ Shared01.fact30 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h61 : Nonempty ℝ := condition31
  have _h62 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic102 _ _ _ Shared01.fact25 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h65 : Nonempty ℝ := condition31
  have _h66 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic102 _ _ _ Shared01.fact41 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact38 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic87 _ _ _ Shared01.fact35 Shared01.fact42 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact39 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact89 fact38 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact40 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact41 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact42 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact91 fact41 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact43 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact97 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic103 _ _ _ _ fact39 fact42 fact43 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact47 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact46 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact87 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact50 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact75 Shared01.fact29 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic31 _ _ _ fact50 fact45 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h93 : Nonempty ℝ := condition31
  have _h94 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic104 _ _ _ Shared01.fact88 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact54 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact55 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact56 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact98 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact57 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h103 : Nonempty ℝ := condition31
  have _h104 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic105 _ _ _ Shared01.fact27 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact58 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact92 Shared01.fact34 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact59 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h109 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic18 _ _ Shared01.fact83 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact60 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h112 : Nonempty ℝ := condition31
  have _h113 : Nonempty (Set.Ico (0 : ℝ) 1) := condition32
  propLogic105 _ _ _ Shared01.fact31 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact61 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic25 _ _ _ Shared01.fact99 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
private theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact63 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact65 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
private theorem fact66 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact67 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
private theorem fact68 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
private theorem fact69 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic11 _ _ fact68 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ _ fact65 fact67 fact69 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact71 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
private theorem fact73 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact74 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact75 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact76 : Countable (CofiniteTopology ℕ) :=
  have h134 : Countable ℕ := inferInstance
  let : Countable ℕ := h134
  (by
    let X := ℕ
    let h_countable := h134
    exact (TopologyByExample.CofiniteTopology.countable))
private theorem fact77 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic36 _ _ _ fact76 fact62 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact78 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact79 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact81 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
private theorem fact82 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h143
  (by
    let X := ℕ
    let h_infinite := h143
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem fact83 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic21 _ _ _ fact67 fact82 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact84 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  (by
    let X := ℕ
    let h_infinite := h146
    exact (inferInstance))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact86 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact87 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic50 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact88 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic50 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic50 _ _ fact9 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact90 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic50 _ _ fact14 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact91 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic50 _ _ fact2 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact92 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic50 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty (sp2) := by
  have h165 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h165
  have h164 : Nonempty (sp2) := (by
    let X := ℝ
    let h_uncountable := h165
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h164
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h166 : Nonempty (sp2) := condition93
  propLogic106 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact95 : T0Space (sp0) :=
  propLogic13 _ _ fact12 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact96 : ¬(T1Space (sp0)) :=
  have _h172 : Nonempty (sp2) := condition93
  propLogic59 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic21 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact98 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact97 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact99 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact94 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact100 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic13 _ _ fact16 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h182 : Nonempty (sp2) := condition93
  propLogic107 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact102 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic108 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact103 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact101 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact104 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic50 _ _ fact7 («conditional_rule.open-extension-separable» (X := (sp2)))
private theorem fact105 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact104 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact106 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h194 : Nonempty (sp2) := condition93
  propLogic59 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact108 : ¬(T2Space (sp0)) :=
  have _h198 : Nonempty (sp2) := condition93
  propLogic59 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact109 : CompactSpace (sp0) :=
  propLogic108 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact110 : PreconnectedSpace (sp0) :=
  propLogic108 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h205 : Nonempty (sp2) := condition93
  propLogic59 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact112 : ¬(DiscreteTopology (sp0)) :=
  have _h208 : Nonempty (sp2) := condition93
  propLogic59 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact113 : ¬(Finite (sp0)) :=
  propLogic50 _ _ fact24 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic67 _ _ _ Shared00.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact115 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic67 _ _ _ Shared00.fact60 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact116 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic67 _ _ _ Shared00.fact57 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact117 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic67 _ _ _ Shared00.fact42 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact118 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic67 _ _ _ Shared00.fact59 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact119 : CompactSpace (sp3) :=
  propLogic69 _ _ _ Shared00.fact45 Shared02.fact2 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact120 : T2Space (sp3) :=
  propLogic69 _ _ _ Shared00.fact48 Shared02.fact37 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact121 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic16 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp3)))
private theorem fact122 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic109 _ _ _ Shared03.fact9 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact123 : LocallyConnectedSpace Circle :=
  propLogic1 _ _ Shared02.fact22 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact124 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ Shared03.fact86 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact125 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic16 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (ℕ → Bool) := by
  have h237 : Nonempty (ℕ → Bool) := inferInstance
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty Circle := by
  have h240 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty unitInterval := by
  have h242 : Nonempty unitInterval := inferInstance
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty (Circle × unitInterval) := by
  have h241 : Nonempty Circle := condition127
  let : Nonempty Circle := h241
  have h243 : Nonempty unitInterval := condition128
  let : Nonempty unitInterval := h243
  have h239 : Nonempty (Circle × unitInterval) := inferInstance
  exact h239
private theorem fact130 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h238 : Nonempty (ℕ → Bool) := condition126
  have _h244 : Nonempty (Circle × unitInterval) := condition129
  propLogic110 _ _ _ fact122 fact125 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact131 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact132 : ¬(PreconnectedSpace (sp3)) :=
  have _h250 : Nonempty (ℕ → Bool) := condition126
  have _h251 : Nonempty (Circle × unitInterval) := condition129
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact133 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h255 : Nonempty Circle := condition127
  have _h256 : Nonempty unitInterval := condition128
  propLogic97 _ _ _ Shared01.fact24 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic71 _ _ _ fact133 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact135 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic61 _ _ _ fact132 fact134 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact136 : ¬(DiscreteTopology (sp3)) :=
  propLogic72 _ _ _ Shared00.fact41 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact137 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic51 _ _ _ fact132 fact136 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic42 _ _ _ Shared00.fact61 Shared02.fact9 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact139 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic71 _ _ _ Shared02.fact21 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact140 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic73 _ _ _ Shared00.fact63 Shared02.fact16 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact141 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic11 _ _ fact139 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact142 : SecondCountableTopology (sp3) :=
  propLogic69 _ _ _ Shared00.fact69 Shared02.fact27 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic45 _ _ _ fact142 fact139 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp3)))
private theorem fact144 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact145 : T1Space (sp3) :=
  propLogic69 _ _ _ Shared00.fact72 Shared02.fact36 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact146 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic69 _ _ _ Shared00.fact64 Shared02.fact20 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact147 : ¬(Finite (sp3)) :=
  propLogic72 _ _ _ Shared00.fact58 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact148 : T0Space (sp3) :=
  propLogic69 _ _ _ Shared00.fact39 Shared02.fact33 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic67 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact150 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic67 _ _ _ Shared00.fact23 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact151 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic67 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact152 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic67 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact153 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic68 _ _ _ Shared02.fact39 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact154 : CompactSpace (sp1) :=
  propLogic69 _ _ _ Shared00.fact1 Shared02.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact155 : T2Space (sp1) :=
  propLogic69 _ _ _ Shared00.fact2 Shared02.fact37 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact156 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic16 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact157 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ Shared00.fact12 Shared00.fact26 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h305 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h305
private theorem fact159 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h306 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition158
  have _h307 : Nonempty (Circle × unitInterval) := condition129
  propLogic110 _ _ _ fact157 fact125 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact160 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact161 : ¬(PreconnectedSpace (sp1)) :=
  have _h313 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition158
  have _h314 : Nonempty (Circle × unitInterval) := condition129
  propLogic59 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact162 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic71 _ _ _ fact133 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact163 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic61 _ _ _ fact161 fact162 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact164 : ¬(DiscreteTopology (sp1)) :=
  propLogic72 _ _ _ Shared00.fact22 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact165 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic51 _ _ _ fact161 fact164 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact166 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic42 _ _ _ Shared00.fact24 Shared02.fact9 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact167 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic71 _ _ _ Shared02.fact21 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact168 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic73 _ _ _ Shared00.fact25 Shared02.fact16 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact169 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact170 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic72 _ _ _ Shared00.fact19 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact171 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic7 _ _ fact170 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact173 : T1Space (sp1) :=
  propLogic69 _ _ _ Shared00.fact31 Shared02.fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact174 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic72 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact175 : ¬(Finite (sp1)) :=
  propLogic72 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact176 : T0Space (sp1) :=
  propLogic69 _ _ _ Shared00.fact32 Shared02.fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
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
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨fact64, fact63, fact62, fact70, fact71, fact72, fact75, fact74, fact73, fact77, fact80, fact78, fact81, fact65, fact68, fact83, fact66, fact82, fact79, fact84, fact85, fact69, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false fact64) (dec_false fact63) (dec_false fact62) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_true fact75) (dec_true fact74) (dec_true fact73) (dec_false fact77) (dec_true fact80) (dec_true fact78) (dec_false fact81) (dec_true fact65) (dec_false fact68) (dec_false fact83) (dec_true fact66) (dec_false fact82) (dec_true fact79) (dec_true fact84) (dec_false fact85) (dec_false fact69) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, fact67, realises24⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact87, fact88, fact89, fact90, fact91, fact92, fact94, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact107, fact96, fact108, fact109, fact110, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact94) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_true fact105) (dec_false fact107) (dec_false fact96) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact95, realises60⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact114, fact115, fact116, fact117, fact118, fact121, fact130, fact131, fact135, fact137, fact138, fact139, fact140, fact141, fact143, fact144, fact145, fact120, fact119, fact132, fact146, fact136, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact121) (dec_false fact130) (dec_false fact131) (dec_false fact135) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact120) (dec_true fact119) (dec_false fact132) (dec_true fact146) (dec_false fact136) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact148, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact149, fact150, fact151, fact152, fact153, fact156, fact159, fact160, fact163, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact173, fact155, fact154, fact161, fact174, fact164, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact156) (dec_false fact159) (dec_false fact160) (dec_false fact163) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact155) (dec_true fact154) (dec_false fact161) (dec_false fact174) (dec_false fact164) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact176, realises71⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
