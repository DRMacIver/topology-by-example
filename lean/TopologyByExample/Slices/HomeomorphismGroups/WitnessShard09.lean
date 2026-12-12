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
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp4 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)
private noncomputable abbrev sp5 := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp6 := (TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)
private noncomputable abbrev sp7 := (Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp8 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp9 := (ℕ) × (TopologyByExample.PostOfficeMetric)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic41 _ _ Shared00.fact298 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic41 _ _ Shared00.fact290 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic41 _ _ Shared00.fact287 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic41 _ _ Shared00.fact269 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic41 _ _ Shared00.fact302 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic42 _ _ Shared00.fact285 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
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
  propLogic156 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact9 : T0Space (sp3) :=
  propLogic42 _ _ Shared00.fact300 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : ¬(T1Space (sp3)) :=
  have _h23 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic90 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic1 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact14 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic41 _ _ Shared00.fact296 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic157 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact18 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic39 _ _ _ Shared03.fact198 Shared03.fact115 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h42 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic191 _ _ fact18 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact20 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h46 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic90 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact22 : ¬(T2Space (sp3)) :=
  have _h50 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic90 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : CompactSpace (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : PreconnectedSpace (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h57 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic90 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact26 : ¬(DiscreteTopology (sp3)) :=
  have _h60 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic90 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : ¬(Finite (sp3)) :=
  propLogic41 _ _ Shared00.fact288 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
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
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared03.fact193 Shared00.fact154 Shared03.fact182 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact31 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h71 : Nonempty Unit := condition28
  have _h72 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic193 _ _ _ _ _ Shared00.fact161 Shared00.fact166 Shared03.fact203 Shared03.fact209 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact32 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h75 : Nonempty Unit := condition28
  have _h76 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact163 Shared03.fact204 Shared03.fact209 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h79 : Nonempty Unit := condition28
  have _h80 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact155 Shared03.fact183 Shared03.fact209 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact34 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h83 : Nonempty Unit := condition28
  have _h84 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic194 _ _ _ _ _ Shared00.fact161 Shared00.fact179 Shared03.fact215 Shared03.fact209 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h87 : Nonempty Unit := condition28
  have _h88 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact159 Shared03.fact190 Shared03.fact209 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h91 : Nonempty Unit := condition28
  have _h92 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared03.fact193 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact38 : ¬(PreconnectedSpace (sp8)) :=
  have _h98 : Nonempty Unit := condition28
  have _h99 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact39 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic112 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology (sp8)) :=
  propLogic112 _ _ _ Shared03.fact207 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic93 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact43 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h109 : Nonempty Unit := condition28
  have _h110 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic127 _ _ _ _ Shared00.fact161 Shared03.fact209 Shared03.fact208 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact44 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic112 _ _ _ Shared03.fact212 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h115 : Nonempty Unit := condition28
  have _h116 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 Shared03.fact209 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact46 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic112 _ _ _ Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h121 : Nonempty Unit := condition28
  have _h122 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact174 Shared03.fact198 Shared00.fact180 Shared03.fact193 Shared03.fact202 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact49 : T1Space (sp8) :=
  propLogic104 _ _ _ Shared00.fact178 Shared03.fact194 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact50 : T2Space (sp8) :=
  propLogic104 _ _ _ Shared00.fact177 Shared03.fact189 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact51 : ¬(CompactSpace (sp8)) :=
  propLogic112 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact52 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic104 _ _ _ Shared00.fact170 Shared03.fact211 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact53 : ¬(Finite (sp8)) :=
  propLogic112 _ _ _ Shared03.fact195 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact54 : T0Space (sp8) :=
  propLogic104 _ _ _ Shared00.fact176 Shared03.fact214 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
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
  propLogic101 _ _ _ Shared03.fact112 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact58 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  have _h146 : Nonempty ℕ := condition55
  have _h147 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact104 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact59 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  have _h150 : Nonempty ℕ := condition55
  have _h151 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact102 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  have _h154 : Nonempty ℕ := condition55
  have _h155 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact92 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  have _h158 : Nonempty ℕ := condition55
  have _h159 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact119 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact62 : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem fact63 : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact64 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem fact65 : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact66 : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact67 : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact68 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact69 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem fact70 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogic54 _ _ _ _ _ fact65 fact66 fact68 fact69 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact71 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  have _h174 : Nonempty ℕ := condition55
  propLogic121 _ _ _ _ Shared03.fact117 fact63 fact70 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact72 : TopologyByExample.ScatteredSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact113 fact65 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact73 : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact74 : ¬(DiscreteTopology (sp9)) :=
  have _h182 : Nonempty ℕ := condition55
  propLogic80 _ _ fact73 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic7 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp9)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp9)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  have _h190 : Nonempty ℕ := condition55
  have _h191 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic122 _ _ _ _ _ Shared03.fact105 Shared03.fact123 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact106 fact79 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic8 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp9)))
private theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  have _h200 : Nonempty ℕ := condition55
  have _h201 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic101 _ _ _ Shared03.fact107 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact84 : ParacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact85 : TopologyByExample.MetacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact86 : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
