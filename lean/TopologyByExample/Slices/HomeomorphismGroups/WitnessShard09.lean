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
import TopologyByExample.Theorems.LocalCountabilityObstructions
import TopologyByExample.Theorems.LocalProperties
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
import TopologyByExample.Theorems.OrderMore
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
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp4 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev sp5 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp6 := (TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)
private noncomputable abbrev sp7 := (Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp8 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp9 := (ℕ) × (TopologyByExample.PostOfficeMetric)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic35 _ _ Shared03.fact293 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared03.fact290 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared03.fact287 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared03.fact276 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic35 _ _ Shared03.fact296 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic33 _ _ Shared03.fact285 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h15 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h16 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h16
  have h14 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h14
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h17 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact9 : T0Space (sp3) :=
  propLogic33 _ _ Shared03.fact294 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : ¬(T1Space (sp3)) :=
  have _h23 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact14 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic35 _ _ Shared03.fact291 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact18 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic85 _ _ _ Shared03.fact188 Shared02.fact147 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h42 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic190 _ _ fact18 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact20 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h46 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact22 : ¬(T2Space (sp3)) :=
  have _h50 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : CompactSpace (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : PreconnectedSpace (sp3) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h57 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact26 : ¬(DiscreteTopology (sp3)) :=
  have _h60 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : ¬(Finite (sp3)) :=
  propLogic35 _ _ Shared03.fact288 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition28 : Nonempty Unit := by
  have h65 : Nonempty Unit := inferInstance
  exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h67 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h67
private theorem fact30 : TopologyByExample.RigidSpace (sp8) :=
  have _h66 : Nonempty Unit := condition28
  have _h68 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact217 Shared03.fact183 Shared01.fact191 Shared03.fact172 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact31 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h71 : Nonempty Unit := condition28
  have _h72 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic192 _ _ _ _ _ Shared01.fact198 Shared01.fact203 Shared03.fact193 Shared03.fact199 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact32 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h75 : Nonempty Unit := condition28
  have _h76 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic130 _ _ _ _ _ Shared01.fact198 Shared01.fact200 Shared03.fact194 Shared03.fact199 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h79 : Nonempty Unit := condition28
  have _h80 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic130 _ _ _ _ _ Shared01.fact198 Shared01.fact192 Shared03.fact173 Shared03.fact199 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact34 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h83 : Nonempty Unit := condition28
  have _h84 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic193 _ _ _ _ _ Shared01.fact198 Shared01.fact216 Shared03.fact205 Shared03.fact199 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h87 : Nonempty Unit := condition28
  have _h88 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic130 _ _ _ _ _ Shared01.fact198 Shared01.fact196 Shared03.fact180 Shared03.fact199 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h91 : Nonempty Unit := condition28
  have _h92 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact217 Shared03.fact183 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact38 : ¬(PreconnectedSpace (sp8)) :=
  have _h98 : Nonempty Unit := condition28
  have _h99 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact39 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic110 _ _ _ Shared03.fact208 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology (sp8)) :=
  propLogic110 _ _ _ Shared03.fact197 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact43 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h109 : Nonempty Unit := condition28
  have _h110 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic125 _ _ _ _ Shared01.fact198 Shared03.fact199 Shared03.fact198 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic110 _ _ _ Shared03.fact202 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h115 : Nonempty Unit := condition28
  have _h116 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic106 _ _ _ _ Shared01.fact198 Shared01.fact205 Shared03.fact199 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact46 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic110 _ _ _ Shared03.fact203 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h121 : Nonempty Unit := condition28
  have _h122 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact211 Shared03.fact188 Shared01.fact217 Shared03.fact183 Shared03.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact49 : T1Space (sp8) :=
  propLogic102 _ _ _ Shared01.fact215 Shared03.fact184 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact50 : T2Space (sp8) :=
  propLogic102 _ _ _ Shared01.fact214 Shared03.fact179 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact51 : ¬(CompactSpace (sp8)) :=
  propLogic110 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic102 _ _ _ Shared01.fact207 Shared03.fact201 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(Finite (sp8)) :=
  propLogic110 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : T0Space (sp8) :=
  propLogic102 _ _ _ Shared01.fact213 Shared03.fact204 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty ℕ := by
  have h140 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h140
  have h139 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h140
    exact (inferInstance))
  exact h139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty TopologyByExample.PostOfficeMetric := by
  have h142 : Nonempty TopologyByExample.PostOfficeMetric := inferInstance
  exact h142
private theorem fact57 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h141 : Nonempty ℕ := condition55
  have _h143 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared03.fact292 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact58 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  have _h146 : Nonempty ℕ := condition55
  have _h147 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared03.fact289 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact59 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  have _h150 : Nonempty ℕ := condition55
  have _h151 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared03.fact286 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  have _h154 : Nonempty ℕ := condition55
  have _h155 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared03.fact275 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  have _h158 : Nonempty ℕ := condition55
  have _h159 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared03.fact295 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact62 : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem fact63 : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact64 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem fact65 : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact66 : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact67 : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact68 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact69 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem fact70 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogic45 _ _ _ _ _ fact65 fact66 fact68 fact69 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact71 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  have _h174 : Nonempty ℕ := condition55
  propLogic119 _ _ _ _ Shared02.fact149 fact63 fact70 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact72 : TopologyByExample.ScatteredSpace (sp9) :=
  propLogic47 _ _ _ Shared03.fact278 fact65 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact73 : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact74 : ¬(DiscreteTopology (sp9)) :=
  have _h182 : Nonempty ℕ := condition55
  propLogic41 _ _ fact73 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic17 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp9)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp9)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  have _h190 : Nonempty ℕ := condition55
  have _h191 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic120 _ _ _ _ _ Shared02.fact137 Shared02.fact155 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic47 _ _ _ Shared02.fact138 fact79 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic10 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp9)))
private theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  have _h200 : Nonempty ℕ := condition55
  have _h201 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic99 _ _ _ Shared02.fact139 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact84 : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_locallyCountable
private theorem fact85 : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.countable-implies-locally-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact86 : ¬(∀ S : Set (Set TopologyByExample.PostOfficeMetric), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact64 fact85 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.PostOfficeMetric)) (h2 := h2))
private theorem fact87 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact88 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogic53 _ _ fact87 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic194 _ _ _ _ _ Shared03.fact273 fact88 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact90 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact91 : T1Space TopologyByExample.PostOfficeMetric :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact92 : T1Space (sp9) :=
  propLogic47 _ _ _ Shared02.fact150 fact91 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact93 : T2Space (sp9) :=
  propLogic47 _ _ _ Shared02.fact149 fact63 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact94 : ¬(CompactSpace (sp9)) :=
  have _h224 : Nonempty ℕ := condition55
  have _h225 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared02.fact127 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact95 : ¬(PreconnectedSpace (sp9)) :=
  have _h228 : Nonempty ℕ := condition55
  have _h229 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared02.fact131 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact96 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic47 _ _ _ Shared02.fact141 fact62 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact97 : ¬(Finite (sp9)) :=
  have _h234 : Nonempty ℕ := condition55
  have _h235 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact274 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact98 : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact99 : T0Space (sp9) :=
  propLogic47 _ _ _ Shared03.fact279 fact98 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact105 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic81 _ _ _ fact70 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact106 : TotallyDisconnectedSpace TopologyByExample.PostOfficeMetric :=
  propLogic44 _ _ _ fact65 fact91 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nontrivial (CofiniteTopology ℕ) := by
  have h257 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h257
  have h256 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h257
    exact (inferInstance))
  exact h256
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h258 : Nontrivial (CofiniteTopology ℕ) := condition107
  have _h259 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 fact106 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty (CofiniteTopology ℕ) := by
  have h266 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h266
  have h265 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h266
    exact (inferInstance))
  exact h265
private theorem fact111 : ¬(PreconnectedSpace (sp4)) :=
  have _h267 : Nonempty (CofiniteTopology ℕ) := condition110
  have _h268 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact112 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact113 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact111 fact112 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact114 : ¬(DiscreteTopology (sp4)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact115 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ fact111 fact114 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact116 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic14 _ _ _ Shared00.fact118 fact79 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact117 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic11 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact118 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ fact117 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact119 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact120 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h286 : Nontrivial (CofiniteTopology ℕ) := condition107
  have _h287 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic92 _ _ _ _ Shared00.fact111 fact106 fact119 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact121 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact122 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic83 _ _ _ fact121 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact123 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic83 _ _ _ fact87 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact124 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic53 _ _ fact123 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact125 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact126 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact127 : T1Space (sp4) :=
  propLogic85 _ _ _ Shared00.fact98 fact91 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact128 : ¬(T2Space (sp4)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact129 : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact130 : ¬(CompactSpace (sp4)) :=
  propLogic83 _ _ _ fact129 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact131 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact132 : ¬(Finite (sp4)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact133 : T0Space (sp4) :=
  propLogic85 _ _ _ Shared00.fact99 fact98 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogic8 _ _ _ _ fact65 fact91 fact73 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact135 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic17 _ _ _ fact79 fact85 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact136 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact137 : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact138 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic5 _ _ _ _ fact65 fact91 fact137 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact139 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic12 _ _ _ _ fact66 fact65 fact137 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact140 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic17 _ _ _ fact65 fact73 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact141 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact142 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact143 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact144 : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogic28 _ _ _ fact119 fact144 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact146 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem fact147 : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact129 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact148 : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogic3 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact149 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic93 _ _ _ Shared03.fact122 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty Bool := by
  have h347 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h347
  have h346 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h347
    exact (inferInstance))
  exact h346
private theorem fact151 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h348 : Nonempty Bool := condition150
  have _h349 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic195 _ _ _ _ _ Shared03.fact1 Shared03.fact118 Shared03.fact193 Shared03.fact199 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact152 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h352 : Nonempty Bool := condition150
  have _h353 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic118 _ _ _ _ _ Shared03.fact1 Shared03.fact117 Shared03.fact194 Shared03.fact199 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact153 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h356 : Nonempty Bool := condition150
  have _h357 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic118 _ _ _ _ _ Shared03.fact1 Shared03.fact114 Shared03.fact173 Shared03.fact199 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact154 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h360 : Nonempty Bool := condition150
  have _h361 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic123 _ _ _ _ _ Shared03.fact1 Shared03.fact124 Shared03.fact205 Shared03.fact199 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact155 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h364 : Nonempty Bool := condition150
  have _h365 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic118 _ _ _ _ _ Shared03.fact1 Shared03.fact115 Shared03.fact180 Shared03.fact199 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact156 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h368 : Nonempty Bool := condition150
  have _h369 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact49 Shared03.fact183 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact156 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact158 : ¬(PreconnectedSpace (sp7)) :=
  have _h375 : Nonempty Bool := condition150
  have _h376 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact159 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact208 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact160 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact158 fact159 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact161 : ¬(DiscreteTopology (sp7)) :=
  propLogic83 _ _ _ Shared03.fact197 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact162 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic91 _ _ _ fact158 fact161 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact163 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  have _h386 : Nonempty Bool := condition150
  have _h387 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic125 _ _ _ _ Shared03.fact1 Shared03.fact199 Shared03.fact198 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact164 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact202 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact165 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h392 : Nonempty Bool := condition150
  have _h393 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic106 _ _ _ _ Shared03.fact1 Shared03.fact200 Shared03.fact199 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact166 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact203 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact167 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h398 : Nonempty Bool := condition150
  have _h399 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic196 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact43 Shared03.fact188 Shared03.fact49 Shared03.fact183 Shared03.fact192 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact168 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact169 : T1Space (sp7) :=
  propLogic85 _ _ _ Shared03.fact46 Shared03.fact184 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact170 : T2Space (sp7) :=
  propLogic85 _ _ _ Shared03.fact12 Shared03.fact179 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact171 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact176 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : TopologicalSpace.MetrizableSpace (sp7) :=
  propLogic85 _ _ _ Shared03.fact11 Shared03.fact201 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact173 : ¬(Finite (sp7)) :=
  propLogic83 _ _ _ Shared03.fact185 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact174 : T0Space (sp7) :=
  propLogic85 _ _ _ Shared03.fact3 Shared03.fact204 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact175 : LocallyCompactSpace Unit :=
  propLogic19 _ _ _ Shared01.fact201 Shared01.fact195 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
private theorem fact176 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ Shared01.fact303 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact177 : LocallyCompactSpace Prop :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
private theorem fact178 : LocallyCompactSpace (Unit ⊕ Prop) :=
  propLogic197 _ _ _ fact175 fact177 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (Prop)))
