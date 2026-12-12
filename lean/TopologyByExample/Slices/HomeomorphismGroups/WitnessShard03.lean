/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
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
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp1 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp2 := TopologyByExample.CocountableTopology ℝ
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic9 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact4 : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.cocountableReal_stronglyTwoHomogeneous
private theorem fact5 : TopologyByExample.BihomogeneousSpace (sp2) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact6 : TopologyByExample.HomogeneousSpace (sp2) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  have h12 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h12
  (by
    let X := ℝ
    let h_uncountable := h12
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact8 : ¬(Countable (sp2)) :=
  propLogic9 _ _ fact7 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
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
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic37 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic99 _ _ _ _ fact10 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (sp2)))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp2)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
private theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) := TopologyByExample.HomeoGroups.cocountableReal_cdh
private theorem fact20 : ¬(TopologyByExample.SoberSpace (sp2)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact21 : ¬(T2Space (sp2)) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp2)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic5 _ _ _ fact12 fact21 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact23 : TopologyByExample.AnticompactSpace (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact24 : ¬(Finite (sp2)) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact25 : ¬(CompactSpace (sp2)) :=
  propLogic10 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp2)))
private theorem fact26 : PreirreducibleSpace (sp2) :=
  have h40 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h40
  (by
    let X := ℝ
    let h_uncountable := h40
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
private theorem fact27 : TopologyByExample.StronglyConnectedSpace (sp2) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (sp2)))
private theorem fact28 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (sp2)))
private theorem fact29 : LindelofSpace (sp2) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact30 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic7 _ _ _ fact29 fact7 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp2)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic54 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic54 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic54 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic54 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic54 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nontrivial TopologyByExample.RigidDendrite := by
  have h57 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty ℕ := by
  have h60 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h60
  have h59 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h60
    exact (inferInstance))
  exact h59
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h58 : Nontrivial TopologyByExample.RigidDendrite := condition36
  have _h61 : Nonempty ℕ := condition37
  propLogic85 _ _ _ _ _ Shared01.fact60 Shared03.fact69 Shared01.fact57 Shared03.fact47 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact39 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h64 : Nontrivial TopologyByExample.RigidDendrite := condition36
  have _h65 : Nonempty ℕ := condition37
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact60 Shared03.fact69 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact40 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact39 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty TopologyByExample.RigidDendrite := by
  have h71 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h71
private theorem fact42 : ¬(PreconnectedSpace (sp1)) :=
  have _h72 : Nonempty TopologyByExample.RigidDendrite := condition41
  have _h73 : Nonempty ℕ := condition37
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact43 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact81 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic60 _ _ _ fact42 fact43 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact45 : ¬(DiscreteTopology (sp1)) :=
  propLogic63 _ _ _ Shared01.fact69 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic48 _ _ _ fact42 fact45 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact47 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h83 : Nontrivial TopologyByExample.RigidDendrite := condition36
  have _h84 : Nonempty ℕ := condition37
  propLogic61 _ _ _ _ Shared01.fact60 Shared03.fact69 Shared01.fact72 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic63 _ _ _ Shared01.fact77 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h89 : Nontrivial TopologyByExample.RigidDendrite := condition36
  have _h90 : Nonempty ℕ := condition37
  propLogic62 _ _ _ _ Shared01.fact60 Shared03.fact69 Shared01.fact75 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact50 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact51 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h95 : Nontrivial TopologyByExample.RigidDendrite := condition36
  have _h96 : Nonempty ℕ := condition37
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact98 Shared03.fact62 Shared01.fact60 Shared03.fact69 Shared01.fact66 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact40 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact53 : T1Space (sp1) :=
  propLogic55 _ _ _ Shared03.fact104 Shared03.fact65 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact54 : T2Space (sp1) :=
  propLogic55 _ _ _ Shared03.fact103 Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact55 : ¬(CompactSpace (sp1)) :=
  propLogic75 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact56 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic55 _ _ _ Shared03.fact94 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact57 : ¬(Finite (sp1)) :=
  propLogic75 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact58 : T0Space (sp1) :=
  propLogic55 _ _ _ Shared03.fact101 Shared03.fact63 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact59 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
private theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact62 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
private theorem fact63 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact64 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
private theorem fact65 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
private theorem fact66 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ _ fact62 fact64 fact66 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
private theorem fact69 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
private theorem fact70 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact71 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact72 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact73 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic99 _ _ _ _ fact62 fact64 fact66 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact74 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact75 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic24 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact77 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
private theorem fact78 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h136 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h136
  (by
    let X := ℕ
    let h_infinite := h136
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic5 _ _ _ fact64 fact78 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact80 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h139 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h139
  (by
    let X := ℕ
    let h_infinite := h139
    exact (inferInstance))
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact78 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact82 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact83 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic47 _ _ fact1 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact3 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact9 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact14 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ fact2 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic47 _ _ fact0 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty (sp2) := by
  have h160 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h160
  have h159 : Nonempty (sp2) := (by
    let X := ℝ
    let h_uncountable := h160
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h159
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h161 : Nonempty (sp2) := condition90
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact92 : T0Space (sp0) :=
  propLogic35 _ _ fact12 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact93 : ¬(T1Space (sp0)) :=
  have _h167 : Nonempty (sp2) := condition90
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact94 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact97 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic35 _ _ fact16 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h177 : Nonempty (sp2) := condition90
  propLogic101 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact99 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact101 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic47 _ _ fact7 («conditional_rule.open-extension-separable» (X := (sp2)))
private theorem fact102 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic20 _ _ fact101 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact103 : ¬(T2Space (sp0)) :=
  have _h189 : Nonempty (sp2) := condition90
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact104 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic5 _ _ _ fact92 fact103 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact105 : CompactSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact106 : PreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact107 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h197 : Nonempty (sp2) := condition90
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact108 : ¬(DiscreteTopology (sp0)) :=
  have _h200 : Nonempty (sp2) := condition90
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact109 : ¬(Finite (sp0)) :=
  propLogic47 _ _ fact24 («conditional_rule.open-extension-finite» (X := (sp2)))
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
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact38, fact39, fact40, fact44, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact42, fact56, fact45, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact42) (dec_true fact56) (dec_false fact45) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact58, realises9⟩
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨fact61, fact60, fact59, fact67, fact68, fact69, fact72, fact71, fact70, fact73, fact76, fact74, fact77, fact62, fact65, fact79, fact63, fact78, fact75, fact80, fact81, fact66, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false fact61) (dec_false fact60) (dec_false fact59) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact72) (dec_true fact71) (dec_true fact70) (dec_false fact73) (dec_true fact76) (dec_true fact74) (dec_false fact77) (dec_true fact62) (dec_false fact65) (dec_false fact79) (dec_true fact63) (dec_false fact78) (dec_true fact75) (dec_true fact80) (dec_false fact81) (dec_false fact66) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, fact64, realises24⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared03.fact60, Shared03.fact53, Shared03.fact52, Shared03.fact43, Shared03.fact66, Shared03.fact47, Shared03.fact54, Shared03.fact45, fact83, Shared03.fact70, Shared03.fact55, Shared03.fact59, Shared03.fact56, Shared03.fact58, Shared03.fact51, Shared03.fact44, Shared03.fact65, Shared03.fact64, Shared03.fact46, Shared03.fact49, Shared03.fact57, Shared03.fact41, Shared03.fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared03.fact60) (dec_false Shared03.fact53) (dec_false Shared03.fact52) (dec_false Shared03.fact43) (dec_false Shared03.fact66) (dec_true Shared03.fact47) (dec_true Shared03.fact54) (dec_true Shared03.fact45) (dec_true fact83) (dec_false Shared03.fact70) (dec_true Shared03.fact55) (dec_true Shared03.fact59) (dec_false Shared03.fact56) (dec_true Shared03.fact58) (dec_true Shared03.fact51) (dec_true Shared03.fact44) (dec_true Shared03.fact65) (dec_true Shared03.fact64) (dec_false Shared03.fact46) (dec_false Shared03.fact49) (dec_true Shared03.fact57) (dec_true Shared03.fact41) (dec_false Shared03.fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact63, realises26⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact84, fact85, fact86, fact87, fact88, fact89, fact91, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact102, fact104, fact93, fact103, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact91) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_true fact102) (dec_false fact104) (dec_false fact93) (dec_false fact103) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact92, realises60⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