private theorem fact87 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic65 _ _ fact86 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact88 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact87 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogic20 _ _ _ fact85 fact88 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogic45 _ _ fact89 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact91 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic195 _ _ _ _ _ Shared03.fact90 fact90 («conditional_rule.product-discrete-cdh» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact93 : T1Space TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact94 : T1Space (sp9) :=
  propLogic24 _ _ _ Shared03.fact118 fact93 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact95 : T2Space (sp9) :=
  propLogic24 _ _ _ Shared03.fact117 fact63 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact96 : ¬(CompactSpace (sp9)) :=
  have _h228 : Nonempty ℕ := condition55
  have _h229 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic103 _ _ _ Shared03.fact95 («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact97 : ¬(PreconnectedSpace (sp9)) :=
  have _h232 : Nonempty ℕ := condition55
  have _h233 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic103 _ _ _ Shared03.fact99 («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact98 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact109 fact62 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact99 : ¬(Finite (sp9)) :=
  have _h238 : Nonempty ℕ := condition55
  have _h239 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic103 _ _ _ Shared03.fact91 («conditional_rule.product-finite» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact100 : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact101 : T0Space (sp9) :=
  propLogic24 _ _ _ Shared03.fact116 fact100 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact102 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic95 _ _ _ Shared03.fact50 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact103 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic95 _ _ _ Shared03.fact43 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact104 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic95 _ _ _ Shared03.fact42 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic95 _ _ _ Shared03.fact32 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact106 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact107 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic34 _ _ _ fact70 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact108 : TotallyDisconnectedSpace TopologyByExample.PostOfficeMetric :=
  propLogic26 _ _ _ fact65 fact93 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PostOfficeMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nontrivial (CofiniteTopology ℕ) := by
  have h261 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h261
  have h260 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h261
    exact (inferInstance))
  exact h260
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h262 : Nontrivial (CofiniteTopology ℕ) := condition109
  have _h263 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 fact108 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty (CofiniteTopology ℕ) := by
  have h270 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h270
  have h269 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h270
    exact (inferInstance))
  exact h269
private theorem fact113 : ¬(PreconnectedSpace (sp4)) :=
  have _h271 : Nonempty (CofiniteTopology ℕ) := condition112
  have _h272 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact115 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact113 fact114 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact116 : ¬(DiscreteTopology (sp4)) :=
  propLogic91 _ _ _ Shared03.fact31 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact117 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact113 fact116 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact118 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic2 _ _ _ Shared03.fact46 fact79 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact119 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic65 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact120 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic37 _ _ _ fact119 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact121 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact122 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h290 : Nontrivial (CofiniteTopology ℕ) := condition109
  have _h291 : Nonempty TopologyByExample.PostOfficeMetric := condition56
  propLogic94 _ _ _ _ Shared03.fact41 fact108 fact121 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact123 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact119 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact124 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic37 _ _ _ fact123 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact125 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic37 _ _ _ fact89 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact126 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic45 _ _ fact125 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact127 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact128 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact129 : T1Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact28 fact93 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact130 : ¬(T2Space (sp4)) :=
  propLogic91 _ _ _ Shared03.fact48 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact131 : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact132 : ¬(CompactSpace (sp4)) :=
  propLogic37 _ _ _ fact131 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact133 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact49 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact134 : ¬(Finite (sp4)) :=
  propLogic91 _ _ _ Shared03.fact44 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact135 : T0Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact29 fact100 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.PostOfficeMetric)))
private theorem fact136 : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogic22 _ _ _ _ fact65 fact93 fact73 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact137 : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact131 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact138 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic22 _ _ _ _ fact65 fact93 fact137 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact139 : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum := Cardinal.mk_complex
private theorem fact140 : ¬(Cardinal.mk TopologyByExample.PostOfficeMetric < Cardinal.continuum) :=
  propLogic65 _ _ fact139 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact141 : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact140 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact142 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ _ fact79 fact141 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact143 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic19 _ _ _ _ fact65 fact93 fact137 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact144 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic23 _ _ _ _ fact66 fact65 fact137 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ _ fact65 fact73 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact147 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact146 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact148 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact145 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact149 : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact73 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogic31 _ _ _ fact121 fact149 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact151 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem fact152 : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic9 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact153 : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogic29 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact154 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic95 _ _ _ Shared03.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition155 : Nonempty Bool := by
  have h355 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h355
  have h354 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h355
    exact (inferInstance))
  exact h354
