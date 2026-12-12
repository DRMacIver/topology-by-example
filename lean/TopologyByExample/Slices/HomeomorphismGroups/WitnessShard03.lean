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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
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
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.HomotopyMoreLong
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
import TopologyByExample.Theorems.WeaklyLindelof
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
private noncomputable abbrev sp5 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp6 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp7 := (OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp8 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp10 := (Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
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
  propLogic145 _ _ _ Shared01.fact185 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h8 : Nonempty ℝ := condition0
  have _h9 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic145 _ _ _ Shared01.fact181 («conditional_rule.product-finite-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h12 : Nonempty ℝ := condition0
  have _h13 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic145 _ _ _ Shared01.fact178 («conditional_rule.product-countable-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h16 : Nonempty ℝ := condition0
  have _h17 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic145 _ _ _ Shared01.fact169 («conditional_rule.product-abelian-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty ℝ := condition0
  have _h21 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic145 _ _ _ Shared01.fact190 («conditional_rule.product-torsion-homeo-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact7 : LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact240 Shared01.fact184 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
private theorem fact9 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact242 fact9 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact249 Shared01.fact187 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic74 _ _ _ _ fact7 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact238 Shared01.fact182 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact18 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact226 Shared01.fact177 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact19 : ¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic72 _ _ _ fact18 fact13 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h46 : Nonempty ℝ := condition0
  have _h47 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic146 _ _ _ Shared01.fact239 («conditional_rule.product-hfpp-reflects» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact21 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact224 Shared01.fact175 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_countableDenseHomogeneous
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic22 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact25 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact250 Shared01.fact188 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact26 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h58 : Nonempty ℝ := condition0
  have _h59 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic147 _ _ _ Shared01.fact171 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact27 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact243 Shared01.fact172 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact28 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h64 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic24 _ _ Shared01.fact234 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact29 : ¬(Finite (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h67 : Nonempty ℝ := condition0
  have _h68 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  propLogic147 _ _ _ Shared01.fact180 («conditional_rule.product-finite» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact30 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact251 Shared01.fact189 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic99 _ _ _ Shared03.fact42 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic99 _ _ _ Shared03.fact26 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic99 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic99 _ _ _ Shared03.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic99 _ _ _ Shared03.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact36 : CompactSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact10 Shared03.fact60 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact37 : T2Space (sp9) :=
  propLogic102 _ _ _ Shared03.fact13 Shared03.fact65 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic9 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact39 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ Shared03.fact73 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact40 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ Shared03.fact300 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact41 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic9 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty (ℕ → Bool) := by
  have h95 : Nonempty (ℕ → Bool) := inferInstance
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty Circle := by
  have h98 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty unitInterval := by
  have h100 : Nonempty unitInterval := inferInstance
  exact h100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (Circle × unitInterval) := by
  have h99 : Nonempty Circle := condition43
  let : Nonempty Circle := h99
  have h101 : Nonempty unitInterval := condition44
  let : Nonempty unitInterval := h101
  have h97 : Nonempty (Circle × unitInterval) := inferInstance
  exact h97
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h96 : Nonempty (ℕ → Bool) := condition42
  have _h102 : Nonempty (Circle × unitInterval) := condition45
  propLogic104 _ _ _ Shared03.fact34 fact41 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact48 : ¬(PreconnectedSpace (sp9)) :=
  have _h108 : Nonempty (ℕ → Bool) := condition42
  have _h109 : Nonempty (Circle × unitInterval) := condition45
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact49 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic110 _ _ _ Shared03.fact113 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact50 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact48 fact49 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact51 : ¬(DiscreteTopology (sp9)) :=
  propLogic101 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic91 _ _ _ fact48 fact51 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact53 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact27 Shared03.fact87 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact54 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic110 _ _ _ Shared03.fact94 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact55 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic103 _ _ _ Shared03.fact29 Shared03.fact91 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact56 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic110 _ _ _ Shared03.fact102 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact57 : SecondCountableTopology (sp9) :=
  propLogic102 _ _ _ Shared03.fact41 Shared03.fact101 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic40 _ _ _ fact57 fact54 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp9)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact60 : T1Space (sp9) :=
  propLogic102 _ _ _ Shared03.fact47 Shared03.fact108 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact61 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic102 _ _ _ Shared03.fact35 Shared03.fact93 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact62 : ¬(Finite (sp9)) :=
  propLogic101 _ _ _ Shared03.fact24 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact63 : T0Space (sp9) :=
  propLogic102 _ _ _ Shared03.fact4 Shared03.fact106 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact64 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic99 _ _ _ Shared02.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact65 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic99 _ _ _ Shared02.fact110 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact66 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic99 _ _ _ Shared02.fact108 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic99 _ _ _ Shared02.fact95 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic107 _ _ _ Shared03.fact109 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact69 : CompactSpace (sp5) :=
  propLogic102 _ _ _ Shared02.fact87 Shared03.fact60 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact70 : T2Space (sp5) :=
  propLogic102 _ _ _ Shared02.fact88 Shared03.fact65 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic9 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact72 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ _ Shared02.fact99 Shared02.fact113 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h159 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h159
private theorem fact74 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h160 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition73
  have _h161 : Nonempty (Circle × unitInterval) := condition45
  propLogic104 _ _ _ fact72 fact41 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact75 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact76 : ¬(PreconnectedSpace (sp5)) :=
  have _h167 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition73
  have _h168 : Nonempty (Circle × unitInterval) := condition45
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact77 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic110 _ _ _ Shared03.fact113 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact76 fact77 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact79 : ¬(DiscreteTopology (sp5)) :=
  propLogic101 _ _ _ Shared02.fact109 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact76 fact79 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic47 _ _ _ Shared02.fact111 Shared03.fact87 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact82 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic110 _ _ _ Shared03.fact94 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact83 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic103 _ _ _ Shared02.fact112 Shared03.fact91 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact84 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic110 _ _ _ Shared03.fact102 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact85 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic101 _ _ _ Shared02.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact86 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic53 _ _ fact85 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact88 : T1Space (sp5) :=
  propLogic102 _ _ _ Shared02.fact118 Shared03.fact108 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact89 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic101 _ _ _ Shared02.fact114 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact90 : ¬(Finite (sp5)) :=
  propLogic101 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact91 : T0Space (sp5) :=
  propLogic102 _ _ _ Shared02.fact119 Shared03.fact106 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact93 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact94 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact99 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact100 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact101 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic148 _ _ _ fact98 fact100 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nontrivial (OnePoint TopologyByExample.LongRay) := by
  have h216 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h218 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h218
private theorem fact104 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h217 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition102
  have _h219 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition103
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact101 Shared02.fact50 («conditional_rule.sum-connected-td-symmetry» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h225 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h225
private theorem fact107 : ¬(PreconnectedSpace (sp7)) :=
  have _h226 : Nonempty (OnePoint TopologyByExample.LongRay) := condition106
  have _h227 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition103
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact108 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.LongRay := by
  have h234 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h234
private theorem fact110 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h235 : Nonempty TopologyByExample.LongRay := condition109
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
private theorem fact111 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic22 _ _ _ fact100 fact110 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact112 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact113 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ fact112 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic89 _ _ _ fact113 («conditional_rule.sum-totally-separated» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact115 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact107 fact114 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact116 : ¬(DiscreteTopology (sp7)) :=
  propLogic83 _ _ _ Shared02.fact28 («conditional_rule.sum-discrete» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact117 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic91 _ _ _ fact107 fact116 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact118 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay := TopologyByExample.LongRay.finitelyManyOrbits
private theorem fact119 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact120 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic14 _ _ _ fact119 Shared02.fact34 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact121 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact122 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h255 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h254 : T2Space TopologyByExample.LongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact122 h255
    exact h254
private theorem fact124 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact125 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
private theorem fact126 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
private theorem fact127 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic149 _ _ _ fact124 fact126 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact128 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic150 _ _ _ _ fact121 fact127 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact129 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic89 _ _ _ fact128 («conditional_rule.sum-open-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact130 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint TopologyByExample.LongRay) :=
  propLogic151 _ _ _ _ fact121 fact127 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem fact131 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h265 : Nontrivial (OnePoint TopologyByExample.LongRay) := condition102
  have _h266 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition103
  propLogic92 _ _ _ _ fact101 Shared02.fact50 fact130 («conditional_rule.sum-ctd-hfpp-left» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact132 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ fact124 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
private theorem fact133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic72 _ _ _ fact99 fact110 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem fact134 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ fact133 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact135 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
private theorem fact136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic152 _ _ _ _ _ fact132 fact101 fact134 fact135 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (h4 := h4))
private theorem fact137 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic89 _ _ _ fact136 («conditional_rule.sum-strongly-locally-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact138 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact139 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact138 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact140 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic43 _ _ fact139 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact141 : TopologyByExample.CountableDenseHomogeneousSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic53 _ _ fact140 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (h1 := h1))
private theorem fact142 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic14 _ _ _ fact141 Shared02.fact26 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact144 : T1Space (sp7) :=
  propLogic85 _ _ _ fact132 Shared02.fact46 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact145 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact146 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact123 fact145 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact147 : T2Space (sp7) :=
  propLogic85 _ _ _ fact146 Shared02.fact11 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact148 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared02.fact8 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact149 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact150 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ fact149 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact151 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
private theorem fact152 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic89 _ _ _ fact151 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact153 : ¬(Finite (sp7)) :=
  propLogic83 _ _ _ Shared02.fact32 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact154 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
private theorem fact155 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic26 _ _ fact154 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
private theorem fact156 : T0Space (sp7) :=
  propLogic85 _ _ _ fact155 Shared02.fact44 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition157 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h311 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty Bool := by
  have h314 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h314
  have h313 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h314
    exact (inferInstance))
  exact h313
private theorem fact159 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h312 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h315 : Nonempty Bool := condition158
  propLogic99 _ _ _ Shared01.fact69 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact160 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h318 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h319 : Nonempty Bool := condition158
  propLogic99 _ _ _ Shared01.fact67 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact161 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h322 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h323 : Nonempty Bool := condition158
  propLogic99 _ _ _ Shared01.fact64 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact162 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h326 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h327 : Nonempty Bool := condition158
  propLogic99 _ _ _ Shared01.fact52 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact163 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h330 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h331 : Nonempty Bool := condition158
  propLogic99 _ _ _ Shared01.fact72 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact164 : CompactSpace (sp8) :=
  propLogic47 _ _ _ Shared01.fact53 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact165 : T2Space (sp8) :=
  propLogic47 _ _ _ Shared01.fact48 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact166 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  propLogic9 _ _ _ fact164 fact165 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp8)))
private theorem fact167 : TopologyByExample.ScatteredSpace (sp8) :=
  propLogic47 _ _ _ Shared01.fact46 Shared03.fact2 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact168 : ¬(DiscreteTopology (sp8)) :=
  have _h343 : Nonempty Bool := condition158
  propLogic41 _ _ Shared01.fact66 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact169 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic17 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp8)))
private theorem fact170 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact171 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact172 : ¬(PreconnectedSpace (sp8)) :=
  have _h352 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h353 : Nonempty Bool := condition158
  propLogic101 _ _ _ Shared01.fact59 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact172 fact168 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact174 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp8)) :=
  have _h358 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h359 : Nonempty Bool := condition158
  propLogic101 _ _ _ Shared01.fact65 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact175 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  propLogic10 _ _ _ fact167 fact174 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp8)))
