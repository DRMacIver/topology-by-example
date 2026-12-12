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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic21 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic21 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic21 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic21 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nontrivial TopologyByExample.RigidDendrite := by
  have h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℕ := by
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  exact h14
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic23 _ _ _ _ _ Shared01.fact77 Shared03.fact69 Shared01.fact74 Shared03.fact47 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact77 Shared03.fact69 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp1)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic66 _ _ _ Shared01.fact98 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic64 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp1)) :=
  propLogic66 _ _ _ Shared01.fact86 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic54 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic26 _ _ _ _ Shared01.fact77 Shared03.fact69 Shared01.fact89 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic66 _ _ _ Shared01.fact94 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic65 _ _ _ _ Shared01.fact77 Shared03.fact69 Shared01.fact92 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic88 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact85 Shared03.fact62 Shared01.fact77 Shared03.fact69 Shared01.fact83 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact22 : T1Space (sp1) :=
  propLogic27 _ _ _ Shared02.fact76 Shared03.fact65 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp1) :=
  propLogic27 _ _ _ Shared02.fact69 Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp1)) :=
  propLogic24 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic27 _ _ _ Shared02.fact81 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp1)) :=
  propLogic24 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp1) :=
  propLogic27 _ _ _ Shared02.fact88 Shared03.fact63 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact31 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
private theorem fact32 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact33 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
private theorem fact35 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ _ fact31 fact33 fact35 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
private theorem fact39 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
private theorem fact40 : TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact41 : TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (CofiniteTopology ℕ)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ)) :=
  propLogic89 _ _ _ _ fact31 fact33 fact35 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (CofiniteTopology ℕ)))
private theorem fact43 : TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact44 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact45 : TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ) :=
  propLogic22 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (CofiniteTopology ℕ)))