private theorem fact156 : TopologyByExample.FiniteHomeomorphismGroup (sp7) :=
  have _h356 : Nonempty Bool := condition155
  have _h357 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic196 _ _ _ _ _ Shared03.fact131 Shared03.fact137 Shared03.fact203 Shared03.fact209 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact157 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  have _h360 : Nonempty Bool := condition155
  have _h361 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact138 Shared03.fact204 Shared03.fact209 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact158 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have _h364 : Nonempty Bool := condition155
  have _h365 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact125 Shared03.fact183 Shared03.fact209 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact159 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  have _h368 : Nonempty Bool := condition155
  have _h369 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic125 _ _ _ _ _ Shared03.fact131 Shared03.fact155 Shared03.fact215 Shared03.fact209 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact160 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h372 : Nonempty Bool := condition155
  have _h373 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact132 Shared03.fact190 Shared03.fact209 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact161 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h376 : Nonempty Bool := condition155
  have _h377 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact156 Shared03.fact193 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact162 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact163 : ¬(PreconnectedSpace (sp7)) :=
  have _h383 : Nonempty Bool := condition155
  have _h384 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact164 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact165 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact163 fact164 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact166 : ¬(DiscreteTopology (sp7)) :=
  propLogic37 _ _ _ Shared03.fact207 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact167 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact163 fact166 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact168 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  have _h394 : Nonempty Bool := condition155
  have _h395 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic127 _ _ _ _ Shared03.fact131 Shared03.fact209 Shared03.fact208 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact169 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact212 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact170 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h400 : Nonempty Bool := condition155
  have _h401 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  propLogic108 _ _ _ _ Shared03.fact131 Shared03.fact210 Shared03.fact209 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact171 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact172 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h406 : Nonempty Bool := condition155
  have _h407 : Nontrivial TopologyByExample.OpenRigidDendrite := condition29
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact150 Shared03.fact198 Shared03.fact156 Shared03.fact193 Shared03.fact202 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact173 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact174 : T1Space (sp7) :=
  propLogic39 _ _ _ Shared03.fact154 Shared03.fact194 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact175 : T2Space (sp7) :=
  propLogic39 _ _ _ Shared03.fact153 Shared03.fact189 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact176 : ¬(CompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact177 : TopologicalSpace.MetrizableSpace (sp7) :=
  propLogic39 _ _ _ Shared03.fact144 Shared03.fact211 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact178 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared03.fact195 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact179 : T0Space (sp7) :=
  propLogic39 _ _ _ Shared03.fact152 Shared03.fact214 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact180 : LocallyCompactSpace Unit :=
  propLogic11 _ _ _ Shared00.fact164 Shared00.fact158 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
private theorem fact181 : AlexandrovDiscrete Prop :=
  propLogic3 _ _ Shared01.fact270 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact182 : LocallyCompactSpace Prop :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
private theorem fact183 : LocallyCompactSpace (Unit ⊕ Prop) :=
  propLogic198 _ _ _ fact180 fact182 («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (Prop)))
private theorem fact184 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nontrivial Prop := by
  have h434 : Nontrivial Prop := inferInstance
  exact h434
private theorem fact186 : TopologyByExample.RigidSpace (Unit ⊕ Prop) :=
  have _h433 : Nonempty Unit := condition28
  have _h435 : Nontrivial Prop := condition185
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared01.fact278 Shared00.fact154 Shared01.fact284 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Prop)))
private theorem fact187 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.rigidSpace
private theorem fact188 : TopologyByExample.RigidSpace (sp2) :=
  propLogic200 _ _ _ _ _ _ _ _ _ _ fact183 fact184 fact186 fact187 («conditional_rule.sum-lc-nlc-symmetry» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact189 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (sp2)))
private theorem fact190 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact191 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact192 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact193 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have h451 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)
  exact h451
private theorem fact195 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  have _h452 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition194
  propLogic201 _ _ fact184 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact196 : ¬(LocallyCompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition197 : Nonempty (Unit ⊕ Prop) := by
  have h456 : Nonempty Unit := condition28
  let : Nonempty Unit := h456
  have h455 : Nonempty (Unit ⊕ Prop) := inferInstance
  exact h455
private theorem fact198 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h457 : Nonempty (Unit ⊕ Prop) := condition197
  have _h458 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition194
  propLogic202 _ _ _ _ _ fact183 fact196 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact199 : T0Space (Unit ⊕ Prop) :=
  propLogic198 _ _ _ Shared00.fact176 Shared01.fact272 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Prop)))
private theorem fact200 : T0Space TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact201 : T0Space (sp2) :=
  propLogic104 _ _ _ fact199 fact200 («conditional_rule.sum-t0» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact202 : ¬(T1Space (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact273 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Prop)))
private theorem fact203 : ¬(T1Space (sp2)) :=
  propLogic103 _ _ _ fact202 («conditional_rule.sum-t1» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic1 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact205 : ¬(PreconnectedSpace (sp2)) :=
  have _h474 : Nonempty (Unit ⊕ Prop) := condition197
  have _h475 : Nonempty TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := condition194
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact206 : ¬(TotallySeparatedSpace (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact288 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Prop)))
private theorem fact207 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic103 _ _ _ fact206 («conditional_rule.sum-totally-separated» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact208 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact205 fact207 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact209 : ¬(DiscreteTopology (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact281 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Prop)))
private theorem fact210 : ¬(DiscreteTopology (sp2)) :=
  propLogic103 _ _ _ fact209 («conditional_rule.sum-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact211 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact205 fact210 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact212 : ¬(CompactSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact213 : ¬(Finite TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space) :=
  propLogic9 _ _ fact212 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact214 : ¬(Finite (sp2)) :=
  propLogic112 _ _ _ fact213 («conditional_rule.sum-finite» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact215 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic7 _ _ _ fact188 fact214 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp2)))
private theorem fact216 : ¬(TopologyByExample.OpenOrbitsSpace (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact283 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Prop)))
private theorem fact217 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic103 _ _ _ fact216 («conditional_rule.sum-open-orbits» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact218 : ¬(Subsingleton (sp2)) :=
  propLogic9 _ _ fact210 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2)))
private theorem fact219 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic30 _ _ _ fact188 fact218 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (sp2)) (h2 := h2))
private theorem fact220 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Prop)))
private theorem fact221 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic103 _ _ _ fact220 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact222 : SecondCountableTopology (Unit ⊕ Prop) :=
  propLogic198 _ _ _ Shared00.fact173 Shared01.fact286 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (Prop)))
private theorem fact223 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace
private theorem fact224 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact225 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space := TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.separableSpace
private theorem fact226 : SecondCountableTopology TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space :=
  propLogic12 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact227 : TopologyByExample.ScatteredSpace Unit :=
  propLogic0 _ _ Shared00.fact161 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact228 : TopologyByExample.ScatteredSpace (Unit ⊕ Prop) :=
  propLogic198 _ _ _ fact227 Shared01.fact285 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (Prop)))