private theorem fact176 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic10 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp8)))
private theorem fact177 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h365 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h366 : Nonempty Bool := condition158
  propLogic107 _ _ _ Shared03.fact28 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact179 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic53 _ _ Shared01.fact70 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h1 := h1))
private theorem fact180 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic153 _ _ _ _ _ fact179 Shared03.fact1 («conditional_rule.product-discrete-cdh» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact182 : T1Space (sp8) :=
  propLogic47 _ _ _ Shared01.fact49 Shared03.fact46 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact183 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h379 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h380 : Nonempty Bool := condition158
  propLogic101 _ _ _ Shared01.fact68 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact184 : ¬(Finite (sp8)) :=
  have _h383 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  have _h384 : Nonempty Bool := condition158
  propLogic101 _ _ _ Shared01.fact51 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact185 : T0Space (sp8) :=
  propLogic47 _ _ _ Shared01.fact71 Shared03.fact3 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ Shared01.fact69 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact187 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact188 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact64 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact189 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact52 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact190 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ Shared01.fact72 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact191 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic44 _ _ _ Shared01.fact46 Shared01.fact49 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact192 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic9 _ _ _ Shared01.fact53 Shared01.fact48 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nontrivial TopologyByExample.FourPointCrown := by
  have h403 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h403
private theorem fact194 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h404 : Nontrivial TopologyByExample.FourPointCrown := condition193
  have _h405 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic108 _ _ _ _ _ Shared03.fact134 fact191 Shared03.fact128 fact192 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact195 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h408 : Nontrivial TopologyByExample.FourPointCrown := condition193
  have _h409 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 fact191 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact196 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared03.fact129 Shared01.fact71 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact197 : ¬(T1Space (sp2)) :=
  propLogic101 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ _ fact196 fact197 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty TopologyByExample.FourPointCrown := by
  have h419 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h419
private theorem fact200 : ¬(PreconnectedSpace (sp2)) :=
  have _h420 : Nonempty TopologyByExample.FourPointCrown := condition199
  have _h421 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact201 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact202 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact200 fact201 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact203 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ Shared01.fact66 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact200 fact203 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact205 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ _ Shared01.fact46 Shared01.fact65 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h433 : Nontrivial TopologyByExample.FourPointCrown := condition193
  have _h434 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic84 _ _ _ _ Shared03.fact134 fact191 fact205 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact207 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic10 _ _ _ Shared01.fact46 Shared01.fact66 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic110 _ _ _ fact207 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact209 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.hfpp
private theorem fact210 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h441 : Nontrivial TopologyByExample.FourPointCrown := condition193
  have _h442 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic92 _ _ _ _ Shared03.fact134 fact191 fact209 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact211 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic110 _ _ _ fact211 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact213 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic110 _ _ _ Shared01.fact70 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact214 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic53 _ _ fact213 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact215 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact215 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact217 : ¬(T2Space (sp2)) :=
  propLogic101 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact218 : CompactSpace (sp2) :=
  propLogic102 _ _ _ Shared03.fact127 Shared01.fact53 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic110 _ _ _ Shared01.fact68 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact220 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ Shared01.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact221 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic35 _ _ Shared01.fact69 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact222 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared01.fact67 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact223 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared01.fact64 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact224 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared01.fact52 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact225 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared01.fact72 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact226 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic33 _ _ fact192 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact227 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h477 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact228 : T0Space (sp3) :=
  propLogic33 _ _ Shared01.fact71 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact229 : ¬(T1Space (sp3)) :=
  have _h483 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact230 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ _ fact228 fact229 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact231 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact232 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact233 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic35 _ _ fact205 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact234 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h493 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact235 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact236 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact237 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic35 _ _ Shared01.fact70 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact238 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic53 _ _ fact237 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact239 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h505 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact240 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact241 : ¬(T2Space (sp3)) :=
  have _h509 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact242 : CompactSpace (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact243 : PreconnectedSpace (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h516 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact245 : ¬(DiscreteTopology (sp3)) :=
  have _h519 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact246 : ¬(Finite (sp3)) :=
  propLogic35 _ _ Shared01.fact51 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact247 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact69 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact248 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact249 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact64 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact250 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact52 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact251 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact72 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nontrivial (CofiniteTopology ℕ) := by
  have h535 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h535
  have h534 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h535
    exact (inferInstance))
  exact h534
private theorem fact253 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h536 : Nontrivial (CofiniteTopology ℕ) := condition252
  have _h537 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic82 _ _ _ _ _ Shared00.fact111 fact191 Shared00.fact104 fact192 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h540 : Nontrivial (CofiniteTopology ℕ) := condition252
  have _h541 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 fact191 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact255 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition256 : Nonempty (CofiniteTopology ℕ) := by
  have h548 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h548
  have h547 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h548
    exact (inferInstance))
  exact h547
private theorem fact257 : ¬(PreconnectedSpace (sp6)) :=
  have _h549 : Nonempty (CofiniteTopology ℕ) := condition256
  have _h550 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact258 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact259 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact257 fact258 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact260 : ¬(DiscreteTopology (sp6)) :=
  propLogic83 _ _ _ Shared01.fact66 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact261 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact257 fact260 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact262 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h560 : Nontrivial (CofiniteTopology ℕ) := condition252
  have _h561 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic84 _ _ _ _ Shared00.fact111 fact191 fact205 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact263 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic83 _ _ _ fact207 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact264 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h566 : Nontrivial (CofiniteTopology ℕ) := condition252
  have _h567 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition157
  propLogic92 _ _ _ _ Shared00.fact111 fact191 fact209 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact265 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic83 _ _ _ fact211 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact266 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic83 _ _ _ Shared01.fact70 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact267 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic53 _ _ fact266 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp6)) (h1 := h1))
