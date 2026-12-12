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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)
private noncomputable abbrev sp1 := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
private noncomputable abbrev sp2 := (Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev sp6 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp7 := (TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)
private noncomputable abbrev sp8 := (Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp9 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp10 := (ℕ) × (TopologyByExample.PostOfficeMetric)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic6 _ _ fact0 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ fact2 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ fact4 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ fact6 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic86 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic6 _ _ fact8 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h23 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nonempty ℕ := by
  have h26 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h26
  have h25 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h26
    exact (inferInstance))
  exact h25
private theorem fact12 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h24 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  have _h27 : Nonempty ℕ := condition11
  propLogic115 _ _ _ _ _ Shared03.fact230 Shared03.fact54 Shared03.fact227 Shared03.fact28 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic1 _ _ fact12 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h32 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h33 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  let : Nonempty TopologyByExample.OpenRigidDendrite := h33
  have h31 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h31
private theorem fact16 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h34 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic158 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact17 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared03.fact251 Shared03.fact48 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact18 : T0Space (sp3) :=
  propLogic1 _ _ fact17 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact19 : ¬(T1Space (sp3)) :=
  have _h42 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact20 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact21 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact22 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact23 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h51 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  have _h52 : Nonempty ℕ := condition11
  propLogic93 _ _ _ _ Shared03.fact230 Shared03.fact54 Shared03.fact245 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic6 _ _ fact23 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact25 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h56 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic159 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact26 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic54 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact28 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h63 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(T2Space (sp3)) :=
  have _h67 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact30 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic5 _ _ _ fact18 fact29 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp3)))
private theorem fact31 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic91 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact32 : ¬(CompactSpace (sp3)) :=
  propLogic6 _ _ fact31 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact33 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic54 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact34 : PreconnectedSpace (sp3) :=
  propLogic7 _ _ fact33 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact35 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic9 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact36 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h82 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact37 : ¬(DiscreteTopology (sp3)) :=
  propLogic9 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp3)))
private theorem fact38 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic91 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact39 : ¬(Finite (sp3)) :=
  propLogic6 _ _ fact38 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact40 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic6 _ _ fact0 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact41 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic6 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact42 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic6 _ _ fact4 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact43 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic6 _ _ fact6 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact44 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic6 _ _ fact8 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact45 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  propLogic1 _ _ fact12 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h102 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : T0Space (sp4) :=
  propLogic1 _ _ fact17 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact48 : ¬(T1Space (sp4)) :=
  have _h108 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact49 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ _ fact47 fact48 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact50 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact51 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact52 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  propLogic6 _ _ fact23 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  have _h118 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact54 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact56 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic95 _ _ _ Shared03.fact235 Shared03.fact47 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h127 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic193 _ _ fact56 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact58 : ¬(CompletelyRegularSpace (sp4)) :=
  have _h131 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact58 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact60 : ¬(T2Space (sp4)) :=
  have _h135 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact61 : CompactSpace (sp4) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact62 : PreconnectedSpace (sp4) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact63 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h142 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact64 : ¬(DiscreteTopology (sp4)) :=
  have _h145 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition15
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact65 : ¬(Finite (sp4)) :=
  propLogic6 _ _ fact38 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty Unit := by
  have h150 : Nonempty Unit := inferInstance
  exact h150
private theorem fact67 : TopologyByExample.RigidSpace (sp9) :=
  have _h151 : Nonempty Unit := condition66
  have _h152 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared03.fact230 Shared03.fact192 Shared03.fact219 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact68 : TopologyByExample.FiniteHomeomorphismGroup (sp9) :=
  have _h155 : Nonempty Unit := condition66
  have _h156 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic195 _ _ _ _ _ Shared03.fact199 Shared03.fact204 Shared03.fact240 Shared03.fact246 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact69 : TopologyByExample.CountableHomeomorphismGroup (sp9) :=
  have _h159 : Nonempty Unit := condition66
  have _h160 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact201 Shared03.fact241 Shared03.fact246 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact70 : TopologyByExample.AbelianHomeomorphismGroup (sp9) :=
  have _h163 : Nonempty Unit := condition66
  have _h164 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact193 Shared03.fact220 Shared03.fact246 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact71 : TopologyByExample.TorsionHomeomorphismGroup (sp9) :=
  have _h167 : Nonempty Unit := condition66
  have _h168 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic196 _ _ _ _ _ Shared03.fact199 Shared03.fact217 Shared03.fact252 Shared03.fact246 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h171 : Nonempty Unit := condition66
  have _h172 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact197 Shared03.fact227 Shared03.fact246 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h175 : Nonempty Unit := condition66
  have _h176 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared03.fact230 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact75 : ¬(PreconnectedSpace (sp9)) :=
  have _h182 : Nonempty Unit := condition66
  have _h183 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact76 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic113 _ _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact75 fact76 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact78 : ¬(DiscreteTopology (sp9)) :=
  propLogic113 _ _ _ Shared03.fact244 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact79 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact75 fact78 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp9)) :=
  have _h193 : Nonempty Unit := condition66
  have _h194 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic129 _ _ _ _ Shared03.fact199 Shared03.fact246 Shared03.fact245 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic113 _ _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact82 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h199 : Nonempty Unit := condition66
  have _h200 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 Shared03.fact246 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic113 _ _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact84 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  have _h205 : Nonempty Unit := condition66
  have _h206 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact212 Shared03.fact235 Shared03.fact218 Shared03.fact230 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact85 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic9 _ _ fact74 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact86 : T1Space (sp9) :=
  propLogic105 _ _ _ Shared03.fact216 Shared03.fact231 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact87 : T2Space (sp9) :=
  propLogic105 _ _ _ Shared03.fact215 Shared03.fact226 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact88 : ¬(CompactSpace (sp9)) :=
  propLogic113 _ _ _ Shared03.fact223 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact89 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic105 _ _ _ Shared03.fact208 Shared03.fact248 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact90 : ¬(Finite (sp9)) :=
  propLogic113 _ _ _ Shared03.fact232 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact91 : T0Space (sp9) :=
  propLogic105 _ _ _ Shared03.fact214 Shared03.fact251 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty TopologyByExample.PostOfficeMetric := by
  have h224 : Nonempty TopologyByExample.PostOfficeMetric := inferInstance
  exact h224