private theorem fact179 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition180 : Nontrivial Prop := by
  have h426 : Nontrivial Prop := inferInstance
  exact h426
private theorem fact181 : TopologyByExample.RigidSpace (Unit ⊕ Prop) :=
  have _h425 : Nonempty Unit := condition28
  have _h427 : Nontrivial Prop := condition180
  propLogic198 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact217 Shared01.fact301 Shared01.fact191 Shared01.fact308 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Prop)))
private theorem fact182 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
private theorem fact183 : TopologyByExample.RigidSpace (sp2) :=
  propLogic199 _ _ _ _ _ _ _ _ _ _ fact178 fact179 fact181 fact182 («conditional_rule.sum-lc-nlc-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact184 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (sp2)))
private theorem fact185 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact186 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact187 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact188 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition189 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have h443 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
  exact h443
private theorem fact190 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  have _h444 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition189
  propLogic200 _ _ fact179 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact191 : ¬(LocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition192 : Nonempty (Unit ⊕ Prop) := by
  have h448 : Nonempty Unit := condition28
  let : Nonempty Unit := h448
  have h447 : Nonempty (Unit ⊕ Prop) := inferInstance
  exact h447
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h449 : Nonempty (Unit ⊕ Prop) := condition192
  have _h450 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition189
  propLogic201 _ _ _ _ _ fact178 fact191 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact194 : T0Space (Unit ⊕ Prop) :=
  propLogic197 _ _ _ Shared01.fact213 Shared01.fact295 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Prop)))
private theorem fact195 : T0Space TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact196 : T0Space (sp2) :=
  propLogic102 _ _ _ fact194 fact195 («conditional_rule.sum-t0» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact197 : ¬(T1Space (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact296 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Prop)))
private theorem fact198 : ¬(T1Space (sp2)) :=
  propLogic101 _ _ _ fact197 («conditional_rule.sum-t1» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact199 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact200 : ¬(PreconnectedSpace (sp2)) :=
  have _h466 : Nonempty (Unit ⊕ Prop) := condition192
  have _h467 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition189
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact201 : ¬(TotallySeparatedSpace (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact312 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Prop)))
private theorem fact202 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ fact201 («conditional_rule.sum-totally-separated» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact203 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact200 fact202 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact204 : ¬(DiscreteTopology (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact302 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Prop)))
private theorem fact205 : ¬(DiscreteTopology (sp2)) :=
  propLogic101 _ _ _ fact204 («conditional_rule.sum-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact206 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact200 fact205 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact207 : ¬(CompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact208 : ¬(Finite TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact209 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ fact208 («conditional_rule.sum-finite» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact210 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic17 _ _ _ fact183 fact209 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp2)))
private theorem fact211 : TopologyByExample.AlmostDiscreteSpace (Unit ⊕ Prop) := TopologyByExample.point_sierpinski_almost
private theorem fact212 : ¬(TopologyByExample.OpenOrbitsSpace (Unit ⊕ Prop)) :=
  propLogic11 _ _ fact211 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (Unit ⊕ Prop)))
private theorem fact213 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic101 _ _ _ fact212 («conditional_rule.sum-open-orbits» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact214 : ¬(Subsingleton (sp2)) :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact215 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic77 _ _ _ fact183 fact214 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (sp2)) (h2 := h2))
private theorem fact216 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact311 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Prop)))
private theorem fact217 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic101 _ _ _ fact216 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact218 : SecondCountableTopology (Unit ⊕ Prop) :=
  propLogic197 _ _ _ Shared01.fact210 Shared01.fact310 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (Prop)))