private theorem fact229 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic177 _ _ _ _ _ _ _ fact222 fact226 fact228 fact209 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact230 : ¬(CompletelyRegularSpace (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact276 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Prop)))
private theorem fact231 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic103 _ _ _ fact230 («conditional_rule.sum-completely-regular» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact232 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact233 : ¬(T2Space (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact279 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Prop)))
private theorem fact234 : ¬(T2Space (sp2)) :=
  propLogic103 _ _ _ fact233 («conditional_rule.sum-t2» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact235 : ¬(CompactSpace (sp2)) :=
  propLogic112 _ _ _ fact212 («conditional_rule.sum-compact» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ Prop)) :=
  propLogic149 _ _ _ Shared01.fact280 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Prop)))
private theorem fact237 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic103 _ _ _ fact236 («conditional_rule.sum-metrizable» (X := (Unit ⊕ Prop)) (Y := (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))
private theorem fact238 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic34 _ _ _ Shared01.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact239 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared01.fact75 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact240 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared01.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact241 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared01.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact242 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared01.fact74 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact243 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic34 _ _ _ Shared01.fact64 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h549 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (ℕ → ℕ) := by
  have h551 : Nonempty (ℕ → ℕ) := inferInstance
  exact h551
private theorem fact246 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h550 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition244
  have _h552 : Nonempty (ℕ → ℕ) := condition245
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact185 Shared01.fact98 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact247 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition248 : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h558 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h558
private theorem fact249 : ¬(PreconnectedSpace (sp5)) :=
  have _h559 : Nonempty TopologyByExample.PseudoArcConstruction.Space := condition248
  have _h560 : Nonempty (ℕ → ℕ) := condition245
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic91 _ _ _ Shared00.fact204 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact251 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact249 fact250 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact252 : ¬(DiscreteTopology (sp5)) :=
  propLogic37 _ _ _ Shared01.fact60 («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact253 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ fact249 fact252 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact254 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic2 _ _ _ Shared00.fact193 Shared01.fact80 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact255 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact197 Shared01.fact87 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact256 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h574 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition244
  have _h575 : Nonempty (ℕ → ℕ) := condition245
  propLogic94 _ _ _ _ Shared00.fact185 Shared01.fact98 Shared00.fact196 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact257 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ Shared00.fact198 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact258 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h580 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition244
  have _h581 : Nonempty (ℕ → ℕ) := condition245
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact187 Shared01.fact91 Shared00.fact185 Shared01.fact98 Shared00.fact191 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact259 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact260 : T1Space (sp5) :=
  propLogic39 _ _ _ Shared00.fact200 Shared01.fact94 («conditional_rule.sum-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact261 : T2Space (sp5) :=
  propLogic39 _ _ _ Shared00.fact202 Shared01.fact95 («conditional_rule.sum-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact262 : ¬(CompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared01.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact263 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic39 _ _ _ Shared00.fact182 Shared01.fact86 («conditional_rule.sum-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact264 : ¬(Finite (sp5)) :=
  propLogic37 _ _ _ Shared01.fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact265 : T0Space (sp5) :=
  propLogic39 _ _ _ Shared00.fact201 Shared01.fact57 («conditional_rule.sum-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact266 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h599 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h598 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact266 h599
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h600 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h597 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact267 h600
  exact h597
private theorem fact269 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact270 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact271 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact272 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h602 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h601 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact272 h602
  exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h604 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h603 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact273 h604
  exact h603
private theorem fact275 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h607 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h606 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic56 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact275 fact273 h607
  exact h606
private theorem fact277 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h609 : (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h608 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact277 h609
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h610 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) → (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h605 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic92 (PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact276 fact278 h610
  exact h605
private theorem fact280 : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.small
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h612 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h611 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic17 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact280 fact266 h612
  exact h611
private theorem fact282 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
private theorem fact283 : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h615 : (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h614 : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic3 (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact283 h615
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h618 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h617 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact277 h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h619 : (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h616 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact285 h619
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h620 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h613 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic88 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact269 fact284 fact286 h620
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h622 : (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : Countable TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h621 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic32 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact280 fact286 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h624 : (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h623 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact284 fact277 h624
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h626 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h625 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic56 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact275 fact272 h626
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h628 : (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : Finite TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.finite-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h627 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact272 h628
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologyByExample.RigidSpace (sp6)) := by
  have h630 : (((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.RigidSpace Unit)))
  have h629 : ¬(TopologyByExample.RigidSpace (sp6)) := propLogic95 (TopologyByExample.RigidSpace (sp6)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace Unit) fact268 h630
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := by
  have h632 : (((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h631 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := propLogic95 (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact267 h632
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) := by
  have h634 : (((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp6)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h633 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) := propLogic95 (TopologyByExample.CountableHomeomorphismGroup (sp6)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup Unit) fact266 h634
  exact h633
private theorem fact295 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h636 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.AbelianHomeomorphismGroup (sp6) := by
  have h637 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h638 : Nonempty Unit := condition28
  have h639 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6)))) := by
    clear * - h637 h638
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h637
    let : Nonempty Unit := h638
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6))))
  have h635 : TopologyByExample.AbelianHomeomorphismGroup (sp6) := propLogic120 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared00.fact161 fact269 Shared00.fact155 fact295 h639
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : TopologyByExample.TorsionHomeomorphismGroup (sp6) := by
  have h641 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h642 : Nonempty Unit := condition28
  have h643 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp6)))) := by
    clear * - h641 h642
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h641
    let : Nonempty Unit := h642
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp6))))
  have h640 : TopologyByExample.TorsionHomeomorphismGroup (sp6) := propLogic125 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared00.fact161 fact270 Shared00.fact179 fact295 h643
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologyByExample.CompactOpenHomeoGroup (sp6) := by
  have h645 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h646 : Nonempty Unit := condition28
  have h647 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp6)))) := by
    clear * - h645 h646
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h645
    let : Nonempty Unit := h646
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp6))))
  have h644 : TopologyByExample.CompactOpenHomeoGroup (sp6) := propLogic120 (TopologyByExample.CompactOpenHomeoGroup (sp6)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared00.fact161 fact271 Shared00.fact159 fact295 h647
  exact h644
private theorem fact300 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h650 : (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h649 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic9 (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact300 h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.HomogeneousSpace (sp6)) := by
  have h651 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h652 : Nonempty Unit := condition28
  have h653 : (((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h651 h652
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h651
    let : Nonempty Unit := h652
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h648 : ¬(TopologyByExample.HomogeneousSpace (sp6)) := propLogic126 (TopologyByExample.HomogeneousSpace (sp6)) (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace Unit) fact301 Shared00.fact180 h653
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := by
  have h655 : (TopologyByExample.BihomogeneousSpace (sp6)) → (TopologyByExample.HomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp6) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp6))
  have h654 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact302 h655
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(PreconnectedSpace (sp6)) := by
  have h658 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h659 : Nonempty Unit := condition28
  have h660 : (((PreconnectedSpace (sp6)) → False)) := by
    clear * - h658 h659
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h658
    let : Nonempty Unit := h659
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp6)) → False))
  have h657 : ¬(PreconnectedSpace (sp6)) := propLogic90 (PreconnectedSpace (sp6)) h660
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TotallySeparatedSpace (sp6)) := by
  have h662 : ((TotallySeparatedSpace (sp6)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp6)) ↔ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TotallySeparatedSpace Unit))
  have h661 : ¬(TotallySeparatedSpace (sp6)) := propLogic91 (TotallySeparatedSpace (sp6)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallySeparatedSpace Unit) fact278 h662
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := by
  have h663 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) → (¬(PreconnectedSpace (sp6))) → (TotallySeparatedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp6))
  have h656 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := propLogic92 (PreconnectedSpace (sp6)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) (TotallySeparatedSpace (sp6)) fact304 fact305 h663
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(DiscreteTopology (sp6)) := by
  have h666 : ((DiscreteTopology (sp6)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp6)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit))
  have h665 : ¬(DiscreteTopology (sp6)) := propLogic91 (DiscreteTopology (sp6)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) fact286 h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) := by
  have h667 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (¬(PreconnectedSpace (sp6))) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp6))
  have h664 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) := propLogic93 (PreconnectedSpace (sp6)) (DiscreteTopology (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact304 fact307 h667
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := by
  have h669 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h670 : Nonempty Unit := condition28
  have h671 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h669 h670
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h669
    let : Nonempty Unit := h670
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h668 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := propLogic127 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared00.fact161 fact295 fact272 h671
  exact h668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.OpenOrbitsSpace (sp6) := by
  have h673 : ((TopologyByExample.OpenOrbitsSpace (sp6)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp6)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h672 : TopologyByExample.OpenOrbitsSpace (sp6) := propLogic39 (TopologyByExample.OpenOrbitsSpace (sp6)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace Unit) fact275 Shared00.fact171 h673
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := by
  have h675 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  have h676 : Nonempty Unit := condition28
  have h677 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6)))) := by
    clear * - h675 h676
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h675
    let : Nonempty Unit := h676
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6))))
  have h674 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := propLogic108 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact161 Shared00.fact168 fact295 h677
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := by
  have h679 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h678 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := propLogic91 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact287 h679
  exact h678