private theorem fact93 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have _h223 : Nonempty ℕ := condition11
  have _h225 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact44 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact94 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  have _h228 : Nonempty ℕ := condition11
  have _h229 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact36 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact95 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  have _h232 : Nonempty ℕ := condition11
  have _h233 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact34 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact96 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  have _h236 : Nonempty ℕ := condition11
  have _h237 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact97 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  have _h240 : Nonempty ℕ := condition11
  have _h241 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact51 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact98 : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem fact99 : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact100 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem fact101 : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact102 : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact103 : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact104 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact105 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem fact106 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogic77 _ _ _ _ _ fact101 fact102 fact104 fact105 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact107 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp10)) :=
  have _h256 : Nonempty ℕ := condition11
  propLogic123 _ _ _ _ Shared03.fact49 fact99 fact106 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact108 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic80 _ _ _ Shared03.fact45 fact101 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact109 : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact110 : ¬(DiscreteTopology (sp10)) :=
  have _h264 : Nonempty ℕ := condition11
  propLogic55 _ _ fact109 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact111 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  propLogic22 _ _ _ fact108 fact110 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp10)))
private theorem fact112 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic9 _ _ fact111 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact113 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp10)))
private theorem fact114 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  have _h272 : Nonempty ℕ := condition11
  have _h273 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic124 _ _ _ _ _ Shared03.fact37 Shared03.fact55 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact115 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact116 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic80 _ _ _ Shared03.fact38 fact115 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact117 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic15 _ _ _ fact108 fact110 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp10)))
private theorem fact118 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  have _h282 : Nonempty ℕ := condition11
  have _h283 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic102 _ _ _ Shared03.fact39 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact119 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp10)))
private theorem fact120 : ParacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact121 : TopologyByExample.MetacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact122 : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
private theorem fact123 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic61 _ _ fact122 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact124 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact125 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogic40 _ _ _ fact121 fact124 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact126 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogic66 _ _ fact125 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact127 : TopologyByExample.CountableDenseHomogeneousSpace (sp10) :=
  propLogic197 _ _ _ _ _ Shared03.fact22 fact126 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic9 _ _ fact112 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact129 : T1Space TopologyByExample.PostOfficeMetric :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact130 : T1Space (sp10) :=
  propLogic80 _ _ _ Shared03.fact50 fact129 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact131 : T2Space (sp10) :=
  propLogic80 _ _ _ Shared03.fact49 fact99 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact132 : ¬(CompactSpace (sp10)) :=
  have _h310 : Nonempty ℕ := condition11
  have _h311 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic104 _ _ _ Shared03.fact27 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact133 : ¬(PreconnectedSpace (sp10)) :=
  have _h314 : Nonempty ℕ := condition11
  have _h315 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic104 _ _ _ Shared03.fact31 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact134 : TopologicalSpace.MetrizableSpace (sp10) :=
  propLogic80 _ _ _ Shared03.fact41 fact98 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact135 : ¬(Finite (sp10)) :=
  have _h320 : Nonempty ℕ := condition11
  have _h321 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic104 _ _ _ Shared03.fact23 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact136 : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact137 : T0Space (sp10) :=
  propLogic80 _ _ _ Shared03.fact48 fact136 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact139 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact140 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact141 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact142 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact143 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic86 _ _ _ fact106 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact144 : TotallyDisconnectedSpace TopologyByExample.PostOfficeMetric :=
  propLogic39 _ _ _ fact101 fact129 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nontrivial (CofiniteTopology ℕ) := by
  have h343 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h343
  have h342 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h343
    exact (inferInstance))
  exact h342
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h344 : Nontrivial (CofiniteTopology ℕ) := condition145
  have _h345 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact144 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (CofiniteTopology ℕ) := by
  have h352 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h352
  have h351 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h352
    exact (inferInstance))
  exact h351
private theorem fact149 : ¬(PreconnectedSpace (sp5)) :=
  have _h353 : Nonempty (CofiniteTopology ℕ) := condition148
  have _h354 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact150 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact151 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact149 fact150 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact152 : ¬(DiscreteTopology (sp5)) :=
  propLogic89 _ _ _ Shared01.fact4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact153 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact149 fact152 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact154 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic19 _ _ _ Shared01.fact19 fact115 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact155 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic61 _ _ fact100 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact156 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic91 _ _ _ fact155 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact157 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact158 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h372 : Nontrivial (CofiniteTopology ℕ) := condition145
  have _h373 : Nonempty TopologyByExample.PostOfficeMetric := condition92
  propLogic94 _ _ _ _ Shared01.fact14 fact144 fact157 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact159 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact161 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic91 _ _ _ fact125 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact162 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic66 _ _ fact161 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact163 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact164 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact163 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact165 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared01.fact1 fact129 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact166 : ¬(T2Space (sp5)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact167 : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact168 : ¬(CompactSpace (sp5)) :=
  propLogic91 _ _ _ fact167 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact169 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact170 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared01.fact17 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact171 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared01.fact2 fact136 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact172 : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogic60 _ _ _ _ fact101 fact129 fact109 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact173 : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact174 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic60 _ _ _ _ fact101 fact129 fact173 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact175 : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum := Cardinal.mk_complex
private theorem fact176 : ¬(Cardinal.mk TopologyByExample.PostOfficeMetric < Cardinal.continuum) :=
  propLogic61 _ _ fact175 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact177 : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact176 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact178 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic22 _ _ _ fact115 fact177 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact179 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic56 _ _ _ _ fact101 fact129 fact173 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact180 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic62 _ _ _ _ fact102 fact101 fact173 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact181 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic22 _ _ _ fact101 fact109 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact181 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact183 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact184 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact185 : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogic24 _ _ _ fact157 fact185 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact187 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem fact188 : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact189 : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogic30 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact190 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty Bool := by
  have h437 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h437
  have h436 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h437
    exact (inferInstance))
  exact h436