private theorem fact46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
private theorem fact47 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h91 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h91
  (by
    let X := ℕ
    let h_infinite := h91
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact33 fact47 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact49 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h94 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h94
  (by
    let X := ℕ
    let h_infinite := h94
    exact (inferInstance))
private theorem fact50 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
private theorem fact51 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
private theorem fact52 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic4 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic28 _ _ _ Shared03.fact41 Shared03.fact42 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty (OnePoint ℕ) := by
  have h105 : Nonempty (OnePoint ℕ) := inferInstance
  exact h105
private theorem fact55 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h104 : Nonempty ℕ := condition6
  have _h106 : Nonempty (OnePoint ℕ) := condition54
  propLogic92 _ _ _ Shared03.fact60 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact56 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact57 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact58 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h111 : Nonempty ℕ := condition6
  have _h112 : Nonempty (OnePoint ℕ) := condition54
  propLogic92 _ _ _ Shared03.fact52 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact59 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h115 : Nonempty ℕ := condition6
  have _h116 : Nonempty (OnePoint ℕ) := condition54
  propLogic92 _ _ _ Shared03.fact43 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact60 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h119 : Nonempty ℕ := condition6
  have _h120 : Nonempty (OnePoint ℕ) := condition54
  propLogic92 _ _ _ Shared03.fact66 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact62 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact63 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact65 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h129 : Nonempty ℕ := condition6
  have _h130 : Nonempty (OnePoint ℕ) := condition54
  propLogic101 _ _ _ _ _ Shared03.fact54 fact53 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact67 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h133 : Nonempty ℕ := condition6
  have _h134 : Nonempty (OnePoint ℕ) := condition54
  propLogic92 _ _ _ Shared03.fact56 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact69 : Countable (OnePoint ℕ) :=
  propLogic16 _ _ Shared03.fact50 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact70 : Countable (ℕ × OnePoint ℕ) :=
  propLogic41 _ _ _ Shared03.fact50 fact69 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact71 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h142 : Nonempty ℕ := condition6
  propLogic11 _ _ Shared00.fact51 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact72 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic102 _ _ _ fact70 fact71 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact73 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact74 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic41 _ _ _ Shared03.fact65 Shared00.fact65 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact75 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic41 _ _ _ Shared03.fact64 Shared00.fact58 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact76 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h152 : Nonempty ℕ := condition6
  have _h153 : Nonempty (OnePoint ℕ) := condition54
  propLogic103 _ _ _ Shared03.fact46 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact77 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h156 : Nonempty ℕ := condition6
  have _h157 : Nonempty (OnePoint ℕ) := condition54
  propLogic103 _ _ _ Shared03.fact49 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact78 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic41 _ _ _ Shared03.fact57 Shared00.fact60 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact79 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact80 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic41 _ _ _ Shared03.fact63 Shared00.fact63 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact81 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ Shared01.fact51 («conditional_rule.open-extension-rigid» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact82 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared01.fact49 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared01.fact46 («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared01.fact40 («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared01.fact48 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic53 _ _ Shared01.fact38 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h179 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h179
  have h178 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h179
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h178
private theorem fact88 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h180 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic104 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact89 : T0Space (sp0) :=
  propLogic47 _ _ Shared01.fact37 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact90 : ¬(T1Space (sp0)) :=
  have _h186 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic62 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact93 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic47 _ _ Shared01.fact50 («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h196 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic105 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact96 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact98 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic53 _ _ Shared01.fact43 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact99 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic32 _ _ fact98 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact100 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h208 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic62 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact102 : ¬(T2Space (sp0)) :=
  have _h212 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic62 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact103 : CompactSpace (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact104 : PreconnectedSpace (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h219 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic62 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact106 : ¬(DiscreteTopology (sp0)) :=
  have _h222 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition87
  propLogic62 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact107 : ¬(Finite (sp0)) :=
  propLogic53 _ _ Shared01.fact47 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact11, fact25, fact14, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact11) (dec_true fact25) (dec_false fact14) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact27, realises9⟩
-- 00000111101101001011000: cofinite-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(TopologyByExample.RigidSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ)) ∧ (TopologyByExample.HomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (CofiniteTopology ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (CofiniteTopology ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (CofiniteTopology ℕ))) ∧ (T1Space (CofiniteTopology ℕ)) ∧ (¬(T2Space (CofiniteTopology ℕ))) ∧ (CompactSpace (CofiniteTopology ℕ)) ∧ (PreconnectedSpace (CofiniteTopology ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ))) ∧ (¬(DiscreteTopology (CofiniteTopology ℕ))) ∧ (¬(Finite (CofiniteTopology ℕ))) := ⟨fact30, fact29, fact28, fact36, fact37, fact38, fact41, fact40, fact39, fact42, fact45, fact43, fact46, fact31, fact34, fact48, fact32, fact47, fact44, fact49, fact50, fact35, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (CofiniteTopology ℕ) = (fun i ↦ (863712 : Nat).testBit i.val) :=
  Core.mk_realises 863712 (dec_false fact30) (dec_false fact29) (dec_false fact28) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_true fact41) (dec_true fact40) (dec_true fact39) (dec_false fact42) (dec_true fact45) (dec_true fact43) (dec_false fact46) (dec_true fact31) (dec_false fact34) (dec_false fact48) (dec_true fact32) (dec_false fact47) (dec_true fact44) (dec_true fact49) (dec_false fact50) (dec_false fact35) (dec_false fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (863712 : Nat).testBit i.val) :=
  ⟨(CofiniteTopology ℕ), inferInstance, fact33, realises24⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared03.fact60, Shared03.fact53, Shared03.fact52, Shared03.fact43, Shared03.fact66, Shared03.fact47, Shared03.fact54, Shared03.fact45, fact52, fact53, Shared03.fact55, Shared03.fact59, Shared03.fact56, Shared03.fact58, Shared03.fact51, Shared03.fact44, Shared03.fact65, Shared03.fact64, Shared03.fact46, Shared03.fact49, Shared03.fact57, Shared03.fact41, Shared03.fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared03.fact60) (dec_false Shared03.fact53) (dec_false Shared03.fact52) (dec_false Shared03.fact43) (dec_false Shared03.fact66) (dec_true Shared03.fact47) (dec_true Shared03.fact54) (dec_true Shared03.fact45) (dec_true fact52) (dec_false fact53) (dec_true Shared03.fact55) (dec_true Shared03.fact59) (dec_false Shared03.fact56) (dec_true Shared03.fact58) (dec_true Shared03.fact51) (dec_true Shared03.fact44) (dec_true Shared03.fact65) (dec_true Shared03.fact64) (dec_false Shared03.fact46) (dec_false Shared03.fact49) (dec_true Shared03.fact57) (dec_true Shared03.fact41) (dec_false Shared03.fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact63, realises26⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨fact55, fact57, fact58, fact59, fact60, fact56, fact62, fact63, fact64, fact65, fact66, fact61, fact67, fact68, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact71, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact56) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact61) (dec_false fact67) (dec_false fact68) (dec_false fact72) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_true fact78) (dec_false fact71) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, fact80, realises58⟩
-- 00000000001010100011000: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact81, fact82, fact83, fact84, fact85, fact86, fact88, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact99, fact101, fact90, fact102, fact103, fact104, fact105, fact106, fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (807936 : Nat).testBit i.val) :=
  Core.mk_realises 807936 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_true fact99) (dec_false fact101) (dec_false fact90) (dec_false fact102) (dec_true fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact89, realises60⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