private theorem fact313 : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := by
  have h681 : (((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h680 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := propLogic164 (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology Unit) fact313 Shared00.fact173 fact280 fact286 h681
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h686 : (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h685 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := propLogic3 (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact313 h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h688 : (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h687 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic4 (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact277 h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h689 : (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h684 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic203 (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) fact284 fact315 fact316 h689
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(CompletelyRegularSpace (sp6)) := by
  have h690 : ((CompletelyRegularSpace (sp6)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp6)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit))
  have h683 : ¬(CompletelyRegularSpace (sp6)) := propLogic91 (CompletelyRegularSpace (sp6)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompletelyRegularSpace Unit) fact317 h690
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := by
  have h691 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) → (CompletelyRegularSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp6))
  have h682 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := propLogic4 (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) (CompletelyRegularSpace (sp6)) fact318 h691
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : T1Space (sp6) := by
  have h693 : ((T1Space (sp6)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp6)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit))
  have h692 : T1Space (sp6) := propLogic39 (T1Space (sp6)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space Unit) fact283 Shared00.fact178 h693
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(T2Space (sp6)) := by
  have h695 : ((T2Space (sp6)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp6)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit))
  have h694 : ¬(T2Space (sp6)) := propLogic91 (T2Space (sp6)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space Unit) fact277 h695
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(CompactSpace (sp6)) := by
  have h697 : ((CompactSpace (sp6)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp6)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit))
  have h696 : ¬(CompactSpace (sp6)) := propLogic91 (CompactSpace (sp6)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompactSpace Unit) fact290 h697
  exact h696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := by
  have h699 : ((TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h698 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := propLogic91 (TopologicalSpace.MetrizableSpace (sp6)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace Unit) fact285 h699
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(Finite (sp6)) := by
  have h701 : ((Finite (sp6)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp6)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit))
  have h700 : ¬(Finite (sp6)) := propLogic91 (Finite (sp6)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (Finite Unit) fact291 h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : T0Space (sp6) := by
  have h703 : ((T0Space (sp6)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp6)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit))
  have h702 : T0Space (sp6) := propLogic39 (T0Space (sp6)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space Unit) fact284 Shared00.fact176 h703
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h705 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h704 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic95 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact174 h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h707 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h706 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic95 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact167 h707
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h709 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h708 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic34 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) fact266 h709
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h711 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h710 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic95 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact150 h711
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := by
  have h713 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1))))
  have h712 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := propLogic128 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact160 fact269 Shared01.fact163 fact270 Shared01.fact150 h713
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h715 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1))))
  have h714 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic129 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact160 fact269 Shared01.fact157 fact271 Shared01.fact150 h715
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
  have h718 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h717 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := propLogic130 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact160 fact269 Shared01.fact150 fact272 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h719 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h716 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact332 h719
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h721 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h720 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact333 h721
  exact h720