private theorem fact192 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h438 : Nonempty Bool := condition191
  have _h439 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic198 _ _ _ _ _ Shared03.fact93 Shared03.fact99 Shared03.fact240 Shared03.fact246 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact193 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h442 : Nonempty Bool := condition191
  have _h443 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact100 Shared03.fact241 Shared03.fact246 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact194 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h446 : Nonempty Bool := condition191
  have _h447 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact87 Shared03.fact220 Shared03.fact246 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact195 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h450 : Nonempty Bool := condition191
  have _h451 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic127 _ _ _ _ _ Shared03.fact93 Shared03.fact117 Shared03.fact252 Shared03.fact246 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact196 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h454 : Nonempty Bool := condition191
  have _h455 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact94 Shared03.fact227 Shared03.fact246 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact197 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h458 : Nonempty Bool := condition191
  have _h459 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact118 Shared03.fact230 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact198 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact197 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact199 : ¬(PreconnectedSpace (sp8)) :=
  have _h465 : Nonempty Bool := condition191
  have _h466 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact200 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic91 _ _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact201 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact199 fact200 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact202 : ¬(DiscreteTopology (sp8)) :=
  propLogic91 _ _ _ Shared03.fact244 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact203 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact199 fact202 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact204 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h476 : Nonempty Bool := condition191
  have _h477 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic129 _ _ _ _ Shared03.fact93 Shared03.fact246 Shared03.fact245 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact205 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic91 _ _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact206 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h482 : Nonempty Bool := condition191
  have _h483 : Nonempty TopologyByExample.OpenRigidDendrite := condition14
  propLogic109 _ _ _ _ Shared03.fact93 Shared03.fact247 Shared03.fact246 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h488 : Nonempty Bool := condition191
  have _h489 : Nontrivial TopologyByExample.OpenRigidDendrite := condition10
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact112 Shared03.fact235 Shared03.fact118 Shared03.fact230 Shared03.fact239 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact209 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact198 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact210 : T1Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact116 Shared03.fact231 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact211 : T2Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact115 Shared03.fact226 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact212 : ¬(CompactSpace (sp8)) :=
  propLogic91 _ _ _ Shared03.fact223 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact213 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic95 _ _ _ Shared03.fact106 Shared03.fact248 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact214 : ¬(Finite (sp8)) :=
  propLogic91 _ _ _ Shared03.fact232 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact215 : T0Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact114 Shared03.fact251 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact216 : LocallyCompactSpace Unit :=
  propLogic23 _ _ _ Shared03.fact202 Shared03.fact196 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
private theorem fact217 : AlexandrovDiscrete Prop :=
  propLogic7 _ _ Shared00.fact291 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact218 : LocallyCompactSpace Prop :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
private theorem fact219 : LocallyCompactSpace (Unit ⊕ Prop) :=
  propLogic200 _ _ _ fact216 fact218 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (Prop)))
private theorem fact220 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nontrivial Prop := by
  have h516 : Nontrivial Prop := inferInstance
  exact h516
private theorem fact222 : TopologyByExample.RigidSpace (Unit ⊕ Prop) :=
  have _h515 : Nonempty Unit := condition66
  have _h517 : Nontrivial Prop := condition221
  propLogic201 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared00.fact299 Shared03.fact192 Shared00.fact305 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Prop)))
private theorem fact223 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
private theorem fact224 : TopologyByExample.RigidSpace (sp2) :=
  propLogic202 _ _ _ _ _ _ _ _ _ _ fact219 fact220 fact222 fact223 («conditional_rule.sum-lc-nlc-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact225 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (sp2)))
private theorem fact226 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic7 _ _ fact225 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact227 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact228 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact229 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have h533 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
  exact h533
private theorem fact231 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  have _h534 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition230
  propLogic203 _ _ fact220 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact232 : ¬(LocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition233 : Nonempty (Unit ⊕ Prop) := by
  have h538 : Nonempty Unit := condition66
  let : Nonempty Unit := h538
  have h537 : Nonempty (Unit ⊕ Prop) := inferInstance
  exact h537
private theorem fact234 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h539 : Nonempty (Unit ⊕ Prop) := condition233
  have _h540 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition230
  propLogic204 _ _ _ _ _ fact219 fact232 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact235 : T0Space (Unit ⊕ Prop) :=
  propLogic200 _ _ _ Shared03.fact214 Shared00.fact293 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Prop)))
private theorem fact236 : T0Space TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact237 : T0Space (sp2) :=
  propLogic105 _ _ _ fact235 fact236 («conditional_rule.sum-t0» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact238 : ¬(T1Space (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact294 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Prop)))
