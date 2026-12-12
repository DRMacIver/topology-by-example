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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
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
import TopologyByExample.Theorems.BroomOrbits
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CombBroomArcs
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrderedOrbitCountsPlus
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp1 := (Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp4 := (TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp6 := (OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp7 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)
private noncomputable abbrev sp8 := TopologyByExample.CocountableTopology ℝ
private noncomputable abbrev sp9 := (Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private theorem fact0 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic132 _ _ _ _ Shared03.fact62 Shared03.fact64 Shared03.fact66 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp8)))
private theorem fact1 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic16 _ _ _ Shared03.fact64 Shared03.fact74 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp8)))
private theorem fact2 : PreconnectedSpace (sp8) :=
  propLogic1 _ _ Shared03.fact77 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty ℝ := by
  have h8 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h10 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h10
private theorem fact5 : ¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h9 : Nonempty ℝ := condition3
  have _h11 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic133 _ _ _ Shared00.fact169 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h14 : Nonempty ℝ := condition3
  have _h15 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic133 _ _ _ Shared00.fact165 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h18 : Nonempty ℝ := condition3
  have _h19 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic133 _ _ _ Shared00.fact162 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty ℝ := condition3
  have _h23 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic133 _ _ _ Shared00.fact153 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h26 : Nonempty ℝ := condition3
  have _h27 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic133 _ _ _ Shared00.fact174 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact214 Shared00.fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact12 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact216 fact12 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact224 Shared00.fact171 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic62 _ _ _ _ fact10 fact13 fact14 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact17 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact212 Shared00.fact166 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact200 Shared00.fact161 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic65 _ _ _ fact21 fact16 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h52 : Nonempty ℝ := condition3
  have _h53 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic134 _ _ _ Shared01.fact213 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact24 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact198 Shared00.fact159 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact25 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact26 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic51 _ _ _ fact24 fact25 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact28 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact225 Shared00.fact172 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty ℝ := condition3
  have _h65 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared00.fact155 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact217 Shared00.fact156 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h70 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic27 _ _ Shared01.fact208 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact32 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h73 : Nonempty ℝ := condition3
  have _h74 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  propLogic135 _ _ _ Shared00.fact164 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact33 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact226 Shared00.fact173 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic78 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact39 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic78 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact40 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact43 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic136 _ _ _ fact40 fact42 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nontrivial (OnePoint TopologyByExample.LongRay) := by
  have h95 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h97 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h97
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h96 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition44
  have _h98 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition45
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ fact43 Shared00.fact84 («conditional_rule.sum-connected-td-symmetry» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h104 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h104
private theorem fact49 : ¬(PreconnectedSpace (sp6)) :=
  have _h105 : Nonempty (OnePoint TopologyByExample.LongRay) := condition48
  have _h106 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition45
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_openOrbits
private theorem fact51 : ¬(Subsingleton TopologyByExample.LongRay) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact52 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic51 _ _ _ fact42 fact51 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact53 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact54 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic72 _ _ fact53 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
private theorem fact55 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic81 _ _ _ fact54 («conditional_rule.sum-totally-separated» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact56 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact49 fact55 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact57 : ¬(DiscreteTopology (sp6)) :=
  propLogic83 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact49 fact57 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact59 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay := TopologyByExample.LongRay.finitelyManyOrbits
private theorem fact60 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact61 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ fact60 Shared00.fact68 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact62 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact63 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h132 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h131 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact63 h132
    exact h131
private theorem fact65 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact66 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact67 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact68 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic25 _ _ _ fact67 fact40 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact69 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic137 _ _ _ fact65 fact68 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact70 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic138 _ _ _ _ fact62 fact69 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic81 _ _ _ fact70 («conditional_rule.sum-open-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint TopologyByExample.LongRay) :=
  propLogic139 _ _ _ _ fact62 fact69 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact73 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h144 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition44
  have _h145 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition45
  propLogic86 _ _ _ _ fact43 Shared00.fact84 fact72 («conditional_rule.sum-ctd-hfpp-left» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact74 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact75 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact76 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact77 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic74 _ _ fact76 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact78 : TopologyByExample.CountableDenseHomogeneousSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic22 _ _ fact77 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (h1 := h1))
private theorem fact79 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ fact78 Shared00.fact60 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact80 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact81 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic60 _ _ fact65 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
private theorem fact82 : T1Space (sp6) :=
  propLogic87 _ _ _ fact81 Shared00.fact80 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact83 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact84 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic61 _ _ _ fact64 fact83 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact85 : T2Space (sp6) :=
  propLogic87 _ _ _ fact84 Shared00.fact45 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact86 : ¬(CompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact87 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact88 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic72 _ _ fact87 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
private theorem fact90 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic81 _ _ _ fact89 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact91 : ¬(Finite (sp6)) :=
  propLogic83 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact92 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
private theorem fact93 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic60 _ _ fact92 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
private theorem fact94 : T0Space (sp6) :=
  propLogic87 _ _ _ fact93 Shared00.fact78 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h184 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty Bool := by
  have h187 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h187
  have h186 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h187
    exact (inferInstance))
  exact h186
private theorem fact97 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h185 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h188 : Nonempty Bool := condition96
  propLogic94 _ _ _ Shared01.fact105 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact98 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  have _h191 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h192 : Nonempty Bool := condition96
  propLogic94 _ _ _ Shared01.fact103 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact99 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  have _h195 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h196 : Nonempty Bool := condition96
  propLogic94 _ _ _ Shared01.fact100 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact100 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  have _h199 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h200 : Nonempty Bool := condition96
  propLogic94 _ _ _ Shared01.fact88 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  have _h203 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h204 : Nonempty Bool := condition96
  propLogic94 _ _ _ Shared01.fact108 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact102 : CompactSpace (sp7) :=
  propLogic39 _ _ _ Shared01.fact89 Shared01.fact47 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact103 : T2Space (sp7) :=
  propLogic39 _ _ _ Shared01.fact84 Shared01.fact75 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact104 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic11 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp7)))