private theorem fact268 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact269 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact270 : T1Space (sp6) :=
  propLogic85 _ _ _ Shared00.fact98 Shared01.fact49 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact271 : ¬(T2Space (sp6)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact272 : CompactSpace (sp6) :=
  propLogic85 _ _ _ Shared00.fact103 Shared01.fact53 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic83 _ _ _ Shared01.fact68 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact274 : ¬(Finite (sp6)) :=
  propLogic83 _ _ _ Shared01.fact51 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact275 : T0Space (sp6) :=
  propLogic85 _ _ _ Shared00.fact99 Shared01.fact71 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact276 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic107 _ _ _ Shared00.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact277 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic107 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact278 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic107 _ _ _ Shared00.fact21 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact279 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic107 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact280 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic107 _ _ _ Shared00.fact32 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact281 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact282 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact283 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact284 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic9 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := by
  have h604 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nontrivial
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty TopologyByExample.Appert := by
  have h606 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h606
private theorem fact287 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h605 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition285
  have _h607 : Nonempty TopologyByExample.Appert := condition286
  propLogic108 _ _ _ _ _ fact281 Shared00.fact15 fact284 Shared00.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h610 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition285
  have _h611 : Nonempty TopologyByExample.Appert := condition286
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ fact281 Shared00.fact15 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition290 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := by
  have h617 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  exact h617
private theorem fact291 : ¬(PreconnectedSpace (sp4)) :=
  have _h618 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition290
  have _h619 : Nonempty TopologyByExample.Appert := condition286
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact292 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem fact293 : ¬(Subsingleton TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact294 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic22 _ _ _ fact281 fact293 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact295 : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact296 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic101 _ _ _ fact295 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact297 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact291 fact296 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact298 : ¬(DiscreteTopology (sp4)) :=
  propLogic110 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact299 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ fact291 fact298 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact300 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h635 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition285
  have _h636 : Nonempty TopologyByExample.Appert := condition286
  propLogic84 _ _ _ _ fact281 Shared00.fact15 fact292 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact301 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact28 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact302 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h644 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := condition290
    have h645 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - h644
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      let : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := h644
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space)
    have h643 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space := propLogic9 (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact282 fact302 h645
    exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h646 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) → (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
    have h642 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := propLogic19 (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, letI := o; OrderTopology TopologyByExample.ClosedLongRayCPlus.Space) (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) fact281 fact303 h646
    exact h642
private theorem fact305 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact306 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h648 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := condition285
  have _h649 : Nonempty TopologyByExample.Appert := condition286
  propLogic92 _ _ _ _ fact281 Shared00.fact15 fact305 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact307 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact308 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact309 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h658 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h655 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic156 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact281 fact302 fact309 h658
  exact h655
private theorem fact311 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic101 _ _ _ fact310 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact312 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic53 _ _ fact311 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact289 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact314 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact315 : T1Space (sp4) :=
  propLogic102 _ _ _ fact314 Shared00.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact316 : T2Space (sp4) :=
  propLogic102 _ _ _ fact283 Shared00.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact317 : ¬(CompactSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact318 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic110 _ _ _ Shared00.fact27 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact319 : ¬(Finite (sp4)) :=
  propLogic110 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact320 : T0Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact321 : T0Space (sp4) :=
  propLogic102 _ _ _ fact320 Shared00.fact31 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact322 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic93 _ _ _ Shared03.fact95 («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact323 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared03.fact85 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact324 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared03.fact80 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact325 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared03.fact54 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact326 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic93 _ _ _ Shared03.fact53 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact327 : LocallyCompactSpace (sp10) :=
  propLogic85 _ _ _ Shared00.fact62 fact7 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact328 : LocallyConnectedSpace (sp10) :=
  propLogic85 _ _ _ fact39 fact10 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact329 : T2Space (sp10) :=
  propLogic85 _ _ _ Shared03.fact62 fact11 («conditional_rule.sum-t2» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact330 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  propLogic74 _ _ _ _ fact327 fact328 fact329 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (sp10)))
private theorem fact331 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic83 _ _ _ fact19 («conditional_rule.sum-open-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp10)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact332 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h707 : Nonempty ℝ := condition0
  let : Nonempty ℝ := h707
  have h708 : Nonempty (Set.Ico (0 : ℝ) 1) := condition1
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h708
  have h706 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h706
private theorem fact335 : ¬(PreconnectedSpace (sp10)) :=
  have _h705 : Nonempty Circle := condition43
  have _h709 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := condition334
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact336 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact112 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact337 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic90 _ _ _ fact335 fact336 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact338 : ¬(DiscreteTopology (sp10)) :=
  propLogic89 _ _ _ Shared03.fact77 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact339 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic91 _ _ _ fact335 fact338 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact340 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact75 fact17 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact341 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  propLogic97 _ _ _ Shared03.fact90 fact20 («conditional_rule.sum-hfpp-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact342 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp10)) :=
  propLogic83 _ _ _ fact23 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact343 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic19 _ _ _ Shared01.fact248 Shared01.fact186 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact344 : SecondCountableTopology (sp10) :=
  propLogic85 _ _ _ Shared03.fact98 fact343 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact345 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic40 _ _ _ fact344 fact331 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp10)))