private theorem fact239 : ¬(T1Space (sp2)) :=
  propLogic104 _ _ _ fact238 («conditional_rule.sum-t1» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact240 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic5 _ _ _ fact237 fact239 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact241 : ¬(PreconnectedSpace (sp2)) :=
  have _h556 : Nonempty (Unit ⊕ Prop) := condition233
  have _h557 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition230
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact242 : ¬(TotallySeparatedSpace (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact309 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Prop)))
private theorem fact243 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic104 _ _ _ fact242 («conditional_rule.sum-totally-separated» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact244 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact241 fact243 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact245 : ¬(DiscreteTopology (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact302 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Prop)))
private theorem fact246 : ¬(DiscreteTopology (sp2)) :=
  propLogic104 _ _ _ fact245 («conditional_rule.sum-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact247 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact241 fact246 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact248 : ¬(CompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact249 : ¬(Finite TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact250 : ¬(Finite (sp2)) :=
  propLogic113 _ _ _ fact249 («conditional_rule.sum-finite» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact251 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic22 _ _ _ fact224 fact250 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp2)))
private theorem fact252 : ¬(TopologyByExample.OpenOrbitsSpace (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact304 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Prop)))
private theorem fact253 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic104 _ _ _ fact252 («conditional_rule.sum-open-orbits» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact254 : ¬(Subsingleton (sp2)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact255 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic38 _ _ _ fact224 fact254 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (sp2)) (h2 := h2))
private theorem fact256 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact308 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Prop)))
private theorem fact257 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic104 _ _ _ fact256 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact258 : SecondCountableTopology (Unit ⊕ Prop) :=
  propLogic200 _ _ _ Shared03.fact211 Shared00.fact307 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (Prop)))
private theorem fact259 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
private theorem fact260 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact261 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
private theorem fact262 : SecondCountableTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic14 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact263 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared03.fact199 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact264 : TopologyByExample.ScatteredSpace (Unit ⊕ Prop) :=
  propLogic200 _ _ _ fact263 Shared00.fact306 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (Prop)))
private theorem fact265 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic179 _ _ _ _ _ _ _ fact258 fact262 fact264 fact245 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact266 : ¬(CompletelyRegularSpace (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact297 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Prop)))
private theorem fact267 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic104 _ _ _ fact266 («conditional_rule.sum-completely-regular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact267 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact269 : ¬(T2Space (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact300 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Prop)))
private theorem fact270 : ¬(T2Space (sp2)) :=
  propLogic104 _ _ _ fact269 («conditional_rule.sum-t2» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact271 : ¬(CompactSpace (sp2)) :=
  propLogic113 _ _ _ fact248 («conditional_rule.sum-compact» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ Prop)) :=
  propLogic150 _ _ _ Shared00.fact301 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Prop)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic104 _ _ _ fact272 («conditional_rule.sum-metrizable» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic86 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact275 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact276 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared00.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared00.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact278 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact279 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic86 _ _ _ Shared00.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition280 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h631 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition281 : Nonempty (ℕ → ℕ) := by
  have h633 : Nonempty (ℕ → ℕ) := inferInstance
  exact h633
private theorem fact282 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h632 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition280
  have _h634 : Nonempty (ℕ → ℕ) := condition281
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact111 Shared00.fact45 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact283 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact282 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition284 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h640 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h640
private theorem fact285 : ¬(PreconnectedSpace (sp6)) :=
  have _h641 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition284
  have _h642 : Nonempty (ℕ → ℕ) := condition281
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact130 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact287 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact285 fact286 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact288 : ¬(DiscreteTopology (sp6)) :=
  propLogic91 _ _ _ Shared00.fact7 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact289 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact285 fact288 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact290 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic19 _ _ _ Shared01.fact119 Shared00.fact27 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact291 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic95 _ _ _ Shared01.fact123 Shared00.fact34 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact292 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h656 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition280
  have _h657 : Nonempty (ℕ → ℕ) := condition281
  propLogic94 _ _ _ _ Shared01.fact111 Shared00.fact45 Shared01.fact122 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact293 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic89 _ _ _ Shared01.fact124 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact294 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h662 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition280
  have _h663 : Nonempty (ℕ → ℕ) := condition281
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact113 Shared00.fact38 Shared01.fact111 Shared00.fact45 Shared01.fact117 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact295 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact283 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact296 : T1Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact126 Shared00.fact41 («conditional_rule.sum-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact297 : T2Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact128 Shared00.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact298 : ¬(CompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared00.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact299 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic95 _ _ _ Shared01.fact108 Shared00.fact33 («conditional_rule.sum-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact300 : ¬(Finite (sp6)) :=
  propLogic91 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact301 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact127 Shared00.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact302 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h681 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h680 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact302 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h682 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h679 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact303 h682
  exact h679
private theorem fact305 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact306 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact307 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact308 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h684 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h683 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact308 h684
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h686 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h685 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact309 h686
  exact h685
private theorem fact311 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h689 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h688 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic47 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact311 fact309 h689
  exact h688
private theorem fact313 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h691 : (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h690 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact313 h691
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h692 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) → (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h687 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic90 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact312 fact314 h692
  exact h687
private theorem fact316 : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.small
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h694 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h693 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic32 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact316 fact302 h694
  exact h693
private theorem fact318 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact319 : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h697 : (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h696 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic7 (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact319 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h700 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h699 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact313 h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h701 : (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h698 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact321 h701
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h702 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h695 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic44 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact305 fact320 fact322 h702
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h704 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h703 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic29 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact316 fact322 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h706 : (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h705 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact320 fact313 h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h708 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h707 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic47 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact311 fact308 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h710 : (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : Finite TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h709 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact308 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.RigidSpace (sp7)) := by
  have h712 : (((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.RigidSpace Unit)))
  have h711 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic96 (TopologyByExample.RigidSpace (sp7)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace Unit) fact304 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
  have h714 : (((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h713 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic96 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact303 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) := by
  have h716 : (((TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp7)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h715 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) := propLogic96 (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup Unit) fact302 h716
  exact h715
private theorem fact331 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h718 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := by
  have h719 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h720 : Nonempty Unit := condition66
  have h721 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp7)))) := by
    clear * - h719 h720
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h719
    let : Nonempty Unit := h720
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp7))))
  have h717 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := propLogic122 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared03.fact199 fact305 Shared03.fact193 fact331 h721
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : TopologyByExample.TorsionHomeomorphismGroup (sp7) := by
  have h723 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h724 : Nonempty Unit := condition66
  have h725 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp7)))) := by
    clear * - h723 h724
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h723
    let : Nonempty Unit := h724
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp7))))
  have h722 : TopologyByExample.TorsionHomeomorphismGroup (sp7) := propLogic127 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared03.fact199 fact306 Shared03.fact217 fact331 h725
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.CompactOpenHomeoGroup (sp7) := by
  have h727 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h728 : Nonempty Unit := condition66
  have h729 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp7)))) := by
    clear * - h727 h728
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h727
    let : Nonempty Unit := h728
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp7))))
  have h726 : TopologyByExample.CompactOpenHomeoGroup (sp7) := propLogic122 (TopologyByExample.CompactOpenHomeoGroup (sp7)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared03.fact199 fact307 Shared03.fact197 fact331 h729
  exact h726
private theorem fact336 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h732 : (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h731 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact336 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace (sp7)) := by
  have h733 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h734 : Nonempty Unit := condition66
  have h735 : (((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp7)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp7)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp7)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp7)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h733 h734
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h733
    let : Nonempty Unit := h734
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp7)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp7)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp7)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp7)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h730 : ¬(TopologyByExample.HomogeneousSpace (sp7)) := propLogic128 (TopologyByExample.HomogeneousSpace (sp7)) (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace Unit) fact337 Shared03.fact218 h735
  exact h730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := by
  have h737 : (TopologyByExample.BihomogeneousSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp7) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp7))
  have h736 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact338 h737
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(PreconnectedSpace (sp7)) := by
  have h740 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h741 : Nonempty Unit := condition66
  have h742 : (((PreconnectedSpace (sp7)) → False)) := by
    clear * - h740 h741
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h740
    let : Nonempty Unit := h741
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp7)) → False))
  have h739 : ¬(PreconnectedSpace (sp7)) := propLogic88 (PreconnectedSpace (sp7)) h742
  exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TotallySeparatedSpace (sp7)) := by
  have h744 : ((TotallySeparatedSpace (sp7)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp7)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit))
  have h743 : ¬(TotallySeparatedSpace (sp7)) := propLogic89 (TotallySeparatedSpace (sp7)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace Unit) fact314 h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := by
  have h745 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) → (¬(PreconnectedSpace (sp7))) → (TotallySeparatedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp7) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp7))
  have h738 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic90 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) (TotallySeparatedSpace (sp7)) fact340 fact341 h745
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(DiscreteTopology (sp7)) := by
  have h748 : ((DiscreteTopology (sp7)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp7)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit))
  have h747 : ¬(DiscreteTopology (sp7)) := propLogic89 (DiscreteTopology (sp7)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) fact322 h748
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) := by
  have h749 : (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (¬(PreconnectedSpace (sp7))) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp7))
  have h746 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) := propLogic92 (PreconnectedSpace (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact340 fact343 h749
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) := by
  have h751 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h752 : Nonempty Unit := condition66
  have h753 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h751 h752
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h751
    let : Nonempty Unit := h752
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h750 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) := propLogic129 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared03.fact199 fact331 fact308 h753
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.OpenOrbitsSpace (sp7) := by
  have h755 : ((TopologyByExample.OpenOrbitsSpace (sp7)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp7)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h754 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp7)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace Unit) fact311 Shared03.fact209 h755
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) := by
  have h757 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  have h758 : Nonempty Unit := condition66
  have h759 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7)))) := by
    clear * - h757 h758
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h757
    let : Nonempty Unit := h758
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp7))))
  have h756 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) := propLogic109 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared03.fact199 Shared03.fact206 fact331 h759
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := by
  have h761 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h760 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact323 h761
  exact h760