private theorem fact105 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic39 _ _ _ Shared01.fact82 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact106 : ¬(DiscreteTopology (sp7)) :=
  have _h216 : Nonempty Bool := condition96
  propLogic72 _ _ Shared01.fact102 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic21 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp7)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact109 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact110 : ¬(PreconnectedSpace (sp7)) :=
  have _h225 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h226 : Nonempty Bool := condition96
  propLogic96 _ _ _ Shared01.fact95 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact111 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact110 fact106 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact112 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp7)) :=
  have _h231 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h232 : Nonempty Bool := condition96
  propLogic96 _ _ _ Shared01.fact101 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  propLogic12 _ _ _ fact105 fact112 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp7)))
private theorem fact114 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic12 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp7)))
private theorem fact115 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  have _h238 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h239 : Nonempty Bool := condition96
  propLogic100 _ _ _ Shared01.fact61 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact117 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic22 _ _ Shared01.fact106 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h1 := h1))
private theorem fact118 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic140 _ _ _ _ _ fact117 Shared01.fact39 («conditional_rule.product-discrete-cdh» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact120 : T1Space (sp7) :=
  propLogic39 _ _ _ Shared01.fact85 Shared01.fact76 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h252 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h253 : Nonempty Bool := condition96
  propLogic96 _ _ _ Shared01.fact104 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact122 : ¬(Finite (sp7)) :=
  have _h256 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  have _h257 : Nonempty Bool := condition96
  propLogic96 _ _ _ Shared01.fact87 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact123 : T0Space (sp7) :=
  propLogic39 _ _ _ Shared01.fact107 Shared01.fact41 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic100 _ _ _ Shared01.fact105 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact125 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact126 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared01.fact100 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact127 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared01.fact88 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact128 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ Shared01.fact108 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact129 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic37 _ _ _ Shared01.fact82 Shared01.fact85 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact130 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic11 _ _ _ Shared01.fact89 Shared01.fact84 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nontrivial TopologyByExample.FourPointCrown := by
  have h276 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h276
private theorem fact132 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h277 : Nontrivial TopologyByExample.FourPointCrown := condition131
  have _h278 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic101 _ _ _ _ _ Shared01.fact157 fact129 Shared01.fact151 fact130 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact133 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h281 : Nontrivial TopologyByExample.FourPointCrown := condition131
  have _h282 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 fact129 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact134 : T0Space (sp2) :=
  propLogic97 _ _ _ Shared01.fact152 Shared01.fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact135 : ¬(T1Space (sp2)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact136 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact134 fact135 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.FourPointCrown := by
  have h292 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h292
private theorem fact138 : ¬(PreconnectedSpace (sp2)) :=
  have _h293 : Nonempty TopologyByExample.FourPointCrown := condition137
  have _h294 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact139 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact140 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact138 fact139 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact141 : ¬(DiscreteTopology (sp2)) :=
  propLogic103 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact142 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact138 fact141 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact143 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 _ _ _ Shared01.fact82 Shared01.fact101 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact144 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h306 : Nontrivial TopologyByExample.FourPointCrown := condition131
  have _h307 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic85 _ _ _ _ Shared01.fact157 fact129 fact143 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact145 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 _ _ _ Shared01.fact82 Shared01.fact102 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact146 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic103 _ _ _ fact145 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact147 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.hfpp
private theorem fact148 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h314 : Nontrivial TopologyByExample.FourPointCrown := condition131
  have _h315 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic86 _ _ _ _ Shared01.fact157 fact129 fact147 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact149 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact150 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic103 _ _ _ Shared01.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact151 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic22 _ _ fact150 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact152 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact153 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact154 : ¬(T2Space (sp2)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact155 : CompactSpace (sp2) :=
  propLogic97 _ _ _ Shared01.fact150 Shared01.fact89 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact156 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic103 _ _ _ Shared01.fact104 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact157 : ¬(Finite (sp2)) :=
  propLogic103 _ _ _ Shared01.fact87 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic17 _ _ Shared01.fact105 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact159 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic17 _ _ Shared01.fact103 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact160 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic17 _ _ Shared01.fact100 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact161 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic17 _ _ Shared01.fact88 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic17 _ _ Shared01.fact108 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact163 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic18 _ _ fact130 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact164 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h348 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic141 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact165 : T0Space (sp3) :=
  propLogic18 _ _ Shared01.fact107 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact166 : ¬(T1Space (sp3)) :=
  have _h354 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact167 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact165 fact166 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact168 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact169 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact170 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic17 _ _ fact143 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact171 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h364 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic142 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact172 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic73 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact173 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact174 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic17 _ _ Shared01.fact106 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact175 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic22 _ _ fact174 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact176 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h376 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact177 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact178 : ¬(T2Space (sp3)) :=
  have _h380 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact179 : CompactSpace (sp3) :=
  propLogic73 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact180 : PreconnectedSpace (sp3) :=
  propLogic73 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact181 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h387 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact182 : ¬(DiscreteTopology (sp3)) :=
  have _h390 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact183 : ¬(Finite (sp3)) :=
  propLogic17 _ _ Shared01.fact87 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact184 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic78 _ _ _ Shared01.fact105 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact185 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ Shared01.fact103 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact186 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ Shared01.fact100 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact187 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ Shared01.fact88 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact188 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ Shared01.fact108 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition189 : Nontrivial (CofiniteTopology ℕ) := by
  have h406 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h406
  have h405 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h406
    exact (inferInstance))
  exact h405
private theorem fact190 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h407 : Nontrivial (CofiniteTopology ℕ) := condition189
  have _h408 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic106 _ _ _ _ _ Shared02.fact50 fact129 Shared02.fact43 fact130 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact191 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h411 : Nontrivial (CofiniteTopology ℕ) := condition189
  have _h412 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact129 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact192 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty (CofiniteTopology ℕ) := by
  have h419 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h419
  have h418 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h419
    exact (inferInstance))
  exact h418
private theorem fact194 : ¬(PreconnectedSpace (sp5)) :=
  have _h420 : Nonempty (CofiniteTopology ℕ) := condition193
  have _h421 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact195 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact196 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact194 fact195 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact197 : ¬(DiscreteTopology (sp5)) :=
  propLogic83 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact198 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact194 fact197 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact199 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h431 : Nontrivial (CofiniteTopology ℕ) := condition189
  have _h432 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic85 _ _ _ _ Shared02.fact50 fact129 fact143 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact200 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic83 _ _ _ fact145 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact201 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h437 : Nontrivial (CofiniteTopology ℕ) := condition189
  have _h438 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition95
  propLogic86 _ _ _ _ Shared02.fact50 fact129 fact147 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact202 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact203 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact106 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic22 _ _ fact203 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact205 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact207 : T1Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact37 Shared01.fact85 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : ¬(T2Space (sp5)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact209 : CompactSpace (sp5) :=
  propLogic87 _ _ _ Shared02.fact42 Shared01.fact89 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact210 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact104 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact211 : ¬(Finite (sp5)) :=
  propLogic83 _ _ _ Shared01.fact87 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact38 Shared01.fact107 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact213 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic100 _ _ _ Shared00.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact214 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic100 _ _ _ Shared00.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact215 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic100 _ _ _ Shared00.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact216 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic100 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact217 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic100 _ _ _ Shared00.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact218 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact219 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact220 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact221 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic11 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := by
  have h475 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nontrivial
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition223 : Nonempty TopologyByExample.Appert := by
  have h477 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h477
private theorem fact224 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h476 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition222
  have _h478 : Nonempty TopologyByExample.Appert := condition223
  propLogic101 _ _ _ _ _ fact218 Shared00.fact18 fact221 Shared00.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact225 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h481 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition222
  have _h482 : Nonempty TopologyByExample.Appert := condition223
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ fact218 Shared00.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact226 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := by
  have h488 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  exact h488
private theorem fact228 : ¬(PreconnectedSpace (sp4)) :=
  have _h489 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition227
  have _h490 : Nonempty TopologyByExample.Appert := condition223
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact229 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem fact230 : ¬(Subsingleton TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact231 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic51 _ _ _ fact218 fact230 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact232 : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic96 _ _ _ fact232 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact234 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact228 fact233 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact235 : ¬(DiscreteTopology (sp4)) :=
  propLogic103 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact236 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact228 fact235 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact237 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h506 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition222
  have _h507 : Nonempty TopologyByExample.Appert := condition223
  propLogic85 _ _ _ _ fact218 Shared00.fact18 fact229 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact238 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic103 _ _ _ Shared00.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact239 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h515 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition227
    have h516 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - h515
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      let : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := h515
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
    have h514 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := propLogic11 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact219 fact239 h516
    exact h514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h517 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) → (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
    have h513 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := propLogic34 (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) fact218 fact240 h517
    exact h513
private theorem fact242 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact243 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h519 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition222
  have _h520 : Nonempty TopologyByExample.Appert := condition223
  propLogic86 _ _ _ _ fact218 Shared00.fact18 fact242 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact244 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact245 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact246 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h529 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h526 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic143 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact218 fact239 fact246 h529
  exact h526
private theorem fact248 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ fact247 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact249 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact248 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact251 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact252 : T1Space (sp4) :=
  propLogic97 _ _ _ fact251 Shared00.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact253 : T2Space (sp4) :=
  propLogic97 _ _ _ fact220 Shared00.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact254 : ¬(CompactSpace (sp4)) :=
  propLogic103 _ _ _ Shared00.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact255 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic103 _ _ _ Shared00.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact256 : ¬(Finite (sp4)) :=
  propLogic103 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact257 : T0Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact258 : T0Space (sp4) :=
  propLogic97 _ _ _ fact257 Shared00.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact259 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic88 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact260 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact34 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact261 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact29 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact262 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact263 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic88 _ _ _ Shared03.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact264 : LocallyCompactSpace (sp9) :=
  propLogic87 _ _ _ Shared00.fact111 fact10 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact265 : LocallyConnectedSpace (sp9) :=
  propLogic87 _ _ _ Shared00.fact112 fact13 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact266 : T2Space (sp9) :=
  propLogic87 _ _ _ Shared03.fact11 fact14 («conditional_rule.sum-t2» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact267 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic62 _ _ _ _ fact264 fact265 fact266 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact268 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic83 _ _ _ fact22 («conditional_rule.sum-open-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp9)))
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty Circle := by
  have h576 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition272 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h579 : Nonempty ℝ := condition3
  let : Nonempty ℝ := h579
  have h580 : Nonempty (Set.Ico (0 : ℝ) 1) := condition4
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h580
  have h578 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h578
private theorem fact273 : ¬(PreconnectedSpace (sp9)) :=
  have _h577 : Nonempty Circle := condition271
  have _h581 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition272
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact274 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic81 _ _ _ Shared03.fact60 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic82 _ _ _ fact273 fact274 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact276 : ¬(DiscreteTopology (sp9)) :=
  propLogic81 _ _ _ Shared03.fact26 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact277 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic84 _ _ _ fact273 fact276 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact278 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic38 _ _ _ Shared03.fact24 fact20 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact279 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic92 _ _ _ Shared03.fact39 fact23 («conditional_rule.sum-hfpp-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact280 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact281 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic34 _ _ _ Shared01.fact222 Shared00.fact170 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact282 : SecondCountableTopology (sp9) :=
  propLogic87 _ _ _ Shared03.fact47 fact281 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact283 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic49 _ _ _ fact282 fact268 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp9)))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact285 : T1Space (sp9) :=
  propLogic87 _ _ _ Shared03.fact55 fact28 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact286 : ¬(CompactSpace (sp9)) :=
  propLogic83 _ _ _ fact29 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact287 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic87 _ _ _ Shared03.fact10 fact30 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact288 : ¬(Finite (sp9)) :=
  propLogic81 _ _ _ Shared03.fact32 («conditional_rule.sum-finite» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact289 : T0Space (sp9) :=
  propLogic87 _ _ _ Shared03.fact51 fact33 («conditional_rule.sum-t0» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact290 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic88 _ _ _ Shared03.fact45 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact291 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared03.fact35 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact292 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared03.fact30 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact293 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared03.fact6 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact294 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared03.fact57 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact295 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic71 _ _ _ Shared00.fact107 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty unitInterval := by
  have h629 : Nonempty unitInterval := inferInstance
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition297 : Nonempty (Circle × unitInterval) := by
  have h628 : Nonempty Circle := condition271
  let : Nonempty Circle := h628
  have h630 : Nonempty unitInterval := condition296
  let : Nonempty unitInterval := h630
  have h627 : Nonempty (Circle × unitInterval) := inferInstance
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h633 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h633
  have h634 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h633
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h634
  have h632 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h633
    let h_infinite := h634
    exact (inferInstance))
  exact h632
private theorem fact299 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h631 : Nonempty (Circle × unitInterval) := condition297
  have _h635 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic124 _ _ _ _ _ Shared02.fact63 Shared03.fact15 Shared02.fact70 fact295 («conditional_rule.sum-nd-compact-open» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact300 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h639 : Nonempty Circle := condition271
  have _h640 : Nonempty unitInterval := condition296
  propLogic71 _ _ _ Shared03.fact59 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h642 : Nonempty (Circle × unitInterval) := condition297
  have _h643 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic144 _ _ _ _ _ fact300 Shared02.fact92 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact303 : ¬(PreconnectedSpace (sp1)) :=
  have _h649 : Nonempty (Circle × unitInterval) := condition297
  have _h650 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact304 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact61 («conditional_rule.sum-totally-separated» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact305 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact303 fact304 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact306 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact303 fact306 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact308 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared03.fact36 Shared02.fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact309 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact43 («conditional_rule.sum-open-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact310 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic92 _ _ _ Shared03.fact40 Shared02.fact78 («conditional_rule.sum-hfpp-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact311 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact312 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact314 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact315 : T1Space (sp1) :=
  propLogic87 _ _ _ Shared03.fact56 Shared02.fact88 («conditional_rule.sum-t1» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact316 : T2Space (sp1) :=
  propLogic87 _ _ _ Shared03.fact14 Shared02.fact87 («conditional_rule.sum-t2» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact317 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact318 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic87 _ _ _ Shared03.fact42 Shared02.fact80 («conditional_rule.sum-metrizable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact319 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ Shared03.fact33 («conditional_rule.sum-finite» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact320 : T0Space (sp1) :=
  propLogic87 _ _ _ Shared03.fact54 Shared02.fact86 («conditional_rule.sum-t0» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact321 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact322 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic88 _ _ _ fact321 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact323 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
private theorem fact324 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
private theorem fact325 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact326 : ¬(AlexandrovDiscrete TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact327 : ¬(Finite TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact328 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic21 _ _ _ fact323 fact327 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact329 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact328 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact330 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact331 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact332 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact331 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact333 : ¬(Countable TopologyByExample.ClosedInfiniteBroom) :=
  propLogic36 _ _ _ fact330 fact332 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact334 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic21 _ _ _ fact323 fact333 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact335 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact334 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact336 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared02.fact65 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact337 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact338 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact339 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact340 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact341 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedInfiniteBroom :=
  propLogic11 _ _ _ fact338 fact340 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact342 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact343 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact344 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact345 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic48 _ _ _ _ fact343 fact344 fact332 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h722 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h722
private theorem fact347 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h723 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition346
  have _h724 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic124 _ _ _ _ _ Shared02.fact63 fact341 Shared02.fact70 fact345 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact348 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h727 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition346
  have _h728 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic93 _ _ _ fact324 Shared02.fact79 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact349 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact350 : ¬(PreconnectedSpace (sp0)) :=
  have _h734 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition346
  have _h735 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact351 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic51 _ _ _ fact343 fact331 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact352 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact353 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ fact352 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact354 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact350 fact353 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact355 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ fact331 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact356 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact350 fact355 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact357 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ _ fact323 Shared02.fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact358 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact359 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic65 _ _ _ fact343 fact358 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact360 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic81 _ _ _ fact359 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact361 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact362 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h757 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition346
  have _h758 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic99 _ _ _ _ Shared02.fact63 fact361 fact345 («conditional_rule.sum-nd-hfpp-left» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact363 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact364 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact365 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact364 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact366 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact349 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact367 : T1Space (sp0) :=
  propLogic87 _ _ _ fact344 Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact368 : T2Space (sp0) :=
  propLogic87 _ _ _ fact340 Shared02.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact369 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact370 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic87 _ _ _ fact339 Shared02.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact371 : ¬(Finite (sp0)) :=
  propLogic81 _ _ _ fact327 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact372 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact373 : T0Space (sp0) :=
  propLogic87 _ _ _ fact372 Shared02.fact86 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
-- 00000011101101101001000: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) := ⟨Shared03.fact95, Shared03.fact88, Shared03.fact85, Shared03.fact67, Shared03.fact87, Shared03.fact65, Shared03.fact84, Shared03.fact71, Shared03.fact70, fact0, Shared03.fact89, Shared03.fact94, Shared03.fact90, Shared03.fact62, Shared03.fact83, fact1, Shared03.fact63, Shared03.fact74, Shared03.fact75, fact2, Shared03.fact93, Shared03.fact66, Shared03.fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (617920 : Nat).testBit i.val) :=
  Core.mk_realises 617920 (dec_false Shared03.fact95) (dec_false Shared03.fact88) (dec_false Shared03.fact85) (dec_false Shared03.fact67) (dec_false Shared03.fact87) (dec_false Shared03.fact65) (dec_true Shared03.fact84) (dec_true Shared03.fact71) (dec_true Shared03.fact70) (dec_false fact0) (dec_true Shared03.fact89) (dec_true Shared03.fact94) (dec_false Shared03.fact90) (dec_true Shared03.fact62) (dec_true Shared03.fact83) (dec_false fact1) (dec_true Shared03.fact63) (dec_false Shared03.fact74) (dec_false Shared03.fact75) (dec_true fact2) (dec_false Shared03.fact93) (dec_false Shared03.fact66) (dec_false Shared03.fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (617920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, Shared03.fact64, realises4⟩
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact5, fact6, fact7, fact8, fact9, fact15, fact16, fact17, fact18, fact19, fact20, fact22, fact23, fact26, fact25, fact27, fact28, fact14, fact29, fact21, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_false fact22) (dec_false fact23) (dec_false fact26) (dec_false fact25) (dec_false fact27) (dec_true fact28) (dec_true fact14) (dec_false fact29) (dec_true fact21) (dec_true fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact33, realises10⟩
-- 00000000001010101100000: sum(closed-long-ray, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.RigidSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact46, fact47, fact56, fact58, fact61, fact71, fact73, fact74, fact79, fact80, fact82, fact85, fact86, fact49, fact90, fact57, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (218112 : Nat).testBit i.val) :=
  Core.mk_realises 218112 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact46) (dec_false fact47) (dec_false fact56) (dec_false fact58) (dec_true fact61) (dec_false fact71) (dec_true fact73) (dec_false fact74) (dec_true fact79) (dec_false fact80) (dec_true fact82) (dec_true fact85) (dec_false fact86) (dec_false fact49) (dec_false fact90) (dec_false fact57) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218112 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact94, realises105⟩
-- 00000100000000101110000: product(closed-ordinal-c-plus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) := ⟨fact97, fact98, fact99, fact100, fact101, fact104, fact107, fact108, fact109, fact111, fact113, fact114, fact115, fact116, fact118, fact119, fact120, fact103, fact102, fact110, fact121, fact106, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)) = (fun i ↦ (475168 : Nat).testBit i.val) :=
  Core.mk_realises 475168 (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact104) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact118) (dec_false fact119) (dec_true fact120) (dec_true fact103) (dec_true fact102) (dec_false fact110) (dec_false fact121) (dec_false fact106) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (475168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)), inferInstance, fact123, realises125⟩
-- 00000100000010100010000: sum(four-point-crown, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact124, fact125, fact126, fact127, fact128, fact132, fact133, fact136, fact140, fact142, fact144, fact146, fact148, fact149, fact151, fact153, fact135, fact154, fact155, fact138, fact156, fact141, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (282656 : Nat).testBit i.val) :=
  Core.mk_realises 282656 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact132) (dec_false fact133) (dec_false fact136) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_true fact148) (dec_false fact149) (dec_true fact151) (dec_false fact153) (dec_false fact135) (dec_false fact154) (dec_true fact155) (dec_false fact138) (dec_false fact156) (dec_false fact141) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (282656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact134, realises131⟩
-- 00000100000010100011000: open-extension(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact175, fact177, fact166, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (806944 : Nat).testBit i.val) :=
  Core.mk_realises 806944 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_true fact175) (dec_false fact177) (dec_false fact166) (dec_false fact178) (dec_true fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact165, realises132⟩
-- 00000100000010101010000: sum(cofinite-naturals, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact196, fact198, fact199, fact200, fact201, fact202, fact204, fact206, fact207, fact208, fact209, fact194, fact210, fact197, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (348192 : Nat).testBit i.val) :=
  Core.mk_realises 348192 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact196) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact204) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_true fact209) (dec_false fact194) (dec_false fact210) (dec_false fact197) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (348192 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact212, realises133⟩
-- 00000100000010101100000: sum(closed-long-ray-c-plus, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) := ⟨fact213, fact214, fact215, fact216, fact217, fact224, fact225, fact226, fact234, fact236, fact237, fact238, fact243, fact244, fact249, fact250, fact252, fact253, fact254, fact228, fact255, fact235, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (217120 : Nat).testBit i.val) :=
  Core.mk_realises 217120 (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact243) (dec_false fact244) (dec_true fact249) (dec_false fact250) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact228) (dec_false fact255) (dec_false fact235) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)), inferInstance, fact258, realises134⟩
-- 00000100001000001100100: sum(circle, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (T1Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T2Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(Finite ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) := ⟨fact259, fact260, fact261, fact262, fact263, fact267, fact269, fact270, fact275, fact277, fact278, fact268, fact279, fact280, fact283, fact284, fact285, fact266, fact286, fact273, fact287, fact276, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  Core.mk_realises 1246240 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact267) (dec_false fact269) (dec_false fact270) (dec_false fact275) (dec_false fact277) (dec_true fact278) (dec_false fact268) (dec_false fact279) (dec_false fact280) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact266) (dec_false fact286) (dec_false fact273) (dec_true fact287) (dec_false fact276) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, fact289, realises138⟩
-- 00000100001000101100100: sum(closed-annulus, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact290, fact291, fact292, fact293, fact294, fact299, fact301, fact302, fact305, fact307, fact308, fact309, fact310, fact311, fact313, fact314, fact315, fact316, fact317, fact303, fact318, fact306, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  Core.mk_realises 1262624 (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact299) (dec_false fact301) (dec_false fact302) (dec_false fact305) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact303) (dec_true fact318) (dec_false fact306) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact320, realises142⟩
-- 00000100001010101100100: sum(closed-infinite-broom, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact322, fact329, fact335, fact336, fact337, fact347, fact348, fact349, fact354, fact356, fact357, fact360, fact362, fact363, fact365, fact366, fact367, fact368, fact369, fact350, fact370, fact355, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  Core.mk_realises 1266720 (dec_false fact322) (dec_false fact329) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_false fact354) (dec_false fact356) (dec_true fact357) (dec_false fact360) (dec_true fact362) (dec_false fact363) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact350) (dec_true fact370) (dec_false fact355) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact373, realises153⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
