/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.PolishSpacesProperties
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (ℝ)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (ℝ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ Shared00.fact51 («conditional_rule.closed-extension-rigid» (X := (ℝ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ Shared00.fact40 («conditional_rule.closed-extension-finite-homeo» (X := (ℝ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ Shared00.fact35 («conditional_rule.closed-extension-countable-homeo» (X := (ℝ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ Shared00.fact23 («conditional_rule.closed-extension-abelian-homeo» (X := (ℝ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ Shared00.fact22 («conditional_rule.closed-extension-torsion-homeo» (X := (ℝ)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic94 _ _ Shared00.fact26 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact6 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic80 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact7 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact8 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact9 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact10 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic94 _ _ Shared00.fact41 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact11 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h25 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic82 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℝ)))
private theorem fact12 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-hfpp» (X := (ℝ)))
private theorem fact13 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h32 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.closed-extension-not-cdh» (X := (ℝ)))
private theorem fact15 : T0Space (sp0) :=
  propLogic94 _ _ Shared00.fact54 («conditional_rule.closed-extension-t0» (X := (ℝ)))
private theorem fact16 : ¬(T2Space (sp0)) :=
  have _h38 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
private theorem fact17 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ _ fact15 fact16 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact18 : ¬(T1Space (sp0)) :=
  have _h42 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
private theorem fact19 : ¬(CompactSpace (sp0)) :=
  propLogic93 _ _ Shared00.fact25 («conditional_rule.closed-extension-compact» (X := (ℝ)))
private theorem fact20 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic83 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
private theorem fact21 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact22 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h54 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
private theorem fact24 : ¬(DiscreteTopology (sp0)) :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact25 : ¬(Finite (sp0)) :=
  propLogic93 _ _ Shared00.fact39 («conditional_rule.closed-extension-finite» (X := (ℝ)))
private theorem fact26 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic93 _ _ Shared00.fact51 («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem fact27 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ Shared00.fact40 («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem fact28 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ Shared00.fact35 («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem fact29 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ Shared00.fact23 («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact30 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic93 _ _ Shared00.fact22 («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem fact31 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic94 _ _ Shared00.fact26 («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
private theorem fact32 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h72 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic80 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact33 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact32 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact34 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact35 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact36 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic94 _ _ Shared00.fact41 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem fact37 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h83 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem fact38 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem fact39 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact40 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
private theorem fact41 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact40 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
private theorem fact42 : LindelofSpace ℝ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
private theorem fact43 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic21 _ _ _ Shared00.fact47 fact42 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h96 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic84 _ _ fact43 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem fact45 : T0Space (sp1) :=
  propLogic94 _ _ Shared00.fact54 («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem fact46 : ¬(T2Space (sp1)) :=
  have _h102 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact48 : ¬(T1Space (sp1)) :=
  have _h106 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem fact49 : CompactSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem fact50 : PreconnectedSpace (sp1) :=
  propLogic83 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact51 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h113 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem fact52 : ¬(DiscreteTopology (sp1)) :=
  have _h116 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic50 _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem fact53 : ¬(Finite (sp1)) :=
  propLogic93 _ _ Shared00.fact39 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℕ)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ))) :=
  propLogic55 _ _ _ Shared03.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ)) :=
  have _h131 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h133 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h133
  have _h132 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h133
    exact (inferInstance))
  propLogic56 _ _ _ _ _ Shared03.fact0 Shared00.fact26 Shared03.fact6 Shared00.fact42 («conditional_rule.sum-nd-compact-open» (X := (ℝ)) (Y := (ℕ)))
private theorem fact60 : ¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  have _h136 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h138 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h138
  have _h137 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h138
    exact (inferInstance))
  propLogic95 _ _ _ _ _ Shared00.fact55 Shared03.fact28 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact61 : ¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact62 : ¬(PreconnectedSpace ((ℝ) ⊕ (ℕ))) :=
  have _h144 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  have _h145 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h146
    exact (inferInstance))
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℕ)))
private theorem fact63 : ¬(TotallySeparatedSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic96 _ _ _ Shared00.fact56 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℕ)))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic52 _ _ _ fact62 fact63 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℝ) ⊕ (ℕ))) (h2 := h2))
private theorem fact65 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic29 _ _ _ Shared00.fact41 Shared03.fact14 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact67 : TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic29 _ _ _ Shared00.fact49 Shared03.fact18 (fun _ _ ↦ «conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℕ)))
private theorem fact68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ))) :=
  propLogic97 _ _ _ Shared00.fact43 Shared03.fact15 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℕ)))