private theorem fact349 : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := by
  have h763 : (((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h762 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic166 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology Unit) fact349 Shared03.fact211 fact316 fact322 h763
  exact h762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h768 : (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h767 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic7 (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact349 h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h770 : (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h769 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact313 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h771 : (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h766 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic205 (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact320 fact351 fact352 h771
  exact h766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(CompletelyRegularSpace (sp7)) := by
  have h772 : ((CompletelyRegularSpace (sp7)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp7)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit))
  have h765 : ¬(CompletelyRegularSpace (sp7)) := propLogic89 (CompletelyRegularSpace (sp7)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompletelyRegularSpace Unit) fact353 h772
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := by
  have h773 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) → (CompletelyRegularSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp7))
  have h764 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (CompletelyRegularSpace (sp7)) fact354 h773
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : T1Space (sp7) := by
  have h775 : ((T1Space (sp7)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp7)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit))
  have h774 : T1Space (sp7) := propLogic95 (T1Space (sp7)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space Unit) fact319 Shared03.fact216 h775
  exact h774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(T2Space (sp7)) := by
  have h777 : ((T2Space (sp7)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp7)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit))
  have h776 : ¬(T2Space (sp7)) := propLogic89 (T2Space (sp7)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space Unit) fact313 h777
  exact h776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(CompactSpace (sp7)) := by
  have h779 : ((CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit))
  have h778 : ¬(CompactSpace (sp7)) := propLogic89 (CompactSpace (sp7)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompactSpace Unit) fact326 h779
  exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := by
  have h781 : ((TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h780 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp7)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace Unit) fact321 h781
  exact h780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(Finite (sp7)) := by
  have h783 : ((Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp7)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit))
  have h782 : ¬(Finite (sp7)) := propLogic89 (Finite (sp7)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (Finite Unit) fact327 h783
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : T0Space (sp7) := by
  have h785 : ((T0Space (sp7)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp7)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit))
  have h784 : T0Space (sp7) := propLogic95 (T0Space (sp7)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space Unit) fact320 Shared03.fact214 h785
  exact h784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h787 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h786 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic96 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact103 h787
  exact h786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h789 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h788 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic96 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact96 h789
  exact h788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h791 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h790 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic86 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact302 h791
  exact h790
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h793 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h792 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic96 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact79 h793
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := by
  have h795 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1))))
  have h794 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := propLogic130 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact89 fact305 Shared01.fact92 fact306 Shared01.fact79 h795
  exact h794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h797 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1))))
  have h796 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic131 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact89 fact305 Shared01.fact86 fact307 Shared01.fact79 h797
  exact h796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
  have h800 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h799 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := propLogic132 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact89 fact305 Shared01.fact79 fact308 h800
  exact h799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h801 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h798 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact368 h801
  exact h798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h803 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h802 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact369 h803
  exact h802