private theorem fact219 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
private theorem fact220 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact221 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
private theorem fact222 : SecondCountableTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic9 _ _ _ fact220 fact221 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact223 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact224 : TopologyByExample.ScatteredSpace (Unit ⊕ Prop) :=
  propLogic197 _ _ _ fact223 Shared01.fact309 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (Prop)))
private theorem fact225 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic175 _ _ _ _ _ _ _ fact218 fact222 fact224 fact204 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact226 : ¬(CompletelyRegularSpace (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact299 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Prop)))
private theorem fact227 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic101 _ _ _ fact226 («conditional_rule.sum-completely-regular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact228 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact229 : ¬(T2Space (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact305 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Prop)))
private theorem fact230 : ¬(T2Space (sp2)) :=
  propLogic101 _ _ _ fact229 («conditional_rule.sum-t2» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact231 : ¬(CompactSpace (sp2)) :=
  propLogic110 _ _ _ fact207 («conditional_rule.sum-compact» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact232 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ Prop)) :=
  propLogic147 _ _ _ Shared01.fact306 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Prop)))
private theorem fact233 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic101 _ _ _ fact232 («conditional_rule.sum-metrizable» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic81 _ _ _ Shared01.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared01.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact236 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact237 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared01.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact238 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ Shared01.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact239 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic81 _ _ _ Shared01.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h541 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty (ℕ → ℕ) := by
  have h543 : Nonempty (ℕ → ℕ) := inferInstance
  exact h543
private theorem fact242 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h542 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition240
  have _h544 : Nonempty (ℕ → ℕ) := condition241
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact189 Shared01.fact45 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h550 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h550
private theorem fact245 : ¬(PreconnectedSpace (sp5)) :=
  have _h551 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition244
  have _h552 : Nonempty (ℕ → ℕ) := condition241
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact246 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact208 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact247 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact245 fact246 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact248 : ¬(DiscreteTopology (sp5)) :=
  propLogic83 _ _ _ Shared01.fact7 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact249 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact245 fact248 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact250 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic14 _ _ _ Shared02.fact197 Shared01.fact27 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact251 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic85 _ _ _ Shared02.fact201 Shared01.fact34 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact252 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h566 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition240
  have _h567 : Nonempty (ℕ → ℕ) := condition241
  propLogic92 _ _ _ _ Shared02.fact189 Shared01.fact45 Shared02.fact200 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact202 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact254 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h572 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition240
  have _h573 : Nonempty (ℕ → ℕ) := condition241
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact191 Shared01.fact38 Shared02.fact189 Shared01.fact45 Shared02.fact195 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact255 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact256 : T1Space (sp5) :=
  propLogic85 _ _ _ Shared02.fact204 Shared01.fact41 («conditional_rule.sum-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact257 : T2Space (sp5) :=
  propLogic85 _ _ _ Shared02.fact206 Shared01.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact258 : ¬(CompactSpace (sp5)) :=
  propLogic83 _ _ _ Shared01.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact259 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic85 _ _ _ Shared02.fact186 Shared01.fact33 («conditional_rule.sum-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact260 : ¬(Finite (sp5)) :=
  propLogic83 _ _ _ Shared01.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact261 : T0Space (sp5) :=
  propLogic85 _ _ _ Shared02.fact205 Shared01.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h591 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h590 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact262 h591
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h592 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h589 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact263 h592
  exact h589
private theorem fact265 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact266 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact267 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact268 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h594 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h593 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact268 h594
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h596 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h595 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact269 h596
  exact h595
private theorem fact271 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h599 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h598 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic40 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact271 fact269 h599
  exact h598
private theorem fact273 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h601 : (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h600 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact273 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h602 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) → (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h597 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic90 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact272 fact274 h602
  exact h597
private theorem fact276 : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.small
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h604 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h603 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic22 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact276 fact262 h604
  exact h603
private theorem fact278 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact279 : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h607 : (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h606 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic1 (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact279 h607
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h610 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h609 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact273 h610
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h611 : (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h608 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact281 h611
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h612 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h605 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact265 fact280 fact282 h612
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h614 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h613 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic30 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact276 fact282 h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h616 : (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h615 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact280 fact273 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h618 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h617 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic40 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact271 fact268 h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h620 : (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : Finite TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h619 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact268 h620
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.RigidSpace (sp6)) := by
  have h622 : (((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace Unit)))
  have h621 : ¬(TopologyByExample.RigidSpace (sp6)) := propLogic93 (TopologyByExample.RigidSpace (sp6)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace Unit) fact264 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := by
  have h624 : (((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h623 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := propLogic93 (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact263 h624
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) := by
  have h626 : (((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h625 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) := propLogic93 (TopologyByExample.CountableHomeomorphismGroup (sp6)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup Unit) fact262 h626
  exact h625
private theorem fact291 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition292 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h628 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.AbelianHomeomorphismGroup (sp6) := by
  have h629 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h630 : Nonempty Unit := condition28
  have h631 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6)))) := by
    clear * - h629 h630
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h629
    let : Nonempty Unit := h630
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6))))
  have h627 : TopologyByExample.AbelianHomeomorphismGroup (sp6) := propLogic118 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact198 fact265 Shared01.fact192 fact291 h631
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.TorsionHomeomorphismGroup (sp6) := by
  have h633 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h634 : Nonempty Unit := condition28
  have h635 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp6)))) := by
    clear * - h633 h634
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h633
    let : Nonempty Unit := h634
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp6))))
  have h632 : TopologyByExample.TorsionHomeomorphismGroup (sp6) := propLogic123 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared01.fact198 fact266 Shared01.fact216 fact291 h635
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.CompactOpenHomeoGroup (sp6) := by
  have h637 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h638 : Nonempty Unit := condition28
  have h639 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp6)))) := by
    clear * - h637 h638
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h637
    let : Nonempty Unit := h638
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp6))))
  have h636 : TopologyByExample.CompactOpenHomeoGroup (sp6) := propLogic118 (TopologyByExample.CompactOpenHomeoGroup (sp6)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact198 fact267 Shared01.fact196 fact291 h639
  exact h636
private theorem fact296 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h642 : (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h641 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact296 h642
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (sp6)) := by
  have h643 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h644 : Nonempty Unit := condition28
  have h645 : (((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h643 h644
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h643
    let : Nonempty Unit := h644
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h640 : ¬(TopologyByExample.HomogeneousSpace (sp6)) := propLogic124 (TopologyByExample.HomogeneousSpace (sp6)) (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace Unit) fact297 Shared01.fact217 h645
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := by
  have h647 : (TopologyByExample.BihomogeneousSpace (sp6)) → (TopologyByExample.HomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp6) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp6))
  have h646 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact298 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(PreconnectedSpace (sp6)) := by
  have h650 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h651 : Nonempty Unit := condition28
  have h652 : (((PreconnectedSpace (sp6)) → False)) := by
    clear * - h650 h651
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h650
    let : Nonempty Unit := h651
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp6)) → False))
  have h649 : ¬(PreconnectedSpace (sp6)) := propLogic88 (PreconnectedSpace (sp6)) h652
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TotallySeparatedSpace (sp6)) := by
  have h654 : ((TotallySeparatedSpace (sp6)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp6)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit))
  have h653 : ¬(TotallySeparatedSpace (sp6)) := propLogic89 (TotallySeparatedSpace (sp6)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace Unit) fact274 h654
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := by
  have h655 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) → (¬(PreconnectedSpace (sp6))) → (TotallySeparatedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp6))
  have h648 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := propLogic90 (PreconnectedSpace (sp6)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) (TotallySeparatedSpace (sp6)) fact300 fact301 h655
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(DiscreteTopology (sp6)) := by
  have h658 : ((DiscreteTopology (sp6)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp6)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit))
  have h657 : ¬(DiscreteTopology (sp6)) := propLogic89 (DiscreteTopology (sp6)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) fact282 h658
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) := by
  have h659 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (¬(PreconnectedSpace (sp6))) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp6))
  have h656 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) := propLogic91 (PreconnectedSpace (sp6)) (DiscreteTopology (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact300 fact303 h659
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := by
  have h661 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h662 : Nonempty Unit := condition28
  have h663 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h661 h662
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h661
    let : Nonempty Unit := h662
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h660 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := propLogic125 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact198 fact291 fact268 h663
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.OpenOrbitsSpace (sp6) := by
  have h665 : ((TopologyByExample.OpenOrbitsSpace (sp6)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp6)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h664 : TopologyByExample.OpenOrbitsSpace (sp6) := propLogic85 (TopologyByExample.OpenOrbitsSpace (sp6)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace Unit) fact271 Shared01.fact208 h665
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := by
  have h667 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  have h668 : Nonempty Unit := condition28
  have h669 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6)))) := by
    clear * - h667 h668
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h667
    let : Nonempty Unit := h668
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6))))
  have h666 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := propLogic106 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact198 Shared01.fact205 fact291 h669
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := by
  have h671 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h670 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact283 h671
  exact h670