private theorem fact335 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ExtremallyDisconnected (sp1) := by
  have h725 : ((ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h724 : ExtremallyDisconnected (sp1) := propLogic39 (ExtremallyDisconnected (sp1)) (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact165 fact335 h725
  exact h724
private theorem fact337 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h728 : (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h727 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogic8 (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact337 fact290 h728
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(PreirreducibleSpace (sp1)) := by
  have h729 : (((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h726 : ¬(PreirreducibleSpace (sp1)) := propLogic34 (PreirreducibleSpace (sp1)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact338 h729
  exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(PreconnectedSpace (sp1)) := by
  have h730 : (ExtremallyDisconnected (sp1)) → (PreconnectedSpace (sp1)) → (PreirreducibleSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : ExtremallyDisconnected (sp1) := h1
    let : PreconnectedSpace (sp1) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (sp1))
  have h723 : ¬(PreconnectedSpace (sp1)) := propLogic1 (PreconnectedSpace (sp1)) (ExtremallyDisconnected (sp1)) (PreirreducibleSpace (sp1)) fact336 fact339 h730
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h733 : (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h732 : ¬(TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic204 (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact166 Shared01.fact162 Shared01.fact154 h733
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TotallySeparatedSpace (sp1)) := by
  have h734 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h731 : ¬(TotallySeparatedSpace (sp1)) := propLogic91 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact341 h734
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h735 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h722 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic92 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact340 fact342 h735
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : Countable (sp1) := by
  have h738 : ((Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable» (X := X) (Y := Y) : (Countable (sp1)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Countable TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h737 : Countable (sp1) := propLogic39 (Countable (sp1)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact151 fact280 h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h739 : (Countable (sp1)) → (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp1))
  have h736 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic17 (Countable (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact344 fact328 h739
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h741 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h740 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic39 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact173 fact275 h741
  exact h740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h743 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h742 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic99 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact170 fact282 h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h745 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h744 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic91 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact176 h745
  exact h744
private theorem fact349 : SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.second M.S))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h748 : (((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h746 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic164 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact349 fact313 Shared01.fact151 Shared01.fact164 h748
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h753 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h752 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic1 (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact159 Shared01.fact169 h753
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h754 : (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h751 : ¬(CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic29 (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact175 fact351 h754
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(CompletelyRegularSpace (sp1)) := by
  have h755 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h750 : ¬(CompletelyRegularSpace (sp1)) := propLogic91 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact352 h755
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h756 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h749 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic4 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact353 h756
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : T1Space (sp1) := by
  have h758 : ((T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h757 : T1Space (sp1) := propLogic39 (T1Space (sp1)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact152 fact283 h758
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(T2Space (sp1)) := by
  have h760 : ((T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h759 : ¬(T2Space (sp1)) := propLogic91 (T2Space (sp1)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact177 h760
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(CompactSpace (sp1)) := by
  have h762 : ((CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h761 : ¬(CompactSpace (sp1)) := propLogic37 (CompactSpace (sp1)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact290 h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h764 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h763 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic91 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact172 h764
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(DiscreteTopology (sp1)) := by
  have h766 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h765 : ¬(DiscreteTopology (sp1)) := propLogic91 (DiscreteTopology (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact164 h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(Finite (sp1)) := by
  have h768 : ((Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h767 : ¬(Finite (sp1)) := propLogic91 (Finite (sp1)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact154 h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : T0Space (sp1) := by
  have h770 : ((T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h769 : T0Space (sp1) := propLogic39 (T0Space (sp1)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact175 fact284 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h772 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)))
  have h771 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic95 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace Unit) fact326 h772
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h774 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h773 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic95 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact327 h774
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h776 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h775 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic95 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact328 h776
  exact h775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h778 : (((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h777 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic95 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup Unit) fact329 h778
  exact h777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := by
  have h781 : (((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h780 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := propLogic131 (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact168 fact295 h781
  exact h780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition367 : Nonempty (sp1) := by
  have h783 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := condition296
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h783
  have h782 : Nonempty (sp1) := inferInstance
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h784 : Nonempty (sp1) := condition367
  have h785 : Nonempty Unit := condition28
  have h786 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0)))) := by
    clear * - h784 h785
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h784
    let : Nonempty Unit := h785
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0))))
  have h779 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic125 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared00.fact161 fact330 Shared00.fact179 fact366 h786
  exact h779
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h788 : Nonempty (sp1) := condition367
  have h789 : Nonempty Unit := condition28
  have h790 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0)))) := by
    clear * - h788 h789
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h788
    let : Nonempty Unit := h789
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0))))
  have h787 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic120 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) Shared00.fact161 fact331 Shared00.fact159 fact366 h790
  exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h795 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h794 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact158 h795
  exact h794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h796 : (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h793 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic28 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact370 Shared01.fact164 h796
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(TotallyDisconnectedSpace (sp1)) := by
  have h797 : ((TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h792 : ¬(TotallyDisconnectedSpace (sp1)) := propLogic91 (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) fact371 h797
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h798 : Nonempty (sp1) := condition367
  have h799 : Nonempty Unit := condition28
  have h800 : (((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1)))) := by
    clear * - h798 h799
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h798
    let : Nonempty Unit := h799
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1))))
  have h791 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic126 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace (sp1)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace Unit) fact372 Shared00.fact180 h800
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h802 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h801 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact373 h802
  exact h801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(PreconnectedSpace (sp0)) := by
  have h805 : Nonempty (sp1) := condition367
  have h806 : Nonempty Unit := condition28
  have h807 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h805 h806
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h805
    let : Nonempty Unit := h806
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h804 : ¬(PreconnectedSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) h807
  exact h804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TotallySeparatedSpace (sp0)) := by
  have h809 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit))
  have h808 : ¬(TotallySeparatedSpace (sp0)) := propLogic91 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace Unit) fact342 h809
  exact h808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h810 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h803 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic92 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact375 fact376 h810
  exact h803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(DiscreteTopology (sp0)) := by
  have h813 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit))
  have h812 : ¬(DiscreteTopology (sp0)) := propLogic91 (DiscreteTopology (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) fact359 h813
  exact h812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h814 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h811 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic93 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact375 fact378 h814
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
  have h816 : Nonempty (sp1) := condition367
  have h817 : Nonempty Unit := condition28
  have h818 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1)))) := by
    clear * - h816 h817
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h816
    let : Nonempty Unit := h817
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1))))
  have h815 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := propLogic127 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HasIsolatedPoint (sp1)) Shared00.fact161 fact366 fact332 h818
  exact h815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h820 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h819 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic39 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace Unit) fact346 Shared00.fact171 h820
  exact h819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h822 : Nonempty (sp1) := condition367
  have h823 : Nonempty Unit := condition28
  have h824 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * - h822 h823
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h822
    let : Nonempty Unit := h823
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h821 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic108 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact161 Shared00.fact168 fact366 h824
  exact h821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h826 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h825 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic91 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact348 h826
  exact h825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : SecondCountableTopology (sp1) := by
  have h829 : ((SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-second-countable» (X := X) (Y := Y) : (SecondCountableTopology (sp1)) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h828 : SecondCountableTopology (sp1) := propLogic39 (SecondCountableTopology (sp1)) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) fact349 fact313 h829
  exact h828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h830 : (((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp1)) → (DiscreteTopology (sp1))) ∧ ((SecondCountableTopology (sp1)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h827 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic164 (Countable (sp1)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) (SecondCountableTopology (sp1)) (SecondCountableTopology Unit) fact384 Shared00.fact173 fact344 fact359 h830
  exact h827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(CompletelyRegularSpace (sp0)) := by
  have h833 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit))
  have h832 : ¬(CompletelyRegularSpace (sp0)) := propLogic91 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace Unit) fact353 h833
  exact h832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h834 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h831 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic4 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact386 h834
  exact h831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : T1Space (sp0) := by
  have h836 : ((T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit))
  have h835 : T1Space (sp0) := propLogic39 (T1Space (sp0)) (T1Space (sp1)) (T1Space Unit) fact355 Shared00.fact178 h836
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(T2Space (sp0)) := by
  have h838 : ((T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit))
  have h837 : ¬(T2Space (sp0)) := propLogic91 (T2Space (sp0)) (T2Space (sp1)) (T2Space Unit) fact356 h838
  exact h837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(CompactSpace (sp0)) := by
  have h840 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit))
  have h839 : ¬(CompactSpace (sp0)) := propLogic91 (CompactSpace (sp0)) (CompactSpace (sp1)) (CompactSpace Unit) fact357 h840
  exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h842 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h841 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic91 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace Unit) fact358 h842
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(Finite (sp0)) := by
  have h844 : ((Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit))
  have h843 : ¬(Finite (sp0)) := propLogic91 (Finite (sp0)) (Finite (sp1)) (Finite Unit) fact360 h844
  exact h843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : T0Space (sp0) := by
  have h846 : ((T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit))
  have h845 : T0Space (sp0) := propLogic39 (T0Space (sp0)) (T0Space (sp1)) (T0Space Unit) fact361 Shared00.fact176 h846
  exact h845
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
theorem witness98 : (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (T2Space ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) × (TopologyByExample.PostOfficeMetric))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((ℕ) × (TopologyByExample.PostOfficeMetric)))) := ⟨fact57, fact58, fact59, fact60, fact61, fact71, fact75, fact76, fact77, fact78, fact80, fact81, fact82, fact83, fact91, fact92, fact94, fact95, fact96, fact97, fact98, fact74, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ) × (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  Core.mk_realises 1262592 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact71) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact91) (dec_false fact92) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact74) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1262592 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.PostOfficeMetric)), inferInstance, fact101, realises98⟩
-- 00000000001010101000000: sum(cofinite-naturals, post-office-metric)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact110, fact111, fact115, fact117, fact118, fact120, fact122, fact124, fact126, fact128, fact129, fact130, fact132, fact113, fact133, fact116, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)) = (fun i ↦ (87040 : Nat).testBit i.val) :=
  Core.mk_realises 87040 (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact110) (dec_false fact111) (dec_false fact115) (dec_false fact117) (dec_true fact118) (dec_false fact120) (dec_true fact122) (dec_false fact124) (dec_true fact126) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact132) (dec_false fact113) (dec_false fact133) (dec_false fact116) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.PostOfficeMetric)), inferInstance, fact135, realises104⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact136, fact138, fact142, fact143, fact144, fact70, fact145, fact146, fact147, fact148, fact79, fact119, fact121, fact123, fact90, fact150, fact93, fact63, fact131, fact153, fact62, fact73, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact136) (dec_false fact138) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact70) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact79) (dec_false fact119) (dec_true fact121) (dec_false fact123) (dec_true fact90) (dec_false fact150) (dec_true fact93) (dec_true fact63) (dec_false fact131) (dec_false fact153) (dec_true fact62) (dec_false fact73) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact100, realises106⟩