private theorem fact371 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ExtremallyDisconnected (sp1) := by
  have h807 : ((ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h806 : ExtremallyDisconnected (sp1) := propLogic95 (ExtremallyDisconnected (sp1)) (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact94 fact371 h807
  exact h806
private theorem fact373 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h810 : (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h809 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic15 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact373 fact326 h810
  exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(PreirreducibleSpace (sp1)) := by
  have h811 : (((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h808 : ¬(PreirreducibleSpace (sp1)) := propLogic86 (PreirreducibleSpace (sp1)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact374 h811
  exact h808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(PreconnectedSpace (sp1)) := by
  have h812 : (ExtremallyDisconnected (sp1)) → (PreconnectedSpace (sp1)) → (PreirreducibleSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : ExtremallyDisconnected (sp1) := h1
    let : PreconnectedSpace (sp1) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (sp1))
  have h805 : ¬(PreconnectedSpace (sp1)) := propLogic5 (PreconnectedSpace (sp1)) (ExtremallyDisconnected (sp1)) (PreirreducibleSpace (sp1)) fact372 fact375 h812
  exact h805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h815 : (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h814 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic206 (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact95 Shared01.fact91 Shared01.fact83 h815
  exact h814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TotallySeparatedSpace (sp1)) := by
  have h816 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h813 : ¬(TotallySeparatedSpace (sp1)) := propLogic89 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact377 h816
  exact h813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h817 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h804 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic90 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact376 fact378 h817
  exact h804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : Countable (sp1) := by
  have h820 : ((Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable» (X := X) (Y := Y) : (Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h819 : Countable (sp1) := propLogic95 (Countable (sp1)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact80 fact316 h820
  exact h819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h821 : (Countable (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp1))
  have h818 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic32 (Countable (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact380 fact364 h821
  exact h818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h823 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h822 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact102 fact311 h823
  exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h825 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h824 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic100 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact99 fact318 h825
  exact h824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h827 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h826 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact105 h827
  exact h826
private theorem fact385 : SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.second M.S))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h830 : (((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h828 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic166 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact385 fact349 Shared01.fact80 Shared01.fact93 h830
  exact h828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h835 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h834 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic5 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact88 Shared01.fact98 h835
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h836 : (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h833 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic30 (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact104 fact387 h836
  exact h833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(CompletelyRegularSpace (sp1)) := by
  have h837 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h832 : ¬(CompletelyRegularSpace (sp1)) := propLogic89 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact388 h837
  exact h832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h838 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h831 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact389 h838
  exact h831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : T1Space (sp1) := by
  have h840 : ((T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h839 : T1Space (sp1) := propLogic95 (T1Space (sp1)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact81 fact319 h840
  exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(T2Space (sp1)) := by
  have h842 : ((T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h841 : ¬(T2Space (sp1)) := propLogic89 (T2Space (sp1)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact106 h842
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(CompactSpace (sp1)) := by
  have h844 : ((CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h843 : ¬(CompactSpace (sp1)) := propLogic91 (CompactSpace (sp1)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact326 h844
  exact h843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h846 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h845 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact101 h846
  exact h845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(DiscreteTopology (sp1)) := by
  have h848 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h847 : ¬(DiscreteTopology (sp1)) := propLogic89 (DiscreteTopology (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact93 h848
  exact h847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(Finite (sp1)) := by
  have h850 : ((Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h849 : ¬(Finite (sp1)) := propLogic89 (Finite (sp1)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact83 h850
  exact h849
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : T0Space (sp1) := by
  have h852 : ((T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h851 : T0Space (sp1) := propLogic95 (T0Space (sp1)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact104 fact320 h852
  exact h851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h854 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)))
  have h853 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic96 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace Unit) fact362 h854
  exact h853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h856 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h855 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact363 h856
  exact h855
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h858 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h857 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact364 h858
  exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h860 : (((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h859 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup Unit) fact365 h860
  exact h859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := by
  have h863 : (((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h862 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := propLogic133 (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact97 fact331 h863
  exact h862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition403 : Nonempty (sp1) := by
  have h865 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition332
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h865
  have h864 : Nonempty (sp1) := inferInstance
  exact h864
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h866 : Nonempty (sp1) := condition403
  have h867 : Nonempty Unit := condition66
  have h868 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0)))) := by
    clear * - h866 h867
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h866
    let : Nonempty Unit := h867
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0))))
  have h861 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic127 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared03.fact199 fact366 Shared03.fact217 fact402 h868
  exact h861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h870 : Nonempty (sp1) := condition403
  have h871 : Nonempty Unit := condition66
  have h872 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0)))) := by
    clear * - h870 h871
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h870
    let : Nonempty Unit := h871
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0))))
  have h869 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic122 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) Shared03.fact199 fact367 Shared03.fact197 fact402 h872
  exact h869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h877 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h876 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact87 h877
  exact h876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h878 : (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h875 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic31 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact406 Shared01.fact93 h878
  exact h875
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TotallyDisconnectedSpace (sp1)) := by
  have h879 : ((TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h874 : ¬(TotallyDisconnectedSpace (sp1)) := propLogic89 (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact407 h879
  exact h874
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h880 : Nonempty (sp1) := condition403
  have h881 : Nonempty Unit := condition66
  have h882 : (((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1)))) := by
    clear * - h880 h881
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h880
    let : Nonempty Unit := h881
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1))))
  have h873 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic128 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace (sp1)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace Unit) fact408 Shared03.fact218 h882
  exact h873
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h884 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h883 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact409 h884
  exact h883
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(PreconnectedSpace (sp0)) := by
  have h887 : Nonempty (sp1) := condition403
  have h888 : Nonempty Unit := condition66
  have h889 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h887 h888
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h887
    let : Nonempty Unit := h888
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h886 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h889
  exact h886
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TotallySeparatedSpace (sp0)) := by
  have h891 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit))
  have h890 : ¬(TotallySeparatedSpace (sp0)) := propLogic89 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace Unit) fact378 h891
  exact h890
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h892 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h885 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact411 fact412 h892
  exact h885
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(DiscreteTopology (sp0)) := by
  have h895 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit))
  have h894 : ¬(DiscreteTopology (sp0)) := propLogic89 (DiscreteTopology (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) fact395 h895
  exact h894
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h896 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h893 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic92 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact411 fact414 h896
  exact h893
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
  have h898 : Nonempty (sp1) := condition403
  have h899 : Nonempty Unit := condition66
  have h900 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1)))) := by
    clear * - h898 h899
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h898
    let : Nonempty Unit := h899
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1))))
  have h897 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := propLogic129 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HasIsolatedPoint (sp1)) Shared03.fact199 fact402 fact368 h900
  exact h897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h902 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h901 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace Unit) fact382 Shared03.fact209 h902
  exact h901
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h904 : Nonempty (sp1) := condition403
  have h905 : Nonempty Unit := condition66
  have h906 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * - h904 h905
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h904
    let : Nonempty Unit := h905
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h903 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic109 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared03.fact199 Shared03.fact206 fact402 h906
  exact h903
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h908 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h907 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact384 h908
  exact h907
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : SecondCountableTopology (sp1) := by
  have h911 : ((SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-second-countable» (X := X) (Y := Y) : (SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h910 : SecondCountableTopology (sp1) := propLogic95 (SecondCountableTopology (sp1)) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact385 fact349 h911
  exact h910
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h912 : (((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h909 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic166 (Countable (sp1)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) (SecondCountableTopology (sp1)) (SecondCountableTopology Unit) fact420 Shared03.fact211 fact380 fact395 h912
  exact h909
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(CompletelyRegularSpace (sp0)) := by
  have h915 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit))
  have h914 : ¬(CompletelyRegularSpace (sp0)) := propLogic89 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace Unit) fact389 h915
  exact h914
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h916 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h913 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact422 h916
  exact h913
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : T1Space (sp0) := by
  have h918 : ((T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit))
  have h917 : T1Space (sp0) := propLogic95 (T1Space (sp0)) (T1Space (sp1)) (T1Space Unit) fact391 Shared03.fact216 h918
  exact h917
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(T2Space (sp0)) := by
  have h920 : ((T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit))
  have h919 : ¬(T2Space (sp0)) := propLogic89 (T2Space (sp0)) (T2Space (sp1)) (T2Space Unit) fact392 h920
  exact h919
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(CompactSpace (sp0)) := by
  have h922 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit))
  have h921 : ¬(CompactSpace (sp0)) := propLogic89 (CompactSpace (sp0)) (CompactSpace (sp1)) (CompactSpace Unit) fact393 h922
  exact h921
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h924 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h923 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace Unit) fact394 h924
  exact h923
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(Finite (sp0)) := by
  have h926 : ((Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit))
  have h925 : ¬(Finite (sp0)) := propLogic89 (Finite (sp0)) (Finite (sp1)) (Finite Unit) fact396 h926
  exact h925
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : T0Space (sp0) := by
  have h928 : ((T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit))
  have h927 : T0Space (sp0) := propLogic95 (T0Space (sp0)) (T0Space (sp1)) (T0Space Unit) fact397 Shared03.fact214 h928
  exact h927
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact13, fact16, fact20, fact21, fact22, fact24, fact25, fact26, fact27, fact28, fact30, fact19, fact29, fact32, fact34, fact35, fact37, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_true fact13) (dec_false fact16) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_true fact26) (dec_false fact27) (dec_false fact28) (dec_false fact30) (dec_false fact19) (dec_false fact29) (dec_false fact32) (dec_true fact34) (dec_false fact35) (dec_false fact37) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact18, realises7⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact57, fact59, fact48, fact60, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact48) (dec_false fact60) (dec_true fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact47, realises8⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact77, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact75, fact89, fact78, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_true fact87) (dec_false fact88) (dec_false fact75) (dec_true fact89) (dec_false fact78) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact91, realises50⟩
-- 00000000001000101100100: product(discrete-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (T2Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.PostOfficeMetric)))) := ⟨fact93, fact94, fact95, fact96, fact97, fact107, fact111, fact112, fact113, fact114, fact116, fact117, fact118, fact119, fact127, fact128, fact130, fact131, fact132, fact133, fact134, fact110, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ) × (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  Core.mk_realises 1262592 (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact107) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact127) (dec_false fact128) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact110) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.PostOfficeMetric)), inferInstance, fact137, realises98⟩
-- 00000000001010101000000: sum(cofinite-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) := ⟨fact138, fact139, fact140, fact141, fact142, fact143, fact146, fact147, fact151, fact153, fact154, fact156, fact158, fact160, fact162, fact164, fact165, fact166, fact168, fact149, fact169, fact152, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (87040 : Nat).testBit i.val) :=
  Core.mk_realises 87040 (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact146) (dec_false fact147) (dec_false fact151) (dec_false fact153) (dec_true fact154) (dec_false fact156) (dec_true fact158) (dec_false fact160) (dec_true fact162) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact168) (dec_false fact149) (dec_false fact169) (dec_false fact152) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)), inferInstance, fact171, realises104⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact172, fact174, fact178, fact179, fact180, fact106, fact181, fact182, fact183, fact184, fact115, fact155, fact157, fact159, fact126, fact186, fact129, fact99, fact167, fact189, fact98, fact109, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact172) (dec_false fact174) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact106) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact115) (dec_false fact155) (dec_true fact157) (dec_false fact159) (dec_true fact126) (dec_false fact186) (dec_true fact129) (dec_true fact99) (dec_false fact167) (dec_false fact189) (dec_true fact98) (dec_false fact109) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact136, realises106⟩