private theorem fact309 : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := by
  have h673 : (((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h672 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := propLogic162 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology Unit) fact309 Shared01.fact210 fact276 fact282 h673
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h678 : (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h677 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic1 (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact309 h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h680 : (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h679 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic2 (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact273 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h681 : (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h676 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic202 (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact280 fact311 fact312 h681
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(CompletelyRegularSpace (sp6)) := by
  have h682 : ((CompletelyRegularSpace (sp6)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp6)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit))
  have h675 : ¬(CompletelyRegularSpace (sp6)) := propLogic89 (CompletelyRegularSpace (sp6)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompletelyRegularSpace Unit) fact313 h682
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := by
  have h683 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) → (CompletelyRegularSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp6))
  have h674 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) (CompletelyRegularSpace (sp6)) fact314 h683
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : T1Space (sp6) := by
  have h685 : ((T1Space (sp6)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp6)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit))
  have h684 : T1Space (sp6) := propLogic85 (T1Space (sp6)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space Unit) fact279 Shared01.fact215 h685
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(T2Space (sp6)) := by
  have h687 : ((T2Space (sp6)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp6)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit))
  have h686 : ¬(T2Space (sp6)) := propLogic89 (T2Space (sp6)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space Unit) fact273 h687
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(CompactSpace (sp6)) := by
  have h689 : ((CompactSpace (sp6)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp6)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit))
  have h688 : ¬(CompactSpace (sp6)) := propLogic89 (CompactSpace (sp6)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompactSpace Unit) fact286 h689
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := by
  have h691 : ((TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h690 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp6)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace Unit) fact281 h691
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(Finite (sp6)) := by
  have h693 : ((Finite (sp6)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp6)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit))
  have h692 : ¬(Finite (sp6)) := propLogic89 (Finite (sp6)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (Finite Unit) fact287 h693
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : T0Space (sp6) := by
  have h695 : ((T0Space (sp6)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp6)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit))
  have h694 : T0Space (sp6) := propLogic85 (T0Space (sp6)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space Unit) fact280 Shared01.fact213 h695
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h697 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h696 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic93 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact181 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h699 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h698 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact174 h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h701 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h700 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic81 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact262 h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h703 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h702 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic93 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact157 h703
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := by
  have h705 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1))))
  have h704 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := propLogic126 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact167 fact265 Shared02.fact170 fact266 Shared02.fact157 h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h707 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1))))
  have h706 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic127 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared02.fact167 fact265 Shared02.fact164 fact267 Shared02.fact157 h707
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
  have h710 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h709 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := propLogic128 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact167 fact265 Shared02.fact157 fact268 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h711 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h708 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact328 h711
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h713 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h712 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact329 h713
  exact h712