-- 01111100000010001100100: sum(finite-discrete, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact154, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact165, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact163, fact177, fact166, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  Core.mk_realises 1249342 (dec_false fact154) (dec_true fact156) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact163) (dec_true fact177) (dec_false fact166) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact179, realises180⟩
-- 11111100000010000000000: sum(point-plus-sierpinski, rigid-nowhere-locally-compact-polish)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (TopologyByExample.RigidSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T1Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(T2Space ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(CompactSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(PreconnectedSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(DiscreteTopology ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) ∧ (¬(Finite ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact198, fact204, fact208, fact211, fact215, fact217, fact219, fact221, fact229, fact232, fact203, fact234, fact235, fact205, fact237, fact210, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)) = (fun i ↦ (4159 : Nat).testBit i.val) :=
  Core.mk_realises 4159 (dec_true fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_true fact192) (dec_true fact193) (dec_false fact198) (dec_false fact204) (dec_false fact208) (dec_false fact211) (dec_false fact215) (dec_false fact217) (dec_true fact219) (dec_false fact221) (dec_false fact229) (dec_false fact232) (dec_false fact203) (dec_false fact234) (dec_false fact235) (dec_false fact205) (dec_false fact237) (dec_false fact210) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4159 : Nat).testBit i.val) :=
  ⟨((Unit ⊕ Prop) ⊕ (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space)), inferInstance, fact201, realises181⟩
-- 00000000001110001100100: sum(pseudo-arc, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact246, fact247, fact251, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact249, fact263, fact252, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  Core.mk_realises 1252352 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact246) (dec_false fact247) (dec_false fact251) (dec_false fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact249) (dec_true fact263) (dec_false fact252) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, fact265, realises184⟩
-- 00011100000100001000000: periodic-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness194 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.Y)) := ⟨fact268, fact267, fact266, fact269, fact270, fact271, fact273, fact274, fact279, fact281, fact272, fact275, fact282, fact287, fact288, fact289, fact283, fact277, fact290, fact276, fact285, fact286, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises194 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.Y) = (fun i ↦ (67640 : Nat).testBit i.val) :=
  Core.mk_realises 67640 (dec_false fact268) (dec_false fact267) (dec_false fact266) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_false fact273) (dec_false fact274) (dec_false fact279) (dec_false fact281) (dec_false fact272) (dec_true fact275) (dec_false fact282) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact283) (dec_false fact277) (dec_false fact290) (dec_false fact276) (dec_false fact285) (dec_false fact286) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.Y), inferInstance, fact284, realises194⟩