-- 01111100000010001100100: sum(finite-discrete, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact190, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact201, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact199, fact213, fact202, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  Core.mk_realises 1249342 (dec_false fact190) (dec_true fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact201) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_false fact199) (dec_true fact213) (dec_false fact202) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact215, realises180⟩
-- 11111100000010000000000: sum(point-plus-sierpinski, rigid-nowhere-locally-compact-polish)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (TopologyByExample.RigidSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T1Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T2Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(CompactSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(PreconnectedSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(DiscreteTopology ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(Finite ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) := ⟨fact224, fact225, fact226, fact227, fact228, fact229, fact234, fact240, fact244, fact247, fact251, fact253, fact255, fact257, fact265, fact268, fact239, fact270, fact271, fact241, fact273, fact246, fact250⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)) = (fun i ↦ (4159 : Nat).testBit i.val) :=
  Core.mk_realises 4159 (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_false fact234) (dec_false fact240) (dec_false fact244) (dec_false fact247) (dec_false fact251) (dec_false fact253) (dec_true fact255) (dec_false fact257) (dec_false fact265) (dec_false fact268) (dec_false fact239) (dec_false fact270) (dec_false fact271) (dec_false fact241) (dec_false fact273) (dec_false fact246) (dec_false fact250)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4159 : Nat).testBit i.val) :=
  ⟨((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)), inferInstance, fact237, realises181⟩