private theorem fact331 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ExtremallyDisconnected (sp1) := by
  have h717 : ((ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h716 : ExtremallyDisconnected (sp1) := propLogic85 (ExtremallyDisconnected (sp1)) (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact172 fact331 h717
  exact h716
private theorem fact333 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h720 : (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h719 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic10 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact333 fact286 h720
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(PreirreducibleSpace (sp1)) := by
  have h721 : (((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h718 : ¬(PreirreducibleSpace (sp1)) := propLogic81 (PreirreducibleSpace (sp1)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact334 h721
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(PreconnectedSpace (sp1)) := by
  have h722 : (ExtremallyDisconnected (sp1)) → (PreconnectedSpace (sp1)) → (PreirreducibleSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : ExtremallyDisconnected (sp1) := h1
    let : PreconnectedSpace (sp1) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (sp1))
  have h715 : ¬(PreconnectedSpace (sp1)) := propLogic13 (PreconnectedSpace (sp1)) (ExtremallyDisconnected (sp1)) (PreirreducibleSpace (sp1)) fact332 fact335 h722
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h725 : (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h724 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic203 (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared02.fact173 Shared02.fact169 Shared02.fact161 h725
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TotallySeparatedSpace (sp1)) := by
  have h726 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h723 : ¬(TotallySeparatedSpace (sp1)) := propLogic89 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact337 h726
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h727 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h714 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic90 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact336 fact338 h727
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : Countable (sp1) := by
  have h730 : ((Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable» (X := X) (Y := Y) : (Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h729 : Countable (sp1) := propLogic85 (Countable (sp1)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact158 fact276 h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h731 : (Countable (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp1))
  have h728 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic22 (Countable (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact340 fact324 h731
  exact h728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h733 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h732 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic85 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact180 fact271 h733
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h735 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h734 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic97 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact177 fact278 h735
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h737 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h736 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact183 h737
  exact h736
private theorem fact345 : SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.second M.S))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h740 : (((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h738 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic162 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact345 fact309 Shared02.fact158 Shared02.fact171 h740
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h745 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h744 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic13 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared02.fact166 Shared02.fact176 h745
  exact h744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h746 : (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h743 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic3 (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared02.fact182 fact347 h746
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(CompletelyRegularSpace (sp1)) := by
  have h747 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h742 : ¬(CompletelyRegularSpace (sp1)) := propLogic89 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact348 h747
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h748 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h741 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact349 h748
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : T1Space (sp1) := by
  have h750 : ((T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h749 : T1Space (sp1) := propLogic85 (T1Space (sp1)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact159 fact279 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(T2Space (sp1)) := by
  have h752 : ((T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h751 : ¬(T2Space (sp1)) := propLogic89 (T2Space (sp1)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact184 h752
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(CompactSpace (sp1)) := by
  have h754 : ((CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h753 : ¬(CompactSpace (sp1)) := propLogic83 (CompactSpace (sp1)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact286 h754
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h756 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h755 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact179 h756
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(DiscreteTopology (sp1)) := by
  have h758 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h757 : ¬(DiscreteTopology (sp1)) := propLogic89 (DiscreteTopology (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact171 h758
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(Finite (sp1)) := by
  have h760 : ((Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h759 : ¬(Finite (sp1)) := propLogic89 (Finite (sp1)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact161 h760
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : T0Space (sp1) := by
  have h762 : ((T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h761 : T0Space (sp1) := propLogic85 (T0Space (sp1)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact182 fact280 h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h764 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)))
  have h763 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic93 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace Unit) fact322 h764
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h766 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h765 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic93 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact323 h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h768 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h767 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic93 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact324 h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h770 : (((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h769 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic93 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup Unit) fact325 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := by
  have h773 : (((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h772 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := propLogic129 (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared02.fact175 fact291 h773
  exact h772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty (sp1) := by
  have h775 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition292
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h775
  have h774 : Nonempty (sp1) := inferInstance
  exact h774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h776 : Nonempty (sp1) := condition363
  have h777 : Nonempty Unit := condition28
  have h778 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0)))) := by
    clear * - h776 h777
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h776
    let : Nonempty Unit := h777
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0))))
  have h771 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic123 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared01.fact198 fact326 Shared01.fact216 fact362 h778
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h780 : Nonempty (sp1) := condition363
  have h781 : Nonempty Unit := condition28
  have h782 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0)))) := by
    clear * - h780 h781
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h780
    let : Nonempty Unit := h781
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0))))
  have h779 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic118 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) Shared01.fact198 fact327 Shared01.fact196 fact362 h782
  exact h779
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h787 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h786 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared02.fact165 h787
  exact h786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h788 : (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h785 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic46 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact366 Shared02.fact171 h788
  exact h785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TotallyDisconnectedSpace (sp1)) := by
  have h789 : ((TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h784 : ¬(TotallyDisconnectedSpace (sp1)) := propLogic89 (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact367 h789
  exact h784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h790 : Nonempty (sp1) := condition363
  have h791 : Nonempty Unit := condition28
  have h792 : (((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1)))) := by
    clear * - h790 h791
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h790
    let : Nonempty Unit := h791
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1))))
  have h783 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic124 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace (sp1)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace Unit) fact368 Shared01.fact217 h792
  exact h783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h794 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h793 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact369 h794
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(PreconnectedSpace (sp0)) := by
  have h797 : Nonempty (sp1) := condition363
  have h798 : Nonempty Unit := condition28
  have h799 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h797 h798
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h797
    let : Nonempty Unit := h798
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h796 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h799
  exact h796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TotallySeparatedSpace (sp0)) := by
  have h801 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit))
  have h800 : ¬(TotallySeparatedSpace (sp0)) := propLogic89 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace Unit) fact338 h801
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h802 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h795 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact371 fact372 h802
  exact h795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(DiscreteTopology (sp0)) := by
  have h805 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit))
  have h804 : ¬(DiscreteTopology (sp0)) := propLogic89 (DiscreteTopology (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) fact355 h805
  exact h804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h806 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h803 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic91 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact371 fact374 h806
  exact h803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
  have h808 : Nonempty (sp1) := condition363
  have h809 : Nonempty Unit := condition28
  have h810 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1)))) := by
    clear * - h808 h809
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h808
    let : Nonempty Unit := h809
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1))))
  have h807 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := propLogic125 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HasIsolatedPoint (sp1)) Shared01.fact198 fact362 fact328 h810
  exact h807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h812 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h811 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic85 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace Unit) fact342 Shared01.fact208 h812
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h814 : Nonempty (sp1) := condition363
  have h815 : Nonempty Unit := condition28
  have h816 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * - h814 h815
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h814
    let : Nonempty Unit := h815
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h813 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic106 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact198 Shared01.fact205 fact362 h816
  exact h813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h818 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h817 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact344 h818
  exact h817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : SecondCountableTopology (sp1) := by
  have h821 : ((SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-second-countable» (X := X) (Y := Y) : (SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h820 : SecondCountableTopology (sp1) := propLogic85 (SecondCountableTopology (sp1)) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact345 fact309 h821
  exact h820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h822 : (((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h819 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic162 (Countable (sp1)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) (SecondCountableTopology (sp1)) (SecondCountableTopology Unit) fact380 Shared01.fact210 fact340 fact355 h822
  exact h819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(CompletelyRegularSpace (sp0)) := by
  have h825 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit))
  have h824 : ¬(CompletelyRegularSpace (sp0)) := propLogic89 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace Unit) fact349 h825
  exact h824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h826 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h823 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact382 h826
  exact h823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : T1Space (sp0) := by
  have h828 : ((T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit))
  have h827 : T1Space (sp0) := propLogic85 (T1Space (sp0)) (T1Space (sp1)) (T1Space Unit) fact351 Shared01.fact215 h828
  exact h827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(T2Space (sp0)) := by
  have h830 : ((T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit))
  have h829 : ¬(T2Space (sp0)) := propLogic89 (T2Space (sp0)) (T2Space (sp1)) (T2Space Unit) fact352 h830
  exact h829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(CompactSpace (sp0)) := by
  have h832 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit))
  have h831 : ¬(CompactSpace (sp0)) := propLogic89 (CompactSpace (sp0)) (CompactSpace (sp1)) (CompactSpace Unit) fact353 h832
  exact h831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h834 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h833 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace Unit) fact354 h834
  exact h833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(Finite (sp0)) := by
  have h836 : ((Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit))
  have h835 : ¬(Finite (sp0)) := propLogic89 (Finite (sp0)) (Finite (sp1)) (Finite Unit) fact356 h836
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : T0Space (sp0) := by
  have h838 : ((T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit))
  have h837 : T0Space (sp0) := propLogic85 (T0Space (sp0)) (T0Space (sp1)) (T0Space Unit) fact357 Shared01.fact213 h838
  exact h837
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact8, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact21, fact10, fact22, fact23, fact24, fact25, fact26, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact10) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact9, realises8⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact38, fact52, fact41, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact40) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact38) (dec_true fact52) (dec_false fact41) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact54, realises50⟩
-- 00000000001000101100100: product(discrete-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (T2Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.PostOfficeMetric)))) := ⟨fact57, fact58, fact59, fact60, fact61, fact71, fact75, fact76, fact77, fact78, fact80, fact81, fact82, fact83, fact89, fact90, fact92, fact93, fact94, fact95, fact96, fact74, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ) × (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  Core.mk_realises 1262592 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact71) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact89) (dec_false fact90) (dec_true fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact74) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.PostOfficeMetric)), inferInstance, fact99, realises98⟩
-- 00000000001010101000000: sum(cofinite-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact108, fact109, fact113, fact115, fact116, fact118, fact120, fact122, fact124, fact126, fact127, fact128, fact130, fact111, fact131, fact114, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (87040 : Nat).testBit i.val) :=
  Core.mk_realises 87040 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact108) (dec_false fact109) (dec_false fact113) (dec_false fact115) (dec_true fact116) (dec_false fact118) (dec_true fact120) (dec_false fact122) (dec_true fact124) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact130) (dec_false fact111) (dec_false fact131) (dec_false fact114) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)), inferInstance, fact133, realises104⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact134, fact136, fact135, fact138, fact139, fact70, fact140, fact141, fact142, fact143, fact79, fact117, fact119, fact121, fact88, fact145, fact91, fact63, fact129, fact148, fact62, fact73, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact134) (dec_false fact136) (dec_false fact135) (dec_false fact138) (dec_false fact139) (dec_false fact70) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact79) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_true fact88) (dec_false fact145) (dec_true fact91) (dec_true fact63) (dec_false fact129) (dec_false fact148) (dec_true fact62) (dec_false fact73) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact98, realises106⟩