private theorem fact69 : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic29 _ _ _ Shared00.fact48 Shared03.fact17 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact70 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic29 _ _ _ Shared00.fact33 Shared03.fact10 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ)) (Y := (ℕ)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ))) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℝ) ⊕ (ℕ))))
private theorem fact72 : T1Space ((ℝ) ⊕ (ℕ)) :=
  propLogic60 _ _ _ Shared00.fact53 Shared03.fact24 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℕ)))
private theorem fact73 : T2Space ((ℝ) ⊕ (ℕ)) :=
  propLogic60 _ _ _ Shared00.fact52 Shared03.fact23 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℕ)))
private theorem fact74 : ¬(CompactSpace ((ℝ) ⊕ (ℕ))) :=
  propLogic58 _ _ _ Shared03.fact5 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℕ)))
private theorem fact75 : TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ)) :=
  propLogic60 _ _ _ Shared00.fact47 Shared03.fact16 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℕ)))
private theorem fact76 : ¬(DiscreteTopology ((ℝ) ⊕ (ℕ))) :=
  propLogic96 _ _ _ Shared00.fact37 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℕ)))
private theorem fact77 : ¬(Finite ((ℝ) ⊕ (ℕ))) :=
  propLogic58 _ _ _ Shared03.fact1 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℕ)))
private theorem fact78 : T0Space ((ℝ) ⊕ (ℕ)) :=
  propLogic60 _ _ _ Shared00.fact54 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℕ)))
private theorem fact79 : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogic24 _ _ _ _ Shared00.fact48 Shared00.fact54 Shared00.fact37 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℝ)))
-- 00000100001010000001000: closed-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact17, fact18, fact16, fact19, fact21, fact22, fact24, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ)) = (fun i ↦ (529440 : Nat).testBit i.val) :=
  Core.mk_realises 529440 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact10) (dec_false fact11) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact17) (dec_false fact18) (dec_false fact16) (dec_false fact19) (dec_true fact21) (dec_false fact22) (dec_false fact24) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ)), inferInstance, fact15, realises11⟩
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact44, fact47, fact48, fact46, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_true fact38) (dec_false fact39) (dec_false fact44) (dec_false fact47) (dec_false fact48) (dec_false fact46) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, fact45, realises12⟩
-- 00000100001101101100100: sum(real-line, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (ℕ)))) ∧ (T1Space ((ℝ) ⊕ (ℕ))) ∧ (T2Space ((ℝ) ⊕ (ℕ))) ∧ (¬(CompactSpace ((ℝ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((ℝ) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℝ) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (ℕ)))) ∧ (¬(Finite ((ℝ) ⊕ (ℕ)))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact62, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((ℝ) ⊕ (ℕ)) = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  Core.mk_realises 1272864 (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact62) (dec_true fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272864 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (ℕ)), inferInstance, fact78, realises17⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared00.fact51, Shared00.fact40, Shared00.fact35, Shared00.fact23, Shared00.fact22, Shared00.fact26, Shared00.fact34, Shared00.fact21, fact79, fact80, Shared00.fact41, Shared00.fact49, Shared00.fact43, Shared00.fact48, Shared00.fact33, Shared00.fact20, Shared00.fact53, Shared00.fact52, Shared00.fact25, Shared00.fact29, Shared00.fact47, Shared00.fact37, Shared00.fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared00.fact51) (dec_false Shared00.fact40) (dec_false Shared00.fact35) (dec_false Shared00.fact23) (dec_false Shared00.fact22) (dec_true Shared00.fact26) (dec_true Shared00.fact34) (dec_true Shared00.fact21) (dec_true fact79) (dec_false fact80) (dec_true Shared00.fact41) (dec_true Shared00.fact49) (dec_false Shared00.fact43) (dec_true Shared00.fact48) (dec_true Shared00.fact33) (dec_true Shared00.fact20) (dec_true Shared00.fact53) (dec_true Shared00.fact52) (dec_false Shared00.fact25) (dec_true Shared00.fact29) (dec_true Shared00.fact47) (dec_false Shared00.fact37) (dec_false Shared00.fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared00.fact54, realises27⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