-- 00000000001110001100100: sum(pseudo-arc, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact282, fact283, fact287, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact285, fact299, fact288, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  Core.mk_realises 1252352 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact282) (dec_false fact283) (dec_false fact287) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact285) (dec_true fact299) (dec_false fact288) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, fact301, realises184⟩
-- 00011100000100001000000: periodic-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := ⟨fact304, fact303, fact302, fact305, fact306, fact307, fact309, fact310, fact315, fact317, fact308, fact311, fact318, fact323, fact324, fact325, fact319, fact313, fact326, fact312, fact321, fact322, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.Y) = (fun i ↦ (67640 : Nat).testBit i.val) :=
  Core.mk_realises 67640 (dec_false fact304) (dec_false fact303) (dec_false fact302) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_false fact309) (dec_false fact310) (dec_false fact315) (dec_false fact317) (dec_false fact308) (dec_true fact311) (dec_false fact318) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact319) (dec_false fact313) (dec_false fact326) (dec_false fact312) (dec_false fact321) (dec_false fact322) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.Y), inferInstance, fact320, realises194⟩
-- 00011100000110001000000: sum(periodic-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) := ⟨fact328, fact329, fact330, fact333, fact334, fact335, fact338, fact339, fact342, fact344, fact345, fact346, fact347, fact348, fact350, fact355, fact356, fact357, fact358, fact340, fact359, fact343, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)) = (fun i ↦ (71736 : Nat).testBit i.val) :=
  Core.mk_realises 71736 (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact333) (dec_true fact334) (dec_true fact335) (dec_false fact338) (dec_false fact339) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact350) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact340) (dec_false fact359) (dec_false fact343) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)), inferInstance, fact361, realises195⟩
-- 00001100000100001000000: sum(incidence-nonabelian-torsion, periodic-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) := ⟨fact362, fact363, fact364, fact365, fact366, fact367, fact369, fact370, fact379, fact381, fact368, fact382, fact383, fact384, fact386, fact390, fact391, fact392, fact393, fact376, fact394, fact395, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) = (fun i ↦ (67632 : Nat).testBit i.val) :=
  Core.mk_realises 67632 (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_true fact367) (dec_false fact369) (dec_false fact370) (dec_false fact379) (dec_false fact381) (dec_false fact368) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact386) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact376) (dec_false fact394) (dec_false fact395) (dec_false fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)), inferInstance, fact397, realises196⟩
-- 00001100000110001000000: sum(sum(incidence-nonabelian-torsion, periodic-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) := ⟨fact398, fact399, fact400, fact401, fact404, fact405, fact409, fact410, fact413, fact415, fact416, fact417, fact418, fact419, fact421, fact423, fact424, fact425, fact426, fact411, fact427, fact414, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)) = (fun i ↦ (71728 : Nat).testBit i.val) :=
  Core.mk_realises 71728 (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact404) (dec_true fact405) (dec_false fact409) (dec_false fact410) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_false fact419) (dec_false fact421) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact411) (dec_false fact427) (dec_false fact414) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71728 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)), inferInstance, fact429, realises197⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