-- 01111100000010001100100: sum(finite-discrete, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact149, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact160, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact158, fact172, fact161, fact173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  Core.mk_realises 1249342 (dec_false fact149) (dec_true fact151) (dec_true fact152) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_false fact158) (dec_true fact172) (dec_false fact161) (dec_false fact173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact174, realises180⟩
-- 11111100000010000000000: sum(point-plus-sierpinski, rigid-nowhere-locally-compact-polish)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (TopologyByExample.RigidSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T1Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T2Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(CompactSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(PreconnectedSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(DiscreteTopology ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(Finite ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) := ⟨fact183, fact184, fact185, fact186, fact187, fact188, fact193, fact199, fact203, fact206, fact210, fact213, fact215, fact217, fact225, fact228, fact198, fact230, fact231, fact200, fact233, fact205, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)) = (fun i ↦ (4159 : Nat).testBit i.val) :=
  Core.mk_realises 4159 (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_false fact193) (dec_false fact199) (dec_false fact203) (dec_false fact206) (dec_false fact210) (dec_false fact213) (dec_true fact215) (dec_false fact217) (dec_false fact225) (dec_false fact228) (dec_false fact198) (dec_false fact230) (dec_false fact231) (dec_false fact200) (dec_false fact233) (dec_false fact205) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4159 : Nat).testBit i.val) :=
  ⟨((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)), inferInstance, fact196, realises181⟩
-- 00000000001110001100100: sum(pseudo-arc, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact242, fact243, fact247, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact245, fact259, fact248, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  Core.mk_realises 1252352 (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact242) (dec_false fact243) (dec_false fact247) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_false fact245) (dec_true fact259) (dec_false fact248) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, fact261, realises184⟩
-- 00011100000100001000000: periodic-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := ⟨fact264, fact263, fact262, fact265, fact266, fact267, fact269, fact270, fact275, fact277, fact268, fact271, fact278, fact283, fact284, fact285, fact279, fact273, fact286, fact272, fact281, fact282, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.Y) = (fun i ↦ (67640 : Nat).testBit i.val) :=
  Core.mk_realises 67640 (dec_false fact264) (dec_false fact263) (dec_false fact262) (dec_true fact265) (dec_true fact266) (dec_true fact267) (dec_false fact269) (dec_false fact270) (dec_false fact275) (dec_false fact277) (dec_false fact268) (dec_true fact271) (dec_false fact278) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact279) (dec_false fact273) (dec_false fact286) (dec_false fact272) (dec_false fact281) (dec_false fact282) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.Y), inferInstance, fact280, realises194⟩