private theorem fact346 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact347 : T1Space (sp10) :=
  propLogic85 _ _ _ Shared03.fact107 fact25 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact348 : ¬(CompactSpace (sp10)) :=
  propLogic83 _ _ _ fact26 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact349 : TopologicalSpace.MetrizableSpace (sp10) :=
  propLogic85 _ _ _ Shared03.fact61 fact27 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact350 : ¬(Finite (sp10)) :=
  propLogic89 _ _ _ Shared03.fact83 («conditional_rule.sum-finite» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact351 : T0Space (sp10) :=
  propLogic85 _ _ _ Shared03.fact103 fact30 («conditional_rule.sum-t0» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact352 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic93 _ _ _ Shared03.fact96 («conditional_rule.sum-not-rigid-clauses» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact353 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ _ Shared03.fact86 («conditional_rule.sum-finite-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact354 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ _ Shared03.fact81 («conditional_rule.sum-countable-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact355 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ _ Shared03.fact57 («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact356 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ _ Shared03.fact109 («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact357 : ¬(TopologyByExample.HasIsolatedPoint (Circle × unitInterval)) :=
  propLogic71 _ _ _ Shared00.fact56 («conditional_rule.product-has-isolated-point» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition358 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h757 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h757
  have h758 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h757
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h758
  have h756 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h757
    let h_infinite := h758
    exact (inferInstance))
  exact h756
private theorem fact359 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h755 : Nonempty (Circle × unitInterval) := condition45
  have _h759 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic118 _ _ _ _ _ Shared00.fact127 Shared03.fact66 Shared00.fact134 fact357 («conditional_rule.sum-nd-compact-open» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact360 : ¬(TotallyDisconnectedSpace (Circle × unitInterval)) :=
  have _h763 : Nonempty Circle := condition43
  have _h764 : Nonempty unitInterval := condition44
  propLogic71 _ _ _ Shared03.fact111 («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (unitInterval)))
private theorem fact361 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h766 : Nonempty (Circle × unitInterval) := condition45
  have _h767 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic124 _ _ _ _ _ fact360 Shared00.fact156 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact362 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact361 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact363 : ¬(PreconnectedSpace (sp1)) :=
  have _h773 : Nonempty (Circle × unitInterval) := condition45
  have _h774 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact364 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic89 _ _ _ Shared03.fact113 («conditional_rule.sum-totally-separated» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact365 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact363 fact364 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact366 : ¬(DiscreteTopology (sp1)) :=
  propLogic89 _ _ _ Shared03.fact82 («conditional_rule.sum-discrete» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact367 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic91 _ _ _ fact363 fact366 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact368 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic14 _ _ _ Shared03.fact87 Shared00.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact369 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic89 _ _ _ Shared03.fact94 («conditional_rule.sum-open-orbits» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact370 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic97 _ _ _ Shared03.fact91 Shared00.fact142 («conditional_rule.sum-hfpp-reflects» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact371 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic89 _ _ _ Shared03.fact102 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact372 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic83 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact373 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic53 _ _ fact372 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact374 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact375 : T1Space (sp1) :=
  propLogic85 _ _ _ Shared03.fact108 Shared00.fact152 («conditional_rule.sum-t1» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact376 : T2Space (sp1) :=
  propLogic85 _ _ _ Shared03.fact65 Shared00.fact151 («conditional_rule.sum-t2» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact377 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact378 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic85 _ _ _ Shared03.fact93 Shared00.fact144 («conditional_rule.sum-metrizable» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact379 : ¬(Finite (sp1)) :=
  propLogic89 _ _ _ Shared03.fact84 («conditional_rule.sum-finite» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact380 : T0Space (sp1) :=
  propLogic85 _ _ _ Shared03.fact106 Shared00.fact150 («conditional_rule.sum-t0» (X := (Circle × unitInterval)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact381 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem fact382 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ _ fact381 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact383 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
private theorem fact384 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
private theorem fact385 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact386 : ¬(AlexandrovDiscrete TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact385 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact387 : ¬(Finite TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact388 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact383 fact387 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact389 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ fact388 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact390 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem fact391 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact392 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact391 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact393 : ¬(Countable TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ fact390 fact392 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact394 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact383 fact393 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact395 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ fact394 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact396 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact129 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact397 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact398 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem fact399 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem fact400 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact401 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedInfiniteBroom :=
  propLogic9 _ _ _ fact398 fact400 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact402 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem fact403 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact404 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact405 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic39 _ _ _ _ fact403 fact404 fact392 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition406 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h846 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h846
private theorem fact407 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h847 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition406
  have _h848 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic118 _ _ _ _ _ Shared00.fact127 fact401 Shared00.fact134 fact405 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact408 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h851 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition406
  have _h852 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic98 _ _ _ fact384 Shared00.fact143 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact409 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact408 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact410 : ¬(PreconnectedSpace (sp0)) :=
  have _h858 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition406
  have _h859 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact411 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic22 _ _ _ fact403 fact391 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact412 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact411 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact413 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic89 _ _ _ fact412 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact414 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact410 fact413 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact415 : ¬(DiscreteTopology (sp0)) :=
  propLogic89 _ _ _ fact391 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact416 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ fact410 fact415 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact417 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic14 _ _ _ fact383 Shared00.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact418 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact419 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic72 _ _ _ fact403 fact418 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact420 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic89 _ _ _ fact419 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact421 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact422 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h881 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition406
  have _h882 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition358
  propLogic106 _ _ _ _ Shared00.fact127 fact421 fact405 («conditional_rule.sum-nd-hfpp-left» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact423 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact419 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact424 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic89 _ _ _ fact423 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact425 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact426 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic53 _ _ fact425 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact427 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact409 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact428 : T1Space (sp0) :=
  propLogic85 _ _ _ fact404 Shared00.fact152 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact429 : T2Space (sp0) :=
  propLogic85 _ _ _ fact400 Shared00.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact430 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact431 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic85 _ _ _ fact399 Shared00.fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact432 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ fact387 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact433 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact404 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact434 : T0Space (sp0) :=
  propLogic85 _ _ _ fact433 Shared00.fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
-- 00000100001000001101100: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T1Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (T2Space (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact2, fact3, fact4, fact5, fact6, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact20, fact23, fact22, fact24, fact25, fact11, fact26, fact18, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  Core.mk_realises 1770528 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_false fact19) (dec_false fact20) (dec_false fact23) (dec_false fact22) (dec_false fact24) (dec_true fact25) (dec_true fact11) (dec_false fact26) (dec_true fact18) (dec_true fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1770528 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, fact30, realises10⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact38, fact46, fact47, fact50, fact52, fact53, fact54, fact55, fact56, fact58, fact59, fact60, fact37, fact36, fact48, fact61, fact51, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact38) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact37) (dec_true fact36) (dec_false fact48) (dec_true fact61) (dec_false fact51) (dec_false fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact63, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact64, fact65, fact66, fact67, fact68, fact71, fact74, fact75, fact78, fact80, fact81, fact82, fact83, fact84, fact86, fact87, fact88, fact70, fact69, fact76, fact89, fact79, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact71) (dec_false fact74) (dec_false fact75) (dec_false fact78) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_true fact70) (dec_true fact69) (dec_false fact76) (dec_false fact89) (dec_false fact79) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact91, realises71⟩
-- 00000000001010101100000: sum(closed-long-ray, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.RigidSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact92, fact93, fact94, fact95, fact96, fact97, fact104, fact105, fact115, fact117, fact120, fact129, fact131, fact137, fact142, fact143, fact144, fact147, fact148, fact107, fact152, fact116, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (218112 : Nat).testBit i.val) :=
  Core.mk_realises 218112 (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact104) (dec_false fact105) (dec_false fact115) (dec_false fact117) (dec_true fact120) (dec_false fact129) (dec_true fact131) (dec_false fact137) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_true fact147) (dec_false fact148) (dec_false fact107) (dec_false fact152) (dec_false fact116) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218112 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact156, realises105⟩
-- 00000100000000101110000: product(closed-ordinal-c-plus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) := ⟨fact159, fact160, fact161, fact162, fact163, fact166, fact169, fact170, fact171, fact173, fact175, fact176, fact177, fact178, fact180, fact181, fact182, fact165, fact164, fact172, fact183, fact168, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)) = (fun i ↦ (475168 : Nat).testBit i.val) :=
  Core.mk_realises 475168 (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact166) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact180) (dec_false fact181) (dec_true fact182) (dec_true fact165) (dec_true fact164) (dec_false fact172) (dec_false fact183) (dec_false fact168) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (475168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)), inferInstance, fact185, realises125⟩
-- 00000100000010100010000: sum(four-point-crown, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact186, fact187, fact188, fact189, fact190, fact194, fact195, fact198, fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact197, fact217, fact218, fact200, fact219, fact203, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (282656 : Nat).testBit i.val) :=
  Core.mk_realises 282656 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact194) (dec_false fact195) (dec_false fact198) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_true fact210) (dec_false fact212) (dec_true fact214) (dec_false fact216) (dec_false fact197) (dec_false fact217) (dec_true fact218) (dec_false fact200) (dec_false fact219) (dec_false fact203) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (282656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact196, realises131⟩
-- 00000100000010100011000: open-extension(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact238, fact240, fact229, fact241, fact242, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (806944 : Nat).testBit i.val) :=
  Core.mk_realises 806944 (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_true fact238) (dec_false fact240) (dec_false fact229) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact228, realises132⟩
-- 00000100000010101010000: sum(cofinite-naturals, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact259, fact261, fact262, fact263, fact264, fact265, fact267, fact269, fact270, fact271, fact272, fact257, fact273, fact260, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (348192 : Nat).testBit i.val) :=
  Core.mk_realises 348192 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_true fact267) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_true fact272) (dec_false fact257) (dec_false fact273) (dec_false fact260) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (348192 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact275, realises133⟩
-- 00000100000010101100000: sum(closed-long-ray-c-plus, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) := ⟨fact276, fact277, fact278, fact279, fact280, fact287, fact288, fact289, fact297, fact299, fact300, fact301, fact306, fact307, fact312, fact313, fact315, fact316, fact317, fact291, fact318, fact298, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (217120 : Nat).testBit i.val) :=
  Core.mk_realises 217120 (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact306) (dec_false fact307) (dec_true fact312) (dec_false fact313) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact291) (dec_false fact318) (dec_false fact298) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)), inferInstance, fact321, realises134⟩
-- 00000100001000001100100: sum(circle, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (T1Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T2Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(Finite ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) := ⟨fact322, fact323, fact324, fact325, fact326, fact330, fact332, fact333, fact337, fact339, fact340, fact331, fact341, fact342, fact345, fact346, fact347, fact329, fact348, fact335, fact349, fact338, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  Core.mk_realises 1246240 (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact330) (dec_false fact332) (dec_false fact333) (dec_false fact337) (dec_false fact339) (dec_true fact340) (dec_false fact331) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_true fact329) (dec_false fact348) (dec_false fact335) (dec_true fact349) (dec_false fact338) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, fact351, realises138⟩
-- 00000100001000101100100: sum(closed-annulus, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact352, fact353, fact354, fact355, fact356, fact359, fact361, fact362, fact365, fact367, fact368, fact369, fact370, fact371, fact373, fact374, fact375, fact376, fact377, fact363, fact378, fact366, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  Core.mk_realises 1262624 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact359) (dec_false fact361) (dec_false fact362) (dec_false fact365) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_false fact377) (dec_false fact363) (dec_true fact378) (dec_false fact366) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262624 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact380, realises142⟩
-- 00000100001010101100100: sum(closed-infinite-broom, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact382, fact389, fact395, fact396, fact397, fact407, fact408, fact409, fact414, fact416, fact417, fact420, fact422, fact424, fact426, fact427, fact428, fact429, fact430, fact410, fact431, fact415, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  Core.mk_realises 1266720 (dec_false fact382) (dec_false fact389) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact414) (dec_false fact416) (dec_true fact417) (dec_false fact420) (dec_true fact422) (dec_false fact424) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_false fact430) (dec_false fact410) (dec_true fact431) (dec_false fact415) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact434, realises153⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