-- 00011100000110001000000: sum(periodic-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) := ⟨fact292, fact293, fact294, fact297, fact298, fact299, fact302, fact303, fact306, fact308, fact309, fact310, fact311, fact312, fact314, fact319, fact320, fact321, fact322, fact304, fact323, fact307, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)) = (fun i ↦ (71736 : Nat).testBit i.val) :=
  Core.mk_realises 71736 (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_false fact302) (dec_false fact303) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_false fact312) (dec_false fact314) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact304) (dec_false fact323) (dec_false fact307) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)), inferInstance, fact325, realises195⟩
-- 00001100000100001000000: sum(incidence-nonabelian-torsion, periodic-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness196 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) := ⟨fact326, fact327, fact328, fact329, fact330, fact331, fact333, fact334, fact343, fact345, fact332, fact346, fact347, fact348, fact350, fact354, fact355, fact356, fact357, fact340, fact358, fact359, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises196 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) = (fun i ↦ (67632 : Nat).testBit i.val) :=
  Core.mk_realises 67632 (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_false fact333) (dec_false fact334) (dec_false fact343) (dec_false fact345) (dec_false fact332) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact340) (dec_false fact358) (dec_false fact359) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)), inferInstance, fact361, realises196⟩
-- 00001100000110001000000: sum(sum(incidence-nonabelian-torsion, periodic-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) := ⟨fact362, fact363, fact364, fact365, fact368, fact369, fact373, fact374, fact377, fact379, fact380, fact381, fact382, fact383, fact385, fact387, fact388, fact389, fact390, fact375, fact391, fact378, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)) = (fun i ↦ (71728 : Nat).testBit i.val) :=
  Core.mk_realises 71728 (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact368) (dec_true fact369) (dec_false fact373) (dec_false fact374) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact375) (dec_false fact391) (dec_false fact378) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71728 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)), inferInstance, fact393, realises197⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