-- 00011100000110001000000: sum(periodic-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) := ⟨fact288, fact289, fact290, fact293, fact294, fact295, fact298, fact299, fact302, fact304, fact305, fact306, fact307, fact308, fact310, fact315, fact316, fact317, fact318, fact300, fact319, fact303, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)) = (fun i ↦ (71736 : Nat).testBit i.val) :=
  Core.mk_realises 71736 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_false fact298) (dec_false fact299) (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact310) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact300) (dec_false fact319) (dec_false fact303) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)), inferInstance, fact321, realises195⟩
-- 00001100000100001000000: sum(incidence-nonabelian-torsion, periodic-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) := ⟨fact322, fact323, fact324, fact325, fact326, fact327, fact329, fact330, fact339, fact341, fact328, fact342, fact343, fact344, fact346, fact350, fact351, fact352, fact353, fact336, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) = (fun i ↦ (67632 : Nat).testBit i.val) :=
  Core.mk_realises 67632 (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_false fact329) (dec_false fact330) (dec_false fact339) (dec_false fact341) (dec_false fact328) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact346) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact336) (dec_false fact354) (dec_false fact355) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)), inferInstance, fact357, realises196⟩
-- 00001100000110001000000: sum(sum(incidence-nonabelian-torsion, periodic-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) := ⟨fact358, fact359, fact360, fact361, fact364, fact365, fact369, fact370, fact373, fact375, fact376, fact377, fact378, fact379, fact381, fact383, fact384, fact385, fact386, fact371, fact387, fact374, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)) = (fun i ↦ (71728 : Nat).testBit i.val) :=
  Core.mk_realises 71728 (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact364) (dec_true fact365) (dec_false fact369) (dec_false fact370) (dec_false fact373) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_false fact379) (dec_false fact381) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact371) (dec_false fact387) (dec_false fact374) (dec_false fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71728 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)), inferInstance, fact389, realises197⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
