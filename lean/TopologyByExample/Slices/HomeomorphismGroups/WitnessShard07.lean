/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidTreeRefinement
import TopologyByExample.Spaces.SorgenfreyHomogeneous
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SorgenfreyNonOrderable
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TriageBatch7Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeaklyLindelof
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
private noncomputable abbrev spEKD2DANQLTTC := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))
private noncomputable abbrev sp3OD7X4UDXHOR := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)
private noncomputable abbrev spTISF2Q6AQTMF := TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev spRBOO3Y52MHSI := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary
private noncomputable abbrev spDB5DHB3KIYNI := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev spCKIXOA6DRGUY := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev sp7SDPLKWDGEMJ := (ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev spWYQA4ZYX2JTM := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev spZYIVFWA2ZNBP := (OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp3DFX5VYBHSLJ := (ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)
private noncomputable abbrev spPWXCK52IKXFF := (ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private theorem factKZOKDYDTDABY : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact6CDE4X7Q5CML : ¬(TopologyByExample.RigidSpace (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factKZOKDYDTDABY («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2M7P2RUURLKQ : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact3AIGZPEIP2BU : ¬(TopologyByExample.FiniteHomeomorphismGroup (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ fact2M7P2RUURLKQ («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factVYPELESX7MIY : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factKYP2S5XVPHFJ : ¬(TopologyByExample.CountableHomeomorphismGroup (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factVYPELESX7MIY («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factFWFTO6FIKDFZ : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factLSFKIR4RP7FF : ¬(TopologyByExample.AbelianHomeomorphismGroup (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factFWFTO6FIKDFZ («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factPT2S6P2CKGQN : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factRTGRHZUDQDCT : ¬(TopologyByExample.TorsionHomeomorphismGroup (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factPT2S6P2CKGQN («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h23 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h26 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h26
  have h25 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h26
    exact (inferInstance))
  exact h25
private theorem factNP4IQF6XDWSX : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h24 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h27 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared00.factOWQD2UW4V7ER Shared00.factUVHLNSEAZAAW Shared00.fact4SQWIXIYUABC Shared00.fact7CFA3XEKTBXX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact7SNUGTZLKVUL : TopologyByExample.CompactOpenHomeoGroup (spDB5DHB3KIYNI) :=
  propLogic4PMWLDHUWOJX _ _ factNP4IQF6XDWSX («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h32 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGJ63JD6CAIDF : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h33 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h33
  have h31 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h31
private theorem factUWAYACED5VBE : ¬(TopologyByExample.HomogeneousSpace (spDB5DHB3KIYNI)) :=
  have _h34 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact7ZE6C5ZM4PIP : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2MTBVXYC5KBK Shared00.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factKIHM2ZFZEX7D : T0Space (spDB5DHB3KIYNI) :=
  propLogic4PMWLDHUWOJX _ _ fact7ZE6C5ZM4PIP («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factAP75PYGUY3MV : ¬(T1Space (spDB5DHB3KIYNI)) :=
  have _h42 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factWITU7W6UJ5PN : ¬(TopologyByExample.BihomogeneousSpace (spDB5DHB3KIYNI)) :=
  propLogicNXLAYIACK4BU _ _ _ factKIHM2ZFZEX7D factAP75PYGUY3MV (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spDB5DHB3KIYNI)))
private theorem fact7HBBQ7VOZAEG : TopologyByExample.DoorSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
private theorem factGVLYW6TCTDSW : TopologyByExample.HasClosedPoint ℕ :=
  have _h51 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2ONNXVYZFURY _ _ fact7HBBQ7VOZAEG (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
private theorem factNYUWJMON6BEW : TopologyByExample.HasClosedPoint ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogicJR4QND6NOFSR _ _ _ factGVLYW6TCTDSW («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factS2FQ7JQMFF44 : TopologyByExample.HasClosedPoint (spDB5DHB3KIYNI) :=
  propLogic2ONNXVYZFURY _ _ factNYUWJMON6BEW (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factCPGPWR23K333 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spDB5DHB3KIYNI)) :=
  propLogicWXQKIVGF57I7 _ _ _ factAP75PYGUY3MV factS2FQ7JQMFF44 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spDB5DHB3KIYNI)) (h2 := h2))
private theorem factP3PP4LWAOLXI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spDB5DHB3KIYNI)) :=
  propLogicBTI3WTX5LYSO _ _ factUWAYACED5VBE (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spDB5DHB3KIYNI)))
private theorem factYAGTDTIDE65A : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h60 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h61 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNBBD4STOB2LB _ _ _ _ Shared00.factOWQD2UW4V7ER Shared00.factUVHLNSEAZAAW Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factBSUKCG3567B6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factYAGTDTIDE65A («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factUAMMSDIPFW5H : ¬(TopologyByExample.OpenOrbitsSpace (spDB5DHB3KIYNI)) :=
  have _h65 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factLUUM34SYXHZ7 : TopologyByExample.HomeomorphismFixedPointProperty (spDB5DHB3KIYNI) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factI7HCZJL3VDL5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spDB5DHB3KIYNI)) :=
  propLogicBTI3WTX5LYSO _ _ factUAMMSDIPFW5H (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spDB5DHB3KIYNI)))
private theorem factOZ5CRM4ZXMYB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spDB5DHB3KIYNI)) :=
  have _h72 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factZCBEKDM32AV5 : ¬(T2Space (spDB5DHB3KIYNI)) :=
  have _h76 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factKGFACFQKIHXR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDB5DHB3KIYNI)) :=
  propLogicNXLAYIACK4BU _ _ _ factKIHM2ZFZEX7D factZCBEKDM32AV5 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spDB5DHB3KIYNI)))
private theorem factZJP5CJ27FB4Y : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factFM3I27MBA7NY : ¬(CompactSpace (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factZJP5CJ27FB4Y («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factWT7BWQ2QGIII : TopologyByExample.PathPreconnectedSpace (spDB5DHB3KIYNI) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factMT7JDLKZJMFP : PreconnectedSpace (spDB5DHB3KIYNI) :=
  propLogicOVQ5B3QYRHE2 _ _ factWT7BWQ2QGIII (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spDB5DHB3KIYNI)))
private theorem factAX7VMF5A6I7R : ¬(TopologicalSpace.MetrizableSpace (spDB5DHB3KIYNI)) :=
  propLogicHSOW4744KAQM _ _ factZCBEKDM32AV5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spDB5DHB3KIYNI)))
private theorem factXORWZ4SYXBX4 : ¬(ZeroDimensionalSpace (spDB5DHB3KIYNI)) :=
  have _h91 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2NUEVCENTYO4 : ¬(DiscreteTopology (spDB5DHB3KIYNI)) :=
  propLogicHSOW4744KAQM _ _ factXORWZ4SYXBX4 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (spDB5DHB3KIYNI)))
private theorem factP3E6CXJTVVSQ : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factKZHPUSFPENC4 : ¬(Finite (spDB5DHB3KIYNI)) :=
  propLogicNKU4AAMQSKQG _ _ factP3E6CXJTVVSQ («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factHCARQVU5ML5V : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTISF2Q6AQTMF)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem factOS7L3X7YFBZM : ¬(TopologyByExample.RigidSpace (spTISF2Q6AQTMF)) :=
  propLogicBTI3WTX5LYSO _ _ factHCARQVU5ML5V (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (spTISF2Q6AQTMF)))
private theorem factPXXXKTAIUB3K : TopologyByExample.FiniteHomeomorphismGroup (spTISF2Q6AQTMF) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem factFERXYKAG6KNE : TopologyByExample.CountableHomeomorphismGroup (spTISF2Q6AQTMF) :=
  propLogicOVQ5B3QYRHE2 _ _ factPXXXKTAIUB3K (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spTISF2Q6AQTMF)))
private theorem factMSDOGJ3Y5RBH : TopologyByExample.TorsionHomeomorphismGroup (spTISF2Q6AQTMF) :=
  propLogic2ONNXVYZFURY _ _ factPXXXKTAIUB3K (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spTISF2Q6AQTMF)))
private theorem factL4VLXUQAUJ62 : TopologyByExample.CompactOpenHomeoGroup (spTISF2Q6AQTMF) :=
  propLogicOVQ5B3QYRHE2 _ _ factPXXXKTAIUB3K (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (spTISF2Q6AQTMF)))
private theorem factOUKBKPF75XV3 : ¬(TopologyByExample.OpenOrbitsSpace (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factOAKJZWCM6XGK : ¬(TopologyByExample.HomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogicHSOW4744KAQM _ _ factOUKBKPF75XV3 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spTISF2Q6AQTMF)))
private theorem factXVJTTYFQX6CJ : ¬(TopologyByExample.BihomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogicHSOW4744KAQM _ _ factOAKJZWCM6XGK (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTISF2Q6AQTMF)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h114 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionODMVXS4WBZOV : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := by
  have h117 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  let : Nonempty TopologyByExample.RigidDendrite := h117
  have h116 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := inferInstance
  exact h116
private theorem factBIJD2AMUY76T : ¬(PreconnectedSpace (spTISF2Q6AQTMF)) :=
  have _h115 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h118 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factYBU4KANT6TQC : ¬(TotallySeparatedSpace (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factYN26IWVV2QC6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogicYFONIEFLNX4A _ _ _ factBIJD2AMUY76T factYBU4KANT6TQC (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spTISF2Q6AQTMF)) (h2 := h2))
private theorem fact5M5SZL7PRFXZ : ¬(DiscreteTopology (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact3BM3AOZQWMRP : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogicLWJE4IVQAAPA _ _ _ factBIJD2AMUY76T fact5M5SZL7PRFXZ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTISF2Q6AQTMF)) (h2 := h2))
private theorem factIK36SYZI7TKV : ¬(Countable (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factEEO7UPNIHAN2 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact3DA4ENCXZIEE : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spTISF2Q6AQTMF)) :=
  propLogicHXGCY2TARWSJ _ _ _ factFERXYKAG6KNE factIK36SYZI7TKV (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (spTISF2Q6AQTMF)))
private theorem factMAM7XFRIACTQ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spTISF2Q6AQTMF)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem factRVCRAGURUHFB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factPEQOZQIGZRWU : SecondCountableTopology (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factQPQ4FORIZAMK Shared00.factSUC74I3AR5ZB («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factSVDF3RJEVIHI : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTISF2Q6AQTMF)) :=
  propLogicNDFIW4KYMVYV _ _ _ factPEQOZQIGZRWU factOUKBKPF75XV3 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spTISF2Q6AQTMF)))
private theorem fact4TR4P7TGO226 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTISF2Q6AQTMF)) :=
  propLogicHSOW4744KAQM _ _ factXVJTTYFQX6CJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTISF2Q6AQTMF)))
private theorem factIP5QSUY3NJWH : T1Space (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factZOR4BNRAW66J Shared00.factA7O262FVSGHC («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factVBNLMZIFUQNK : T2Space (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factMKBUQYRUGJAX Shared00.factWHHTYFLZWBOH («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factU2VXPLG37G3G : CompactSpace (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJ3UC2RHH7UXC Shared00.factOXEHIDFOABD2 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factBQFPC7AUSRWI : TopologicalSpace.MetrizableSpace (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factBNF5MKGZRWIZ Shared00.factJHXSLHNNIFEL («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factNYPNIO4GIVAG : ¬(Finite (spTISF2Q6AQTMF)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact2IOOJEUPYSBF : T0Space (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factID4V6FQ3TMB4 Shared00.fact7GFDSKSVWJPT («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem fact3LACAUIFMPOP : ¬(TopologyByExample.RigidSpace (spEKD2DANQLTTC)) :=
  propLogic65OWCPMFE6TS _ _ factOS7L3X7YFBZM («conditional_rule.open-extension-rigid» (X := (spTISF2Q6AQTMF)))
private theorem factUSWFWBI4S5UZ : TopologyByExample.FiniteHomeomorphismGroup (spEKD2DANQLTTC) :=
  propLogicKYWSBY647C7G _ _ factPXXXKTAIUB3K («conditional_rule.open-extension-finite-homeo» (X := (spTISF2Q6AQTMF)))
private theorem fact42DBXTWDN7YM : TopologyByExample.CountableHomeomorphismGroup (spEKD2DANQLTTC) :=
  propLogicKYWSBY647C7G _ _ factFERXYKAG6KNE («conditional_rule.open-extension-countable-homeo» (X := (spTISF2Q6AQTMF)))
private theorem factQ7PCS7BTVZJ3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spEKD2DANQLTTC)) :=
  propLogic65OWCPMFE6TS _ _ factHCARQVU5ML5V («conditional_rule.open-extension-abelian-homeo» (X := (spTISF2Q6AQTMF)))
private theorem fact7N3U7LOAYVO5 : TopologyByExample.TorsionHomeomorphismGroup (spEKD2DANQLTTC) :=
  propLogicKYWSBY647C7G _ _ factMSDOGJ3Y5RBH («conditional_rule.open-extension-torsion-homeo» (X := (spTISF2Q6AQTMF)))
private theorem factAPKHXVDRX62M : TopologyByExample.CompactOpenHomeoGroup (spEKD2DANQLTTC) :=
  propLogicKYWSBY647C7G _ _ factL4VLXUQAUJ62 («conditional_rule.open-extension-compact-open-homeo-group» (X := (spTISF2Q6AQTMF)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVMJ4PWWPFNMF : Nonempty (spTISF2Q6AQTMF) := by
  have h165 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  let : Nonempty TopologyByExample.RigidDendrite := h165
  have h164 : Nonempty (spTISF2Q6AQTMF) := inferInstance
  exact h164
private theorem factYYWMPK5EFYDC : ¬(TopologyByExample.HomogeneousSpace (spEKD2DANQLTTC)) :=
  have _h166 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (spTISF2Q6AQTMF)))
private theorem factLXSWWTVV6HP2 : T0Space (spEKD2DANQLTTC) :=
  propLogicKYWSBY647C7G _ _ fact2IOOJEUPYSBF («conditional_rule.open-extension-t0» (X := (spTISF2Q6AQTMF)))
private theorem factQRTBN5VFD4DF : ¬(T1Space (spEKD2DANQLTTC)) :=
  have _h172 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (spTISF2Q6AQTMF)))
private theorem factG3YMRDREAFZL : ¬(TopologyByExample.BihomogeneousSpace (spEKD2DANQLTTC)) :=
  propLogicNXLAYIACK4BU _ _ _ factLXSWWTVV6HP2 factQRTBN5VFD4DF (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spEKD2DANQLTTC)))
private theorem factDW5RQ5XDSHH7 : ¬(T2Space (spEKD2DANQLTTC)) :=
  have _h177 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (spTISF2Q6AQTMF)))
private theorem fact3RV464NM522B : ¬(PreirreducibleSpace (spTISF2Q6AQTMF)) :=
  have _h181 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h182 : Nonempty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factB7MM6BM43ZDX : ¬(PreirreducibleSpace (spEKD2DANQLTTC)) :=
  propLogic65OWCPMFE6TS _ _ fact3RV464NM522B («conditional_rule.open-extension-hyperconnected» (X := (spTISF2Q6AQTMF)))
private theorem factHJH7IIFFDQLZ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spEKD2DANQLTTC)) :=
  propLogicMOXRQAPASZVF _ _ _ factDW5RQ5XDSHH7 factB7MM6BM43ZDX (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spEKD2DANQLTTC)) (h2 := h2))
private theorem factQA55C5YDS32U : ¬(TopologyByExample.UniquelyHomogeneousSpace (spEKD2DANQLTTC)) :=
  propLogicBTI3WTX5LYSO _ _ factYYWMPK5EFYDC (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spEKD2DANQLTTC)))
private theorem factFYQ66YTR3A3P : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spEKD2DANQLTTC)) :=
  propLogic65OWCPMFE6TS _ _ fact3DA4ENCXZIEE («conditional_rule.open-extension-finitely-many-orbits» (X := (spTISF2Q6AQTMF)))
private theorem fact6E3LAQWBCWFB : ¬(TopologyByExample.OpenOrbitsSpace (spEKD2DANQLTTC)) :=
  have _h191 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (spTISF2Q6AQTMF)))
private theorem factGSPNBHIQ24F5 : TopologyByExample.HomeomorphismFixedPointProperty (spEKD2DANQLTTC) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (spTISF2Q6AQTMF)))
private theorem fact7Z2XWXPZ6ZUA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spEKD2DANQLTTC)) :=
  propLogicBTI3WTX5LYSO _ _ fact6E3LAQWBCWFB (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spEKD2DANQLTTC)))
private theorem factYUJMPI5Q6U6J : TopologicalSpace.SeparableSpace (spTISF2Q6AQTMF) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factKUXIFN5RZK33 Shared00.factOWAGXQLRBYW5 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))
private theorem factH2K7YV7Z5IUB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spEKD2DANQLTTC)) :=
  have _h200 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicQA3ETDHLA3MO _ _ factYUJMPI5Q6U6J («conditional_rule.open-extension-not-cdh» (X := (spTISF2Q6AQTMF)))
private theorem factDYZGIVITL325 : ¬(CompletelyRegularSpace (spEKD2DANQLTTC)) :=
  have _h204 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (spTISF2Q6AQTMF)))
private theorem factBJTFE5KFKVKB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEKD2DANQLTTC)) :=
  propLogicHSOW4744KAQM _ _ factDYZGIVITL325 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spEKD2DANQLTTC)))
private theorem fact2LGB6WJRZAGL : CompactSpace (spEKD2DANQLTTC) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spTISF2Q6AQTMF)))
private theorem fact5MGQPG2JH4PR : PreconnectedSpace (spEKD2DANQLTTC) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (spTISF2Q6AQTMF)))
private theorem fact6J2IQVWS3ER2 : ¬(TopologicalSpace.MetrizableSpace (spEKD2DANQLTTC)) :=
  have _h212 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (spTISF2Q6AQTMF)))
private theorem factDKMGLIM2UHHZ : ¬(DiscreteTopology (spEKD2DANQLTTC)) :=
  have _h215 : Nonempty (spTISF2Q6AQTMF) := conditionVMJ4PWWPFNMF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (spTISF2Q6AQTMF)))
private theorem factL33IMCY4BOKY : ¬(Finite (spEKD2DANQLTTC)) :=
  propLogic65OWCPMFE6TS _ _ factNYPNIO4GIVAG («conditional_rule.open-extension-finite» (X := (spTISF2Q6AQTMF)))
private theorem factSWLZUM3YVLJA : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.factG3SJC4XOMEJJ Shared00.factDT3LUYZLND3I (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factIJHJPDBAICYW : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factSWLZUM3YVLJA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factZQ4WDRIH7PZR : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ Shared00.factXKGAJDMB4VGW Shared00.fact2MTBVXYC5KBK Shared00.factKQ7V5K6DEPVM (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factE55CBRFPXRXE : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factSWLZUM3YVLJA (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factSPRIZRZZBXM5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factTF26X47AWI3S Shared00.factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factLUQVIGMZRGXP : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44WLQOWT3VQE : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := by
  have h232 : (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI))
  have h230 : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) factLUQVIGMZRGXP h232
  exact h230
private theorem factWSSBDXQ625SB : ¬(TopologyByExample.BiconnectedSpace (spRBOO3Y52MHSI)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIQYUVSLGCG6A : ¬(Subsingleton (spRBOO3Y52MHSI)) := by
  have h235 : (Subsingleton (spRBOO3Y52MHSI)) → (TopologyByExample.BiconnectedSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : Subsingleton (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (spRBOO3Y52MHSI))
  have h233 : ¬(Subsingleton (spRBOO3Y52MHSI)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (spRBOO3Y52MHSI)) (Subsingleton (spRBOO3Y52MHSI)) factWSSBDXQ625SB h235
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP2X7L3LGB24Q : ¬(TopologyByExample.RigidSpace (spRBOO3Y52MHSI)) := by
  have h236 : (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.RigidSpace (spRBOO3Y52MHSI)) → (Subsingleton (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.RigidSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (spRBOO3Y52MHSI))
  have h229 : ¬(TopologyByExample.RigidSpace (spRBOO3Y52MHSI)) := propLogicZZGHTQPGM6GV (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) (TopologyByExample.RigidSpace (spRBOO3Y52MHSI)) (Subsingleton (spRBOO3Y52MHSI)) fact44WLQOWT3VQE factIQYUVSLGCG6A h236
  exact h229
private theorem factG64KSS3WFMHO : ¬(Finite (spRBOO3Y52MHSI)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTYP6VPEA6KK7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)) := by
  have h239 : (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h237 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)) := propLogic7P4VMALEVM6E (Finite (spRBOO3Y52MHSI)) (TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)) (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) fact44WLQOWT3VQE factG64KSS3WFMHO h239
  exact h237
private theorem factTWXFUW5BJOLW : Countable (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5TUO47PZOMUM : TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI) := by
  have h242 : (Countable (spRBOO3Y52MHSI)) → (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : Countable (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI))
  have h240 : TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI) := propLogicB6XQEAJICZUX (Countable (spRBOO3Y52MHSI)) (TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI)) (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) factTWXFUW5BJOLW factLUQVIGMZRGXP h242
  exact h240
private theorem factF4SILRD7J527 : TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI) :=
  have h244 : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a := TopologyByExample.Spaces.Incidence.ternary_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_abelian := h244
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact5XCBUOO7H62X : TopologyByExample.TorsionHomeomorphismGroup (spRBOO3Y52MHSI) :=
  have h246 : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.ternary_torsion
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_torsion := h246
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact3ABDHPXW6I3Y : TopologyByExample.CompactOpenHomeoGroup (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem factHN3WEAF7R4N2 : ¬(TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI)) :=
  have h249 : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x := TopologyByExample.Spaces.Incidence.ternary_nonbool
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_nonboolean := h249
    exact (TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXF5KCNYXGEBG : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRBOO3Y52MHSI)) := by
  have h251 : (TopologyByExample.StronglyTwoHomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI))
  have h250 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRBOO3Y52MHSI)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI)) (TopologyByExample.StronglyTwoHomogeneousSpace (spRBOO3Y52MHSI)) factHN3WEAF7R4N2 h251
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS44S6RCQCGIU : TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI) := by
  have h253 : (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI))
  have h252 : TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI)) (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) fact44WLQOWT3VQE h253
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBM6KYH62NJ3Y : TopologyByExample.OpenOrbitsSpace (spRBOO3Y52MHSI) := by
  have h255 : (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.OpenOrbitsSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spRBOO3Y52MHSI))
  have h254 : TopologyByExample.OpenOrbitsSpace (spRBOO3Y52MHSI) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (spRBOO3Y52MHSI)) (TopologyByExample.OpenOrbitsSpace (spRBOO3Y52MHSI)) fact44WLQOWT3VQE h255
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLTITTV3AFQ3E : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRBOO3Y52MHSI)) := by
  have h257 : (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.HomeomorphismFixedPointProperty (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h256 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRBOO3Y52MHSI)) := propLogic7P4VMALEVM6E (Finite (spRBOO3Y52MHSI)) (TopologyByExample.HomeomorphismFixedPointProperty (spRBOO3Y52MHSI)) (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) factLUQVIGMZRGXP factG64KSS3WFMHO h257
  exact h256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJJA2RCELJ5U3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRBOO3Y52MHSI)) := by
  have h259 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spRBOO3Y52MHSI)) → (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h258 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRBOO3Y52MHSI)) := propLogic4UB2S7LKD7V7 (Finite (spRBOO3Y52MHSI)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spRBOO3Y52MHSI)) (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) factLUQVIGMZRGXP factG64KSS3WFMHO h259
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBVF2BDZIHWGG : ¬(DiscreteTopology (spRBOO3Y52MHSI)) := by
  have h262 : (DiscreteTopology (spRBOO3Y52MHSI)) → (TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : DiscreteTopology (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h261 : ¬(DiscreteTopology (spRBOO3Y52MHSI)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI)) (DiscreteTopology (spRBOO3Y52MHSI)) (Finite (spRBOO3Y52MHSI)) factF4SILRD7J527 factG64KSS3WFMHO h262
  exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55QFVAY7UQLL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRBOO3Y52MHSI)) := by
  have h263 : (Countable (spRBOO3Y52MHSI)) → (¬(DiscreteTopology (spRBOO3Y52MHSI))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : Countable (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRBOO3Y52MHSI)))
  have h260 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRBOO3Y52MHSI)) := propLogicIILMPSK7RW6E (Countable (spRBOO3Y52MHSI)) (TopologyByExample.CountableDenseHomogeneousSpace (spRBOO3Y52MHSI)) (DiscreteTopology (spRBOO3Y52MHSI)) factTWXFUW5BJOLW factBVF2BDZIHWGG h263
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWT544TK4RMUC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRBOO3Y52MHSI)) := by
  have h265 : (TopologyByExample.AdmitsTopologicalGroupStructure (spRBOO3Y52MHSI)) → (TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI))
  have h264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRBOO3Y52MHSI)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spRBOO3Y52MHSI)) (TopologyByExample.BihomogeneousSpace (spRBOO3Y52MHSI)) factHN3WEAF7R4N2 h265
  exact h264
private theorem factATFBRQJBFCUT : T1Space (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
private theorem fact73VRYLJHX3OR : TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWWNIJ764IWTD : ¬(TopologyByExample.KCSpace (spRBOO3Y52MHSI)) := by
  have h270 : (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) → (TopologyByExample.KCSpace (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.KCSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h268 : ¬(TopologyByExample.KCSpace (spRBOO3Y52MHSI)) := propLogic7P4VMALEVM6E (Finite (spRBOO3Y52MHSI)) (TopologyByExample.KCSpace (spRBOO3Y52MHSI)) (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) fact73VRYLJHX3OR factG64KSS3WFMHO h270
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ4R7NBXWV6ZZ : ¬(T2Space (spRBOO3Y52MHSI)) := by
  have h271 : (T2Space (spRBOO3Y52MHSI)) → (TopologyByExample.KCSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : T2Space (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (spRBOO3Y52MHSI))
  have h267 : ¬(T2Space (spRBOO3Y52MHSI)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (spRBOO3Y52MHSI)) (T2Space (spRBOO3Y52MHSI)) factWWNIJ764IWTD h271
  exact h267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR4T2Q77AEV2V : CompactSpace (spRBOO3Y52MHSI) := by
  have h273 : (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) → (CompactSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (spRBOO3Y52MHSI))
  have h272 : CompactSpace (spRBOO3Y52MHSI) := propLogicOVQ5B3QYRHE2 (CompactSpace (spRBOO3Y52MHSI)) (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) fact73VRYLJHX3OR h273
  exact h272
private theorem fact5WVFMPTEIPVN : PreirreducibleSpace (spRBOO3Y52MHSI) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHWL5OH4ZXTSF : TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI) := by
  have h277 : (PreirreducibleSpace (spRBOO3Y52MHSI)) → (TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : PreirreducibleSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI))
  have h275 : TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spRBOO3Y52MHSI)) (TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI)) fact5WVFMPTEIPVN h277
  exact h275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZSKP2VENLHC6 : PreconnectedSpace (spRBOO3Y52MHSI) := by
  have h278 : (TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI)) → (PreconnectedSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spRBOO3Y52MHSI))
  have h274 : PreconnectedSpace (spRBOO3Y52MHSI) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spRBOO3Y52MHSI)) (TopologyByExample.StronglyConnectedSpace (spRBOO3Y52MHSI)) factHWL5OH4ZXTSF h278
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2QHQVCH65X4C : ¬(TopologicalSpace.MetrizableSpace (spRBOO3Y52MHSI)) := by
  have h280 : (CompactSpace (spRBOO3Y52MHSI)) → (TopologicalSpace.MetrizableSpace (spRBOO3Y52MHSI)) → (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) → (DiscreteTopology (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2 h3
    let : CompactSpace (spRBOO3Y52MHSI) := h1
    let : TopologicalSpace.MetrizableSpace (spRBOO3Y52MHSI) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spRBOO3Y52MHSI))
  have h279 : ¬(TopologicalSpace.MetrizableSpace (spRBOO3Y52MHSI)) := propLogicIKPKEEQQCJIO (CompactSpace (spRBOO3Y52MHSI)) (DiscreteTopology (spRBOO3Y52MHSI)) (TopologicalSpace.MetrizableSpace (spRBOO3Y52MHSI)) (TopologyByExample.UniquelyHomogeneousSpace (spRBOO3Y52MHSI)) factR4T2Q77AEV2V factLUQVIGMZRGXP factBVF2BDZIHWGG h280
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFWVCF6X7DYQC : T0Space (spRBOO3Y52MHSI) := by
  have h282 : (T1Space (spRBOO3Y52MHSI)) → (T0Space (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : T1Space (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spRBOO3Y52MHSI))
  have h281 : T0Space (spRBOO3Y52MHSI) := propLogicOVQ5B3QYRHE2 (T0Space (spRBOO3Y52MHSI)) (T1Space (spRBOO3Y52MHSI)) factATFBRQJBFCUT h282
  exact h281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5WZTZFZ2VMMT : Nontrivial TopologyByExample.SorgenfreyLine := by
  have h285 : Nontrivial TopologyByExample.SorgenfreyLine := inferInstance
  exact h285
private theorem factU4YWIMIMV6N3 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h286 : Nontrivial TopologyByExample.SorgenfreyLine := condition5WZTZFZ2VMMT
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factNUKEHTTA7LDH : ¬(TopologyByExample.RigidSpace (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factU4YWIMIMV6N3 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factT6H77KTRQCSQ : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h292 : Nontrivial TopologyByExample.SorgenfreyLine := condition5WZTZFZ2VMMT
  propLogicUPTMO4QO3ZH6 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factA3HOTAALF25K : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicBTI3WTX5LYSO _ _ factT6H77KTRQCSQ (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factKHDRYUZI7GFN : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factA3HOTAALF25K («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factA2OFRZTZ22CJ : ¬(TopologyByExample.CountableHomeomorphismGroup (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factT6H77KTRQCSQ («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factCIZI322N7R6K : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h300 : Nontrivial TopologyByExample.SorgenfreyLine := condition5WZTZFZ2VMMT
  propLogicK6Q4DY2NJH63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factQUSDWXUDJYY3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factCIZI322N7R6K («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factZ2E4HMQ66R5C : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h305 : Nontrivial TopologyByExample.SorgenfreyLine := condition5WZTZFZ2VMMT
  propLogicFX5GQOJ22DN7 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factQE3K3SJWLFDK : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factZ2E4HMQ66R5C («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factWRDK3C53F7QP : T2Space TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instT2Space
private theorem factLHBVY5CL6KUC : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
private theorem factDBIELIZLAPKL : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.homogeneousSpace
private theorem factFABSJOV366FL : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine := TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAHNBGEPGLR5E : Nonempty TopologyByExample.SorgenfreyLine := by
  have h311 : Nonempty TopologyByExample.SorgenfreyLine := inferInstance
  exact h311
private theorem factYRCLVUZGKDZG : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SorgenfreyLine) :=
  have _h312 : Nonempty TopologyByExample.SorgenfreyLine := conditionAHNBGEPGLR5E
  propLogicOXFEYNOTWVKS _ _ _ _ _ factWRDK3C53F7QP factLHBVY5CL6KUC factDBIELIZLAPKL factFABSJOV366FL (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factGVJI5THUGFTT : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicT7T5LXDE5WUS _ _ _ factWRDK3C53F7QP factYRCLVUZGKDZG («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factOHZT7D6NZ5QE : ¬(TopologyByExample.CompactOpenHomeoGroup (spCKIXOA6DRGUY)) :=
  propLogicJTINVRQPEKBV _ _ _ factGVJI5THUGFTT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factUWBCMCZ7ZZJF : T1Space TopologyByExample.SorgenfreyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factWRDK3C53F7QP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact4ETNF6PM4UBD : T0Space TopologyByExample.SorgenfreyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factUWBCMCZ7ZZJF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact2FJYI42PUTK4 : TotallySeparatedSpace TopologyByExample.SorgenfreyLine :=
  propLogicILAKSUV5ZV37 _ _ _ factLHBVY5CL6KUC fact4ETNF6PM4UBD (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factVHVO4SKTXU64 : TotallyDisconnectedSpace TopologyByExample.SorgenfreyLine :=
  propLogicOVQ5B3QYRHE2 _ _ fact2FJYI42PUTK4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact5IY7PRVBTUF6 : TotallyDisconnectedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ factVHVO4SKTXU64 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJDDZ57JK5DCQ : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h328 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h328
private theorem factDH3UIF5C7GLW : ¬(TopologyByExample.HomogeneousSpace (spCKIXOA6DRGUY)) :=
  have _h327 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h329 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factOWQD2UW4V7ER fact5IY7PRVBTUF6 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factZVX3M3PYGCQE : ¬(TopologyByExample.BihomogeneousSpace (spCKIXOA6DRGUY)) :=
  propLogicHSOW4744KAQM _ _ factDH3UIF5C7GLW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCKIXOA6DRGUY)))
private theorem factGORZHYRIAXQ5 : ¬(PreconnectedSpace (spCKIXOA6DRGUY)) :=
  have _h335 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h336 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact2LLVDOIDTZJV : ¬(TotallySeparatedSpace (spCKIXOA6DRGUY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact6FVR3JO2YVHQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCKIXOA6DRGUY)) :=
  propLogicYFONIEFLNX4A _ _ _ factGORZHYRIAXQ5 fact2LLVDOIDTZJV (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spCKIXOA6DRGUY)) (h2 := h2))
private theorem fact56TWKPCPTV2M : ¬(∃ o : LinearOrder TopologyByExample.SorgenfreyLine, @OrderTopology TopologyByExample.SorgenfreyLine _ o.toPreorder) := TopologyByExample.SatV1.sorgenfreyLine_not_linearlyOrderable
private theorem factXCFO4HLKWCIS : ¬(DiscreteTopology TopologyByExample.SorgenfreyLine) :=
  propLogicHSOW4744KAQM _ _ fact56TWKPCPTV2M (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factYHZKSR6J5V77 : ¬(Subsingleton TopologyByExample.SorgenfreyLine) :=
  propLogicBTI3WTX5LYSO _ _ factXCFO4HLKWCIS (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factY567QLXBZFZX : ¬(DiscreteTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicQVVFWS6YJUX6 _ _ factYHZKSR6J5V77 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factC6N3TKFTZPVU : ¬(DiscreteTopology (spCKIXOA6DRGUY)) :=
  propLogicFV2LFWBCLOWO _ _ _ factY567QLXBZFZX («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact74SRPDSEWXTK : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCKIXOA6DRGUY)) :=
  propLogicLWJE4IVQAAPA _ _ _ factGORZHYRIAXQ5 factC6N3TKFTZPVU (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCKIXOA6DRGUY)) (h2 := h2))
private theorem fact4VJNM6KRI2I6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spCKIXOA6DRGUY)) :=
  have _h352 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h353 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicNBBD4STOB2LB _ _ _ _ Shared00.factOWQD2UW4V7ER fact5IY7PRVBTUF6 Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact5WDX3P5ZH5RO : ¬(TopologyByExample.OpenOrbitsSpace (spCKIXOA6DRGUY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact4F45Z6JOVT4I : TopologyByExample.HomeomorphismFixedPointProperty (spCKIXOA6DRGUY) :=
  have _h358 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h359 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicV6SBFFCWOE6F _ _ _ _ Shared00.factOWQD2UW4V7ER fact5IY7PRVBTUF6 Shared00.factTF26X47AWI3S («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact5C326FRNXYVB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spCKIXOA6DRGUY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factI65GG4PPWKTC : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instSeparableSpace
private theorem factJ2UCFGB3UB6L : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ factI65GG4PPWKTC («conditional_rule.countable-power-separable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact4W3TT6RI7PGL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCKIXOA6DRGUY)) :=
  have _h366 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h367 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared00.fact3NJMOD33LRSJ factJ2UCFGB3UB6L Shared00.factOWQD2UW4V7ER fact5IY7PRVBTUF6 Shared00.factIOEO3TVNVT5J («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factEK5CTVKSRUD7 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6OSGFLG2CAUJ : FirstCountableTopology TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instFirstCountableTopology
private theorem fact3K4AKI2KW7QN : FirstCountableTopology (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ fact6OSGFLG2CAUJ («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact7DHF4C5G4VFR : FirstCountableTopology (spCKIXOA6DRGUY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factEK5CTVKSRUD7 fact3K4AKI2KW7QN («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factOI4G3BFLPZJJ : T0Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ fact4ETNF6PM4UBD («conditional_rule.countable-power-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factPMFBENW4VOQZ : T0Space (spCKIXOA6DRGUY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2MTBVXYC5KBK factOI4G3BFLPZJJ («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factZZAEHUX2MHUB : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology
private theorem factXM7MVN3ACOKD : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SorgenfreyLine) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factI65GG4PPWKTC factZZAEHUX2MHUB (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factZ2SSR2ACZPMK : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicNKU4AAMQSKQG _ _ factXM7MVN3ACOKD («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact4EFLC23I7MTS : ¬(TopologicalSpace.MetrizableSpace (spCKIXOA6DRGUY)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZ2SSR2ACZPMK («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factZSGUBUTFDS6V : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCKIXOA6DRGUY)) :=
  propLogicYIQJGPURAYZR _ _ _ _ fact7DHF4C5G4VFR factPMFBENW4VOQZ fact4EFLC23I7MTS (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (spCKIXOA6DRGUY)))
private theorem fact5MEEODHRS2HC : T1Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ factUWBCMCZ7ZZJF («conditional_rule.countable-power-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factPKW4CS3NFD36 : T1Space (spCKIXOA6DRGUY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUQ752RRYFBVT fact5MEEODHRS2HC («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factXXPEJIU7YOF6 : T2Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ factWRDK3C53F7QP («conditional_rule.countable-power-t2» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factCEXFBOS35YN3 : T2Space (spCKIXOA6DRGUY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGA2W32FWTYA4 factXXPEJIU7YOF6 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factXTGDSUOTFYOZ : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
private theorem fact5DSMAC655NPX : ¬(CompactSpace TopologyByExample.SorgenfreyLine) :=
  propLogicHSOW4744KAQM _ _ factXTGDSUOTFYOZ (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factP7ES3MCLV6CG : ¬(CompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicNKU4AAMQSKQG _ _ fact5DSMAC655NPX («conditional_rule.countable-power-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factQCUAU5GOZCAC : ¬(CompactSpace (spCKIXOA6DRGUY)) :=
  propLogicFV2LFWBCLOWO _ _ _ factP7ES3MCLV6CG («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factKP7DIX4IMZLU : ¬(SecondCountableTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicNKU4AAMQSKQG _ _ factZZAEHUX2MHUB («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factVPAOUX6222PR : ¬(Finite (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogicHSOW4744KAQM _ _ factKP7DIX4IMZLU (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factGUAYMSGQSSDV : ¬(Finite (spCKIXOA6DRGUY)) :=
  propLogicFV2LFWBCLOWO _ _ _ factVPAOUX6222PR («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact4QMMR7WPLMEP : ¬(TopologyByExample.RigidSpace (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factNTPUEGETWYQO : ¬(TopologyByExample.FiniteHomeomorphismGroup (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factL6MX2DKBVM77 : ¬(TopologyByExample.CountableHomeomorphismGroup (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factBH45BQUEL2CZ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factP7PGCTSCPJ3A : ¬(TopologyByExample.TorsionHomeomorphismGroup (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factTHU2FZ65Z7NP : ¬(TopologyByExample.CompactOpenHomeoGroup (spWYQA4ZYX2JTM)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factVWDYNQRAHAZV : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogicVXPYTCAQVOBL _ _ _ Shared00.fact3K75A7Z5AE6E Shared00.factKREAG4TBOH5B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
private theorem factSCBOPAHTGHNP : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factVWDYNQRAHAZV («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLMFMKNSDCFTR : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h425 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h425
private theorem factOCW7T6LPDBX2 : ¬(TopologyByExample.HomogeneousSpace (spWYQA4ZYX2JTM)) :=
  have _h424 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h426 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factOWQD2UW4V7ER factSCBOPAHTGHNP («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact4VPK65E3BEQE : ¬(TopologyByExample.BihomogeneousSpace (spWYQA4ZYX2JTM)) :=
  propLogicHSOW4744KAQM _ _ factOCW7T6LPDBX2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWYQA4ZYX2JTM)))
private theorem factRJ5OVQU7KE2X : ¬(PreconnectedSpace (spWYQA4ZYX2JTM)) :=
  have _h432 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h433 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factWID7VXOBHVMF : ¬(TotallySeparatedSpace (spWYQA4ZYX2JTM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factEPBEE7SWHOAF : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spWYQA4ZYX2JTM)) :=
  propLogicYFONIEFLNX4A _ _ _ factRJ5OVQU7KE2X factWID7VXOBHVMF (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spWYQA4ZYX2JTM)) (h2 := h2))
private theorem factIM3LSCPG76EH : ¬(DiscreteTopology (spWYQA4ZYX2JTM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factANVLJTC5CSPE : ¬(TopologyByExample.UniquelyHomogeneousSpace (spWYQA4ZYX2JTM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factRJ5OVQU7KE2X factIM3LSCPG76EH (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spWYQA4ZYX2JTM)) (h2 := h2))
private theorem fact25KOKCRSIJ54 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spWYQA4ZYX2JTM)) :=
  have _h443 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h444 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogicNBBD4STOB2LB _ _ _ _ Shared00.factOWQD2UW4V7ER factSCBOPAHTGHNP Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factEDYMKTTHYDZ7 : ¬(TopologyByExample.OpenOrbitsSpace (spWYQA4ZYX2JTM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factHDHTOJIF3VMQ : TopologyByExample.HomeomorphismFixedPointProperty (spWYQA4ZYX2JTM) :=
  have _h449 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h450 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogicV6SBFFCWOE6F _ _ _ _ Shared00.factOWQD2UW4V7ER factSCBOPAHTGHNP Shared00.factTF26X47AWI3S («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factP7OG7YEKTBZW : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spWYQA4ZYX2JTM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factHJEQ3GS4BL6H : ¬(TopologicalSpace.SeparableSpace (spWYQA4ZYX2JTM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFIKQ2BBQSTRE («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact4VZJYU2K5ENT : TopologyByExample.CountableDenseHomogeneousSpace (spWYQA4ZYX2JTM) :=
  propLogicCMPIRBUYC3IY _ _ factHJEQ3GS4BL6H (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spWYQA4ZYX2JTM)) (h1 := h1))
private theorem factTCAJQECD7CTT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWYQA4ZYX2JTM)) :=
  propLogicHSOW4744KAQM _ _ fact4VPK65E3BEQE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWYQA4ZYX2JTM)))
private theorem factXC5WQGV5LCDT : T1Space (spWYQA4ZYX2JTM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUQ752RRYFBVT Shared00.factZRHZEX2EPO5S («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factQGBRLBD76SD7 : T2Space (spWYQA4ZYX2JTM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGA2W32FWTYA4 Shared00.factTDS56W6IHSKK («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factOPHRT3FF4UXO : ¬(CompactSpace (spWYQA4ZYX2JTM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factHGCFS6ROCGXN : TopologicalSpace.MetrizableSpace (spWYQA4ZYX2JTM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factS64TRGGBJP6S Shared00.factVFHU6BQV4GG2 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factBOJLT6RC7H2A : ¬(Finite (spWYQA4ZYX2JTM)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factPX5TTR5JE5LR : T0Space (spWYQA4ZYX2JTM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2MTBVXYC5KBK Shared00.factFBQU5KX725OI («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factIB6FDUGZSLAJ : ¬(TopologyByExample.RigidSpace (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factWV5UWRCFXCFE : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factNFII5HW3S7TU : ¬(TopologyByExample.CountableHomeomorphismGroup (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factVTJ6UA2BTWOZ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factYSPNOZNMIZQW : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factF3LH62XZWZL3 : ¬(TopologyByExample.CompactOpenHomeoGroup (spZYIVFWA2ZNBP)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem factCZTIVE3B7QKK : PreconnectedSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KEQ3QSRHBQB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem factZHB2DQG2G6I7 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicCKJA4JJI635J _ _ _ factJQVBATZEF2AA factCZTIVE3B7QKK («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionS476KLJ7FB2V : Nontrivial (OnePoint TopologyByExample.LongRay) := by
  have h489 : Nontrivial (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h489
private theorem fact5WC7LXKQ66MH : ¬(TopologyByExample.HomogeneousSpace (spZYIVFWA2ZNBP)) :=
  have _h490 : Nontrivial (OnePoint TopologyByExample.LongRay) := conditionS476KLJ7FB2V
  have _h491 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factZHB2DQG2G6I7 factSCBOPAHTGHNP («conditional_rule.sum-connected-td-symmetry» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factTZV32U4CCGYA : ¬(TopologyByExample.BihomogeneousSpace (spZYIVFWA2ZNBP)) :=
  propLogicHSOW4744KAQM _ _ fact5WC7LXKQ66MH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZYIVFWA2ZNBP)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionZOPIUTNM3S56 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h497 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h497
private theorem factD6AKO5LF4FUY : ¬(PreconnectedSpace (spZYIVFWA2ZNBP)) :=
  have _h498 : Nonempty (OnePoint TopologyByExample.LongRay) := conditionZOPIUTNM3S56
  have _h499 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact3BBQYQCNK5UU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet
private theorem factU2UDLFSHCFBM : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ fact3BBQYQCNK5UU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LongRay)))
private theorem factFL6TKZF3OKJL : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factU2UDLFSHCFBM (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem factBLJNHASZAE7R : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factFL6TKZF3OKJL («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
private theorem factEWZPYGOUO7MA : ¬(TotallySeparatedSpace (spZYIVFWA2ZNBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBLJNHASZAE7R («conditional_rule.sum-totally-separated» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factRLD3E6WF7W5B : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZYIVFWA2ZNBP)) :=
  propLogicYFONIEFLNX4A _ _ _ factD6AKO5LF4FUY factEWZPYGOUO7MA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spZYIVFWA2ZNBP)) (h2 := h2))
private theorem factPSIEMU6NUBQE : ¬(DiscreteTopology (spZYIVFWA2ZNBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factK2XPOPQ6LBIL : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZYIVFWA2ZNBP)) :=
  propLogicLWJE4IVQAAPA _ _ _ factD6AKO5LF4FUY factPSIEMU6NUBQE (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZYIVFWA2ZNBP)) (h2 := h2))
private theorem factZOO6REFQ6C6H : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.LongRay := TopologyByExample.LongRay.finitelyManyOrbits
private theorem fact5HFOUCRKHDLZ : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicOVQ5B3QYRHE2 _ _ factZOO6REFQ6C6H (fun _ ↦ «conditional_rule.one-point-compactification-finitely-many-orbits» (X := (TopologyByExample.LongRay)))
private theorem factAF326D37IORE : TopologyByExample.FinitelyManyOrbitsSpace (spZYIVFWA2ZNBP) :=
  propLogicNA4FZDH3CX7X _ _ _ fact5HFOUCRKHDLZ Shared00.factQSF6EYBNHR3I (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact2ML4HJ65INST : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h523 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h522 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h523
    exact h522
private theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem factO745ZXOQYUYZ : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
private theorem factMK7XYA5PJ7D2 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogicHSOW4744KAQM _ _ factO745ZXOQYUYZ (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
private theorem factPPS7SH5E7QP6 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogicTEVUGE4BC52B _ _ _ factU54EA26I3X4O factMK7XYA5PJ7D2 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem factXN7EPT7Y6XYB : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicSJ4NAQP7XWYP _ _ _ _ fact2ML4HJ65INST factPPS7SH5E7QP6 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem factDGXBWSS34SYF : ¬(TopologyByExample.OpenOrbitsSpace (spZYIVFWA2ZNBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXN7EPT7Y6XYB («conditional_rule.sum-open-orbits» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factNJRH437UEVIU : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint TopologyByExample.LongRay) :=
  propLogicGWWI5SP3VHZ6 _ _ _ _ fact2ML4HJ65INST factPPS7SH5E7QP6 («conditional_rule.one-point-compactification-first-countable-orbits» (X := (TopologyByExample.LongRay)))
private theorem factKERSGLR27YLS : TopologyByExample.HomeomorphismFixedPointProperty (spZYIVFWA2ZNBP) :=
  have _h533 : Nontrivial (OnePoint TopologyByExample.LongRay) := conditionS476KLJ7FB2V
  have _h534 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  propLogicV6SBFFCWOE6F _ _ _ _ factZHB2DQG2G6I7 factSCBOPAHTGHNP factNJRH437UEVIU («conditional_rule.sum-ctd-hfpp-left» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factVCFCGTSEP545 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factU54EA26I3X4O («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
private theorem factLH4P4WAFGTI6 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQIJZHSDOWJ73 : Nonempty TopologyByExample.LongRay := by
  have h543 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h543
private theorem factCURLIEGD56D2 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h544 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicBTI3WTX5LYSO _ _ factLH4P4WAFGTI6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
private theorem factCPSYWFOI6W2F : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogicCEAWPNL42FWE _ _ _ fact6KEQ3QSRHBQB factCURLIEGD56D2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
private theorem factZPCIATPID625 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic65OWCPMFE6TS _ _ factCPSYWFOI6W2F («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
private theorem factZBP7OMZVDFSV : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
private theorem factKEJXSNP4VXSZ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic4JQCMZQBWYCV _ _ _ _ _ factVCFCGTSEP545 factZHB2DQG2G6I7 factZPCIATPID625 factZBP7OMZVDFSV (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (h4 := h4))
private theorem factHO5LSLUU5AIJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZYIVFWA2ZNBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKEJXSNP4VXSZ («conditional_rule.sum-strongly-locally-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factAKOY7CP2MEPQ : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem factFTPPCV4USTNE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factAKOY7CP2MEPQ (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem factD2BIZNJ6MR2L : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic65OWCPMFE6TS _ _ factFTPPCV4USTNE («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem factLXNWVZ754VFR : TopologyByExample.CountableDenseHomogeneousSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicCMPIRBUYC3IY _ _ factD2BIZNJ6MR2L (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (h1 := h1))
private theorem factJKAN7IWINEPP : TopologyByExample.CountableDenseHomogeneousSpace (spZYIVFWA2ZNBP) :=
  propLogicNA4FZDH3CX7X _ _ _ factLXNWVZ754VFR Shared00.factRVFYDAIE7BQS (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factOOOGFXKHL6IT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZYIVFWA2ZNBP)) :=
  propLogicHSOW4744KAQM _ _ factTZV32U4CCGYA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZYIVFWA2ZNBP)))
private theorem factZPF4FVPBRGOL : T1Space (spZYIVFWA2ZNBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVCFCGTSEP545 Shared00.factZRHZEX2EPO5S («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factSNY7H6RGHRKR : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem factTIF52HH2IJH4 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogicEKXBWKHCEO2D _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem factCLA4BDF6BPH4 : T2Space (spZYIVFWA2ZNBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTIF52HH2IJH4 Shared00.factTDS56W6IHSKK («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factTMG2U6IPHEHC : ¬(CompactSpace (spZYIVFWA2ZNBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factAOC4K7QARYJW : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem factKICJK23ZT6GI : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factAOC4K7QARYJW («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem factU5FMA6S4SLWL : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factKICJK23ZT6GI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
private theorem factQJRN24M5V6YF : ¬(TopologicalSpace.MetrizableSpace (spZYIVFWA2ZNBP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factU5FMA6S4SLWL («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factDSEYEIOE5ABI : ¬(Finite (spZYIVFWA2ZNBP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem factKXOCPLFND4EQ : T0Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factU54EA26I3X4O (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
private theorem factSVXOU3P36B3C : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factKXOCPLFND4EQ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
private theorem factMYBRHOBYQVVK : T0Space (spZYIVFWA2ZNBP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSVXOU3P36B3C Shared00.factFBQU5KX725OI («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL5S63VDG4DPJ : Nonempty TopologyByExample.ErdosSpace := by
  have h584 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h584
private theorem fact3UF3OCEUQ7N6 : ¬(TopologyByExample.RigidSpace (sp3DFX5VYBHSLJ)) :=
  have _h583 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h585 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact3TNOPO6XCHDI : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3DFX5VYBHSLJ)) :=
  have _h588 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h589 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factMDNNS4KRDLVP : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3DFX5VYBHSLJ)) :=
  have _h592 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h593 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factDWF3E4X76UQB : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3DFX5VYBHSLJ)) :=
  have _h596 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h597 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factEX4ELRP3XFDP : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3DFX5VYBHSLJ)) :=
  have _h600 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h601 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factP3FYJS4EPRDF : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
private theorem factT2QERHATSCMW : T2Space TopologyByExample.ErdosSpace :=
  propLogic2ONNXVYZFURY _ _ factP3FYJS4EPRDF (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem factRISUFKQ7UTIG : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3DFX5VYBHSLJ)) :=
  have _h606 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogic7VBNBZ2AMHZD _ _ _ _ Shared00.factTDS56W6IHSKK factT2QERHATSCMW Shared00.factGGWRXHIC62J2 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factT2RW6SV2M4SW : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
private theorem factLFN6A7ROX3MZ : TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic2ONNXVYZFURY _ _ factT2RW6SV2M4SW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem factCOJRJTU4FT7X : TopologyByExample.HomogeneousSpace TopologyByExample.ErdosSpace :=
  propLogic2ONNXVYZFURY _ _ factLFN6A7ROX3MZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosSpace)))
private theorem factJU7GW5AZTMVG : TopologyByExample.HomogeneousSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact2JNLU6OJMLGD factCOJRJTU4FT7X (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact4FUQZTAPMJE3 : TopologyByExample.BihomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factPJSHMPQU5QP4 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem factSOMDYSHYQK4I : TopologyByExample.BihomogeneousSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4FUQZTAPMJE3 factLFN6A7ROX3MZ (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factRXXWMEZUDT35 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact6PAC22R6QUPK : TotallySeparatedSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRPVJUOGCE5H6 factRXXWMEZUDT35 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factVPRRXWVKNJM3 : TopologyByExample.StronglyTwoHomogeneousSpace (sp3DFX5VYBHSLJ) :=
  propLogicILAKSUV5ZV37 _ _ _ fact6PAC22R6QUPK factJU7GW5AZTMVG (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp3DFX5VYBHSLJ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2K6KRVR2LTCO : Nontrivial (WithDiscreteTopology ℝ) := by
  have h624 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h624
private theorem factP6HQ34ZKV7F4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h625 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogicU7JHYZSAYXI4 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
private theorem factSQ4XB2XIN4QR : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3DFX5VYBHSLJ)) :=
  have _h627 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h628 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.fact2JNLU6OJMLGD factP6HQ34ZKV7F4 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factYCUFRQHBKCN3 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factCOJRJTU4FT7X (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem factISO6H4UKNWIG : TopologyByExample.FinitelyManyOrbitsSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I factYCUFRQHBKCN3 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factVDKOWYIZGTDL : TopologyByExample.OpenOrbitsSpace TopologyByExample.ErdosSpace :=
  propLogic2ONNXVYZFURY _ _ factCOJRJTU4FT7X (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.ErdosSpace)))
private theorem factFL3TIKCHGKRZ : TopologyByExample.OpenOrbitsSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDY2QQQKSG7ZQ factVDKOWYIZGTDL (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factBPCZNEX4LSL4 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3DFX5VYBHSLJ)) :=
  have _h639 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h640 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicAQEP42RROULG _ _ _ Shared00.factDO7UM62I33SA («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factR567MSBRZCFT : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
private theorem factYPZWFQCRYDFG : ¬(ZeroDimensionalSpace (sp3DFX5VYBHSLJ)) :=
  have _h644 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h645 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicEORSNBC7IGRK _ _ _ factR567MSBRZCFT («conditional_rule.product-zero-dimensional» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact4VPTDHKER7HH : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3DFX5VYBHSLJ)) :=
  propLogicPO62FX7M2V75 _ _ _ fact6PAC22R6QUPK factYPZWFQCRYDFG (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-totally-separated-implies-zero-dimensional» (X := (sp3DFX5VYBHSLJ)))
private theorem factFQSWL6N6HS6G : ¬(TopologicalSpace.SeparableSpace (sp3DFX5VYBHSLJ)) :=
  have _h650 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factFIKQ2BBQSTRE («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factMSCNBAIQGUWL : TopologyByExample.CountableDenseHomogeneousSpace (sp3DFX5VYBHSLJ) :=
  propLogicCMPIRBUYC3IY _ _ factFQSWL6N6HS6G (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3DFX5VYBHSLJ)) (h1 := h1))
private theorem factKV7KOGZNCUKD : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → WithDiscreteTopology ℝ) :=
  propLogicDA662PRTXB2T _ _ Shared00.fact3T6EW3ZSVBJ5 («conditional_rule.countable-power-admits-compatible-group» (X := (WithDiscreteTopology ℝ)))
private theorem factBUKDEC2FECPE : TopologyByExample.AdmitsTopologicalGroupStructure (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factKV7KOGZNCUKD factT2RW6SV2M4SW (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factFIDZEJQSDJSK : T1Space TopologyByExample.ErdosSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factT2QERHATSCMW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact4JTOH3QUE6VX : T1Space (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZRHZEX2EPO5S factFIDZEJQSDJSK (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact7R7A7GEYA2ON : T2Space (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTDS56W6IHSKK factT2QERHATSCMW (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factZUASBILSYILS : ¬(CompactSpace (sp3DFX5VYBHSLJ)) :=
  have _h664 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h665 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factSW6XU43HAM35 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factKX3O56LCA4ZP («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact6GM4BYNEX5N6 : ¬(PreconnectedSpace (sp3DFX5VYBHSLJ)) :=
  have _h670 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h671 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogic6LDRQV7FJAA5 _ _ _ factSW6XU43HAM35 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factJB5HKW3BG6EK : TopologicalSpace.MetrizableSpace (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVFHU6BQV4GG2 factP3FYJS4EPRDF (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factWIA4CRIVRV4D : ¬(DiscreteTopology (sp3DFX5VYBHSLJ)) :=
  have _h676 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogicFMFBO3QBI4TO _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factF4TAL7VXNH64 : ¬(Finite (sp3DFX5VYBHSLJ)) :=
  have _h679 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h680 : Nonempty TopologyByExample.ErdosSpace := conditionL5S63VDG4DPJ
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem factARLE6ZUHUWXH : T0Space TopologyByExample.ErdosSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factFIDZEJQSDJSK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem factM7EBUQOR6LB2 : T0Space (sp3DFX5VYBHSLJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFBQU5KX725OI factARLE6ZUHUWXH (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.ErdosSpace)))
private theorem fact47NVNC5YWPAJ : ¬(TopologyByExample.RigidSpace (sp7SDPLKWDGEMJ)) :=
  have _h687 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h688 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factSLJES3O4Q64S : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7SDPLKWDGEMJ)) :=
  have _h691 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h692 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact7ELK2QM3QUHE : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7SDPLKWDGEMJ)) :=
  have _h695 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h696 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factG7C6ZWJOASYO : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7SDPLKWDGEMJ)) :=
  have _h699 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h700 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factWVYSP42YY2RQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7SDPLKWDGEMJ)) :=
  have _h703 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h704 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factCP6Z2GCF53I5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7SDPLKWDGEMJ)) :=
  have _h707 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic7VBNBZ2AMHZD _ _ _ _ Shared00.factTDS56W6IHSKK factXXPEJIU7YOF6 Shared00.factGGWRXHIC62J2 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factTPLBYMDZZLWT : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic2ONNXVYZFURY _ _ factDBIELIZLAPKL (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factNBEDYM6YX3CZ : TopologyByExample.HomogeneousSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact2JNLU6OJMLGD factTPLBYMDZZLWT (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factNK4C7SJQDL5R : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogicILAKSUV5ZV37 _ _ _ fact2FJYI42PUTK4 factDBIELIZLAPKL (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact6IJKNC4L5DNS : TopologyByExample.BihomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factNK4C7SJQDL5R (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factIKNDEQBCP5J6 : TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic2ONNXVYZFURY _ _ fact6IJKNC4L5DNS (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factF7G4IW6NC4AE : TopologyByExample.BihomogeneousSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4FUQZTAPMJE3 factIKNDEQBCP5J6 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factMR73NAWUQJMV : TotallySeparatedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ fact2FJYI42PUTK4 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factHJ7KHBAJFNHX : TotallySeparatedSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRPVJUOGCE5H6 factMR73NAWUQJMV (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factBDHAOQIVJ3QD : TopologyByExample.StronglyTwoHomogeneousSpace (sp7SDPLKWDGEMJ) :=
  propLogicILAKSUV5ZV37 _ _ _ factHJ7KHBAJFNHX factNBEDYM6YX3CZ (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp7SDPLKWDGEMJ)))
private theorem factOIACHPMVVJHL : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7SDPLKWDGEMJ)) :=
  have _h728 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h729 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.fact2JNLU6OJMLGD factP6HQ34ZKV7F4 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factHE4POOZB4ZPD : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogicOVQ5B3QYRHE2 _ _ factTPLBYMDZZLWT (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factSUSM2QRJ6LGM : TopologyByExample.FinitelyManyOrbitsSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I factHE4POOZB4ZPD (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact3UMGST3IGNGI : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic2ONNXVYZFURY _ _ factTPLBYMDZZLWT (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factV7EVEHIUAFJL : TopologyByExample.OpenOrbitsSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDY2QQQKSG7ZQ fact3UMGST3IGNGI (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factFDIZ3AJEXMSP : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7SDPLKWDGEMJ)) :=
  have _h740 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h741 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicAQEP42RROULG _ _ _ Shared00.factDO7UM62I33SA («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factRUYBDIKJKXXH : ZeroDimensionalSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4PMWLDHUWOJX _ _ factLHBVY5CL6KUC («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.SorgenfreyLine)))
private theorem factQYMXLBRVZLSQ : ZeroDimensionalSpace (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDZM6JGXEPQ3B factRUYBDIKJKXXH (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact56W6QO65Q6UG : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7SDPLKWDGEMJ) :=
  propLogicILAKSUV5ZV37 _ _ _ factQYMXLBRVZLSQ factV7EVEHIUAFJL (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp7SDPLKWDGEMJ)))
private theorem factVMRCT576M4YP : ¬(TopologicalSpace.SeparableSpace (sp7SDPLKWDGEMJ)) :=
  have _h751 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicFMFBO3QBI4TO _ _ Shared00.factFIKQ2BBQSTRE («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factJGV6LBVZD7B7 : TopologyByExample.CountableDenseHomogeneousSpace (sp7SDPLKWDGEMJ) :=
  propLogicCMPIRBUYC3IY _ _ factVMRCT576M4YP (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7SDPLKWDGEMJ)) (h1 := h1))
private theorem factS2K2TY4DIAW6 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem factUFSQTHOQPCVM : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4PMWLDHUWOJX _ _ factS2K2TY4DIAW6 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact6B6FJSO46KU7 : FirstCountableTopology (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factUFSQTHOQPCVM fact3K4AKI2KW7QN (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factSMFGR4GRHUNQ : T0Space (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFBQU5KX725OI factOI4G3BFLPZJJ (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact6WGVDQJESBTC : ¬(TopologicalSpace.MetrizableSpace (sp7SDPLKWDGEMJ)) :=
  have _h764 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h765 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicEORSNBC7IGRK _ _ _ factZ2SSR2ACZPMK («conditional_rule.product-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact2VB2VJCGHIZJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7SDPLKWDGEMJ)) :=
  propLogicYIQJGPURAYZR _ _ _ _ fact6B6FJSO46KU7 factSMFGR4GRHUNQ fact6WGVDQJESBTC (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp7SDPLKWDGEMJ)))
private theorem factRZRIASCKSOJV : T1Space (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZRHZEX2EPO5S fact5MEEODHRS2HC (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factFNBT3EQECGGJ : T2Space (sp7SDPLKWDGEMJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTDS56W6IHSKK factXXPEJIU7YOF6 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factS2KO4NVFHW6B : ¬(CompactSpace (sp7SDPLKWDGEMJ)) :=
  have _h773 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h774 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factFJAESVL3FOA6 : ¬(PreconnectedSpace (sp7SDPLKWDGEMJ)) :=
  have _h777 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h778 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic6LDRQV7FJAA5 _ _ _ factSW6XU43HAM35 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact2YEKQYNYH67B : ¬(DiscreteTopology (sp7SDPLKWDGEMJ)) :=
  have _h781 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogicFMFBO3QBI4TO _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem factE2OKCXCYJ2RJ : ¬(Finite (sp7SDPLKWDGEMJ)) :=
  have _h784 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h785 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := conditionJDDZ57JK5DCQ
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factARSN6GSQZBEV : ¬(TopologyByExample.RigidSpace (sp3OD7X4UDXHOR)) := by
  have h788 : ((TopologyByExample.RigidSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.RigidSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.RigidSpace (spRBOO3Y52MHSI)))
  have h787 : ¬(TopologyByExample.RigidSpace (sp3OD7X4UDXHOR)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (sp3OD7X4UDXHOR)) (TopologyByExample.RigidSpace (spRBOO3Y52MHSI)) factP2X7L3LGB24Q h788
  exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXN3YVSNUSN5A : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3OD7X4UDXHOR)) := by
  have h790 : ((TopologyByExample.FiniteHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)))
  have h789 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3OD7X4UDXHOR)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (sp3OD7X4UDXHOR)) (TopologyByExample.FiniteHomeomorphismGroup (spRBOO3Y52MHSI)) factTYP6VPEA6KK7 h790
  exact h789
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ4E4AGV2PDMI : TopologyByExample.CountableHomeomorphismGroup (sp3OD7X4UDXHOR) := by
  have h792 : ((TopologyByExample.CountableHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI)))
  have h791 : TopologyByExample.CountableHomeomorphismGroup (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (sp3OD7X4UDXHOR)) (TopologyByExample.CountableHomeomorphismGroup (spRBOO3Y52MHSI)) fact5TUO47PZOMUM h792
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26H35K4OECDW : TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR) := by
  have h794 : ((TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI)))
  have h793 : TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) (TopologyByExample.AbelianHomeomorphismGroup (spRBOO3Y52MHSI)) factF4SILRD7J527 h794
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGEBBZZLBRGPQ : TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR) := by
  have h796 : ((TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spRBOO3Y52MHSI)))
  have h795 : TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR)) (TopologyByExample.TorsionHomeomorphismGroup (spRBOO3Y52MHSI)) fact5XCBUOO7H62X h796
  exact h795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUC7YB4KHYVTW : TopologyByExample.CompactOpenHomeoGroup (sp3OD7X4UDXHOR) := by
  have h798 : ((TopologyByExample.CompactOpenHomeoGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spRBOO3Y52MHSI)))
  have h797 : TopologyByExample.CompactOpenHomeoGroup (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (TopologyByExample.CompactOpenHomeoGroup (sp3OD7X4UDXHOR)) (TopologyByExample.CompactOpenHomeoGroup (spRBOO3Y52MHSI)) fact3ABDHPXW6I3Y h798
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCFFLBQDKFZML : Countable (sp3OD7X4UDXHOR) := by
  have h802 : ((Countable (sp3OD7X4UDXHOR)) ↔ (Countable (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp3OD7X4UDXHOR)) ↔ (Countable (spRBOO3Y52MHSI)))
  have h801 : Countable (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (Countable (sp3OD7X4UDXHOR)) (Countable (spRBOO3Y52MHSI)) factTWXFUW5BJOLW h802
  exact h801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42AQEHNBDI75 : BaireSpace (sp3OD7X4UDXHOR) := by
  have h804 : (((BaireSpace (sp3OD7X4UDXHOR)))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp3OD7X4UDXHOR))))
  have h803 : BaireSpace (sp3OD7X4UDXHOR) := propLogicQ2XXCAEDUIB6 (BaireSpace (sp3OD7X4UDXHOR)) h804
  exact h803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5W6ROKVK4JUJ : ¬(AlexandrovDiscrete (spRBOO3Y52MHSI)) := by
  have h807 : (AlexandrovDiscrete (spRBOO3Y52MHSI)) → (T1Space (spRBOO3Y52MHSI)) → (DiscreteTopology (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : AlexandrovDiscrete (spRBOO3Y52MHSI) := h1
    let : T1Space (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (spRBOO3Y52MHSI))
  have h806 : ¬(AlexandrovDiscrete (spRBOO3Y52MHSI)) := propLogicT6Q6UI2ZKA6R (AlexandrovDiscrete (spRBOO3Y52MHSI)) (DiscreteTopology (spRBOO3Y52MHSI)) (T1Space (spRBOO3Y52MHSI)) factATFBRQJBFCUT factBVF2BDZIHWGG h807
  exact h806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV5QWH3KSVBYT : ¬(AlexandrovDiscrete (sp3OD7X4UDXHOR)) := by
  have h808 : (((AlexandrovDiscrete (sp3OD7X4UDXHOR)) → (AlexandrovDiscrete (spRBOO3Y52MHSI)))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp3OD7X4UDXHOR)) → (AlexandrovDiscrete (spRBOO3Y52MHSI))))
  have h805 : ¬(AlexandrovDiscrete (sp3OD7X4UDXHOR)) := propLogicFMFBO3QBI4TO (AlexandrovDiscrete (sp3OD7X4UDXHOR)) (AlexandrovDiscrete (spRBOO3Y52MHSI)) fact5W6ROKVK4JUJ h808
  exact h805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5KAXZTYREOCZ : ¬(TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) := by
  have h809 : (Countable (sp3OD7X4UDXHOR)) → (BaireSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) → (AlexandrovDiscrete (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2 h3
    let : Countable (sp3OD7X4UDXHOR) := h1
    let : BaireSpace (sp3OD7X4UDXHOR) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp3OD7X4UDXHOR))
  have h800 : ¬(TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) := propLogicIJYWD4CHIYP5 (AlexandrovDiscrete (sp3OD7X4UDXHOR)) (BaireSpace (sp3OD7X4UDXHOR)) (Countable (sp3OD7X4UDXHOR)) (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) factCFFLBQDKFZML fact42AQEHNBDI75 factV5QWH3KSVBYT h809
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUINEFGFH7C3S : ¬(TopologyByExample.HomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h810 : (TopologyByExample.HomogeneousSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR))
  have h799 : ¬(TopologyByExample.HomogeneousSpace (sp3OD7X4UDXHOR)) := propLogicHSOW4744KAQM (TopologyByExample.HomogeneousSpace (sp3OD7X4UDXHOR)) (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) fact5KAXZTYREOCZ h810
  exact h799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVF4Y4AKZN22N : T0Space (sp3OD7X4UDXHOR) := by
  have h813 : ((T0Space (sp3OD7X4UDXHOR)) ↔ (T0Space (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp3OD7X4UDXHOR)) ↔ (T0Space (spRBOO3Y52MHSI)))
  have h812 : T0Space (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (T0Space (sp3OD7X4UDXHOR)) (T0Space (spRBOO3Y52MHSI)) factFWVCF6X7DYQC h813
  exact h812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466ULVJ6DKQ6 : ¬(Finite (sp3OD7X4UDXHOR)) := by
  have h816 : ((Finite (sp3OD7X4UDXHOR)) ↔ (Finite (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp3OD7X4UDXHOR)) ↔ (Finite (spRBOO3Y52MHSI)))
  have h815 : ¬(Finite (sp3OD7X4UDXHOR)) := propLogic65OWCPMFE6TS (Finite (sp3OD7X4UDXHOR)) (Finite (spRBOO3Y52MHSI)) factG64KSS3WFMHO h816
  exact h815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factB4W2I5BTDVJ2 : ¬(T1Space (sp3OD7X4UDXHOR)) := by
  have h817 : (Countable (sp3OD7X4UDXHOR)) → (BaireSpace (sp3OD7X4UDXHOR)) → (T1Space (sp3OD7X4UDXHOR)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) → (Finite (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2 h3 h4
    let : Countable (sp3OD7X4UDXHOR) := h1
    let : BaireSpace (sp3OD7X4UDXHOR) := h2
    let : T1Space (sp3OD7X4UDXHOR) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp3OD7X4UDXHOR))
  have h814 : ¬(T1Space (sp3OD7X4UDXHOR)) := propLogicZEIZSHAUU2S2 (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) (BaireSpace (sp3OD7X4UDXHOR)) (Countable (sp3OD7X4UDXHOR)) (Finite (sp3OD7X4UDXHOR)) (T1Space (sp3OD7X4UDXHOR)) factCFFLBQDKFZML fact42AQEHNBDI75 fact26H35K4OECDW fact466ULVJ6DKQ6 h817
  exact h814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQWSVRW7V6JKR : ¬(TopologyByExample.BihomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h818 : (T0Space (sp3OD7X4UDXHOR)) → (TopologyByExample.BihomogeneousSpace (sp3OD7X4UDXHOR)) → (T1Space (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2
    let : T0Space (sp3OD7X4UDXHOR) := h1
    let : TopologyByExample.BihomogeneousSpace (sp3OD7X4UDXHOR) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp3OD7X4UDXHOR))
  have h811 : ¬(TopologyByExample.BihomogeneousSpace (sp3OD7X4UDXHOR)) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace (sp3OD7X4UDXHOR)) (T0Space (sp3OD7X4UDXHOR)) (T1Space (sp3OD7X4UDXHOR)) factVF4Y4AKZN22N factB4W2I5BTDVJ2 h818
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWRG2KF5WDNLN : TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI) := by
  have h825 : (Countable (spRBOO3Y52MHSI)) → (T1Space (spRBOO3Y52MHSI)) → (TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : Countable (spRBOO3Y52MHSI) := h1
    let : T1Space (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI))
  have h824 : TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI) := propLogicVXPYTCAQVOBL (Countable (spRBOO3Y52MHSI)) (T1Space (spRBOO3Y52MHSI)) (TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI)) factTWXFUW5BJOLW factATFBRQJBFCUT h825
  exact h824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26VVO56WZUFS : ¬(TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) := by
  have h826 : (TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI)) → (TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) → (Subsingleton (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (spRBOO3Y52MHSI))
  have h823 : ¬(TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) := propLogicNDFIW4KYMVYV (TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) (Subsingleton (spRBOO3Y52MHSI)) (TopologyByExample.TotallyPathDisconnectedSpace (spRBOO3Y52MHSI)) factWRG2KF5WDNLN factIQYUVSLGCG6A h826
  exact h823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6HHACXK4IJSN : ¬(TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)) := by
  have h827 : (TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)) → (TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1
    let : TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI) := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI))
  have h822 : ¬(TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)) := propLogicBTI3WTX5LYSO (TopologyByExample.PathPreconnectedSpace (spRBOO3Y52MHSI)) (TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)) fact26VVO56WZUFS h827
  exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3YW4VKC7NV3S : ¬(TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) := by
  have h828 : ((TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-ultraconnected» (X := X) : (TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)))
  have h821 : ¬(TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) := propLogic65OWCPMFE6TS (TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) (TopologyByExample.UltraconnectedSpace (spRBOO3Y52MHSI)) fact6HHACXK4IJSN h828
  exact h821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2XPSZVUAJNYW : ¬(IndiscreteTopology (sp3OD7X4UDXHOR)) := by
  have h829 : (IndiscreteTopology (sp3OD7X4UDXHOR)) → (TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1
    let : IndiscreteTopology (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR))
  have h820 : ¬(IndiscreteTopology (sp3OD7X4UDXHOR)) := propLogicHSOW4744KAQM (IndiscreteTopology (sp3OD7X4UDXHOR)) (TopologyByExample.UltraconnectedSpace (sp3OD7X4UDXHOR)) fact3YW4VKC7NV3S h829
  exact h820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZNI756ACWC3M : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h830 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp3OD7X4UDXHOR)) → (¬(T1Space (sp3OD7X4UDXHOR))) → (IndiscreteTopology (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := X) (h2 := h2) : IndiscreteTopology (sp3OD7X4UDXHOR))
  have h819 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3OD7X4UDXHOR)) := propLogicMOXRQAPASZVF (IndiscreteTopology (sp3OD7X4UDXHOR)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp3OD7X4UDXHOR)) (T1Space (sp3OD7X4UDXHOR)) factB4W2I5BTDVJ2 fact2XPSZVUAJNYW h830
  exact h819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLFAWKSJUPPVF : TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR) := by
  have h833 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR)))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR))))
  have h832 : TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR)) h833
  exact h832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSNWF6H77M364 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h834 : (TopologyByExample.UniquelyHomogeneousSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR)) → (Finite (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp3OD7X4UDXHOR) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (sp3OD7X4UDXHOR))
  have h831 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3OD7X4UDXHOR)) := propLogic4Y7JZ2XRXGXJ (Finite (sp3OD7X4UDXHOR)) (TopologyByExample.HomeomorphismFixedPointProperty (sp3OD7X4UDXHOR)) (TopologyByExample.UniquelyHomogeneousSpace (sp3OD7X4UDXHOR)) factLFAWKSJUPPVF fact466ULVJ6DKQ6 h834
  exact h831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR62YZG22SKNV : TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR) := by
  have h836 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI)))
  have h835 : TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR)) (TopologyByExample.FinitelyManyOrbitsSpace (spRBOO3Y52MHSI)) factS44S6RCQCGIU h836
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYYOAR5GOTOXT : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h838 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR))
  have h837 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3OD7X4UDXHOR)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (sp3OD7X4UDXHOR)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp3OD7X4UDXHOR)) fact5KAXZTYREOCZ h838
  exact h837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQDQB4OL6BKT6 : TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR) := by
  have h841 : (((TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR)))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR))))
  have h840 : TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR) := propLogicQ2XXCAEDUIB6 (TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR)) h841
  exact h840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTMBF6S3EKUVG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3OD7X4UDXHOR)) := by
  have h842 : (TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.CountableDenseHomogeneousSpace (sp3OD7X4UDXHOR)) → (T1Space (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp3OD7X4UDXHOR) := h2
    exact («conditional_rule.separable-cdh-implies-t1» (X := X) : T1Space (sp3OD7X4UDXHOR))
  have h839 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3OD7X4UDXHOR)) := propLogicNXLAYIACK4BU (TopologyByExample.CountableDenseHomogeneousSpace (sp3OD7X4UDXHOR)) (TopologicalSpace.SeparableSpace (sp3OD7X4UDXHOR)) (T1Space (sp3OD7X4UDXHOR)) factQDQB4OL6BKT6 factB4W2I5BTDVJ2 h842
  exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEVQUFISUXSLZ : CompactSpace (sp3OD7X4UDXHOR) := by
  have h846 : ((CompactSpace (sp3OD7X4UDXHOR)) ↔ (CompactSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp3OD7X4UDXHOR)) ↔ (CompactSpace (spRBOO3Y52MHSI)))
  have h845 : CompactSpace (sp3OD7X4UDXHOR) := propLogicKYWSBY647C7G (CompactSpace (sp3OD7X4UDXHOR)) (CompactSpace (spRBOO3Y52MHSI)) factR4T2Q77AEV2V h846
  exact h845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6YT5PW7S77WV : ¬(TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)) := by
  have h849 : (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) → (TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)) → (Finite (spRBOO3Y52MHSI)) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI) := h1
    let : TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (spRBOO3Y52MHSI))
  have h848 : ¬(TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)) := propLogicHXGCY2TARWSJ (Finite (spRBOO3Y52MHSI)) (TopologicalSpace.NoetherianSpace (spRBOO3Y52MHSI)) (TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)) fact73VRYLJHX3OR factG64KSS3WFMHO h849
  exact h848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHLY2LIS6Z2IU : ¬(TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) := by
  have h850 : ((TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) ↔ (TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)))
  have h847 : ¬(TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) (TopologyByExample.ScatteredSpace (spRBOO3Y52MHSI)) fact6YT5PW7S77WV h850
  exact h847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRT52LQP5KDBG : ¬(T2Space (sp3OD7X4UDXHOR)) := by
  have h851 : (CompactSpace (sp3OD7X4UDXHOR)) → (T2Space (sp3OD7X4UDXHOR)) → (Countable (sp3OD7X4UDXHOR)) → (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2 h3
    let : CompactSpace (sp3OD7X4UDXHOR) := h1
    let : T2Space (sp3OD7X4UDXHOR) := h2
    let : Countable (sp3OD7X4UDXHOR) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR))
  have h844 : ¬(T2Space (sp3OD7X4UDXHOR)) := propLogicHCJW77YT22FH (CompactSpace (sp3OD7X4UDXHOR)) (Countable (sp3OD7X4UDXHOR)) (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) (T2Space (sp3OD7X4UDXHOR)) factEVQUFISUXSLZ factCFFLBQDKFZML factHLY2LIS6Z2IU h851
  exact h844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPODRSOOIZV45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3OD7X4UDXHOR)) := by
  have h852 : (T0Space (sp3OD7X4UDXHOR)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp3OD7X4UDXHOR)) → (T2Space (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2
    let : T0Space (sp3OD7X4UDXHOR) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp3OD7X4UDXHOR) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp3OD7X4UDXHOR))
  have h843 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3OD7X4UDXHOR)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (sp3OD7X4UDXHOR)) (T0Space (sp3OD7X4UDXHOR)) (T2Space (sp3OD7X4UDXHOR)) factVF4Y4AKZN22N factRT52LQP5KDBG h852
  exact h843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKZDAZZ4TE356 : TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR) := by
  have h855 : (((TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR)))) := by
    clear * -
    let X : Type _ := spRBOO3Y52MHSI
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR))))
  have h854 : TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR)) h855
  exact h854
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIWHXUEO7XHYW : PreconnectedSpace (sp3OD7X4UDXHOR) := by
  have h856 : (TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR)) → (PreconnectedSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp3OD7X4UDXHOR))
  have h853 : PreconnectedSpace (sp3OD7X4UDXHOR) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (sp3OD7X4UDXHOR)) (TopologyByExample.PathPreconnectedSpace (sp3OD7X4UDXHOR)) factKZDAZZ4TE356 h856
  exact h853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77Q2RQZYPL7L : ¬(TopologicalSpace.MetrizableSpace (sp3OD7X4UDXHOR)) := by
  have h858 : (CompactSpace (sp3OD7X4UDXHOR)) → (TopologicalSpace.MetrizableSpace (sp3OD7X4UDXHOR)) → (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) → (TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR)) → (Finite (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1 h2 h3 h4 h5
    let : CompactSpace (sp3OD7X4UDXHOR) := h1
    let : TopologicalSpace.MetrizableSpace (sp3OD7X4UDXHOR) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR) := h3
    let : TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR) := h4
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR) := h5
    exact («conditional_rule.compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite» (X := X) : Finite (sp3OD7X4UDXHOR))
  have h857 : ¬(TopologicalSpace.MetrizableSpace (sp3OD7X4UDXHOR)) := propLogicQOBROKO6ATYP (TopologyByExample.AbelianHomeomorphismGroup (sp3OD7X4UDXHOR)) (CompactSpace (sp3OD7X4UDXHOR)) (Finite (sp3OD7X4UDXHOR)) (TopologyByExample.FinitelyManyOrbitsSpace (sp3OD7X4UDXHOR)) (TopologicalSpace.MetrizableSpace (sp3OD7X4UDXHOR)) (TopologyByExample.TorsionHomeomorphismGroup (sp3OD7X4UDXHOR)) factEVQUFISUXSLZ fact26H35K4OECDW factGEBBZZLBRGPQ factR62YZG22SKNV fact466ULVJ6DKQ6 h858
  exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV3OB6T7L3YRY : ¬(DiscreteTopology (sp3OD7X4UDXHOR)) := by
  have h860 : (DiscreteTopology (sp3OD7X4UDXHOR)) → (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) := by
    clear * -
    let X : Type _ := sp3OD7X4UDXHOR
    intro h1
    let : DiscreteTopology (sp3OD7X4UDXHOR) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR))
  have h859 : ¬(DiscreteTopology (sp3OD7X4UDXHOR)) := propLogicHSOW4744KAQM (DiscreteTopology (sp3OD7X4UDXHOR)) (TopologyByExample.ScatteredSpace (sp3OD7X4UDXHOR)) factHLY2LIS6Z2IU h860
  exact h859
private theorem factW2MYHOZKV2VB : ¬(TopologyByExample.RigidSpace (spPWXCK52IKXFF)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factA5JL6I7Z2CLS : ¬(TopologyByExample.FiniteHomeomorphismGroup (spPWXCK52IKXFF)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBFU44AHXU46I : ¬(TopologyByExample.CountableHomeomorphismGroup (spPWXCK52IKXFF)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factR3X2MEVMOGIW : ¬(TopologyByExample.AbelianHomeomorphismGroup (spPWXCK52IKXFF)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRCD66MHV2YXQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (spPWXCK52IKXFF)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factE65FLPR6JMJ2 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PseudoArcConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factPI2Q42V52REO Shared00.factSV5XQVAVPYCR (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJYLW2YF76HQW : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factB5MH4FFS4CP4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW5VMAJSPKKDB : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.factJIVPLNBNMPM2 factJYLW2YF76HQW (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h879 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h879
private theorem fact3KMONST2JPSS : TopologyByExample.CompactOpenHomeoGroup (spPWXCK52IKXFF) :=
  have _h878 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h880 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.fact7CFA3XEKTBXX factE65FLPR6JMJ2 factW5VMAJSPKKDB («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h884 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h884
private theorem factXQYKXSNZXQLR : ¬(TopologyByExample.HomogeneousSpace (spPWXCK52IKXFF)) :=
  have _h883 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h885 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGIKBDG7P2ODK : ¬(TopologyByExample.BihomogeneousSpace (spPWXCK52IKXFF)) :=
  propLogicHSOW4744KAQM _ _ factXQYKXSNZXQLR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPWXCK52IKXFF)))
private theorem fact7B3BJ2R4EGAG : ¬(PreconnectedSpace (spPWXCK52IKXFF)) :=
  have _h891 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h892 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4UJYVEQM2I3X : ¬(TotallySeparatedSpace (spPWXCK52IKXFF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRIS6VGII3PF2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spPWXCK52IKXFF)) :=
  propLogicYFONIEFLNX4A _ _ _ fact7B3BJ2R4EGAG fact4UJYVEQM2I3X (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spPWXCK52IKXFF)) (h2 := h2))
private theorem factNSFLBTLQLNED : ¬(DiscreteTopology (spPWXCK52IKXFF)) :=
  propLogicEORSNBC7IGRK _ _ _ factJYLW2YF76HQW («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPBRWP5EGCCJ6 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spPWXCK52IKXFF)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7B3BJ2R4EGAG factNSFLBTLQLNED (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spPWXCK52IKXFF)) (h2 := h2))
private theorem factTFYHSRDSVP3V : TopologyByExample.FinitelyManyOrbitsSpace (spPWXCK52IKXFF) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factMBKX3KC6WEL3 Shared00.factF5BJP6JX5D2B (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHRV5VHNYPNH6 : TopologyByExample.OpenOrbitsSpace (spPWXCK52IKXFF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNAWIMDTG2VVS Shared00.factJNINGMKO2W4N («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJ36RDSB4DQ52 : TopologyByExample.HomeomorphismFixedPointProperty (spPWXCK52IKXFF) :=
  have _h906 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h907 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factC3UABDIBKZO6 factW5VMAJSPKKDB («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDLM2VP5IVOEL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spPWXCK52IKXFF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4Z7EKAG5PJZ3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factP7SVEO6S6C4X : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPWXCK52IKXFF)) :=
  have _h912 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h913 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factJCCGHPON2GYX Shared00.factUVHLNSEAZAAW Shared00.factVRBLL2DX3FKH Shared00.factT4Z4TXHAOYZD («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCCG5S32PF5AV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPWXCK52IKXFF)) :=
  propLogicHSOW4744KAQM _ _ factGIKBDG7P2ODK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPWXCK52IKXFF)))
private theorem factZFYOY2EWI24E : T1Space (spPWXCK52IKXFF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJLP57V5TYRIU Shared00.factPADHTZG5TW3M («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOJUQWG45DDCP : T2Space (spPWXCK52IKXFF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSKNEE3JBF5W7 Shared00.factSV5XQVAVPYCR («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEJFZCHSJKH2T : ¬(CompactSpace (spPWXCK52IKXFF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZPGBOLOHW4BA : TopologicalSpace.MetrizableSpace (spPWXCK52IKXFF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3PQJRGBLGRZY Shared00.factTVNPMGDMDN6V («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factG2VU22XU5ZHU : ¬(Finite (spPWXCK52IKXFF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAK35JLOA4DT2 : T0Space (spPWXCK52IKXFF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.factRSRWZJONZ46K («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factF5ESVEMWXUEB : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := TopologyByExample.RigidTreeRefinement.rigid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFTVZHLICBBMP : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := by
  have h930 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X)
  have h929 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB h930
  exact h929
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXZ5FNNANOLNJ : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := by
  have h932 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X)
  have h931 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) factFTVZHLICBBMP h932
  exact h931
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7V2ZUS5K5ERG : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := by
  have h934 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X)
  have h933 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB h934
  exact h933
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOYW3YUZOSXFC : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := by
  have h936 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X)
  have h935 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := propLogic2ONNXVYZFURY (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) factFTVZHLICBBMP h936
  exact h935
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS4OBAT6ALZY3 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X := by
  have h938 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.rigid-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X)
  have h937 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB h938
  exact h937
private theorem factAED3XOZ5VJZZ : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) := TopologyByExample.RigidTreeRefinement.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2AJH7BIBRPNS : Nonempty TopologyByExample.RigidTreeRefinement.X := by
  have h941 : Nonempty TopologyByExample.RigidTreeRefinement.X := inferInstance
  exact h941
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMYOSR27YLOWX : ¬(Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
  have h942 : Nonempty TopologyByExample.RigidTreeRefinement.X := condition2AJH7BIBRPNS
  have h943 : (Subsingleton TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) := by
    clear * - h942
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    let : Nonempty TopologyByExample.RigidTreeRefinement.X := h942
    intro h1
    let : Subsingleton TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := X) : TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X)
  have h940 : ¬(Subsingleton TopologyByExample.RigidTreeRefinement.X) := propLogicBTI3WTX5LYSO (TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factAED3XOZ5VJZZ h943
  exact h940
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXMRMZM7NSOA4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h944 : (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h939 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicPO62FX7M2V75 (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB factMYOSR27YLOWX h944
  exact h939
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLQRCS5AQPK3K : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h946 : (TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X)
  have h945 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) factXMRMZM7NSOA4 h946
  exact h945
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYFXEWVCDIDGD : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h948 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X)
  have h947 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) factLQRCS5AQPK3K h948
  exact h947
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFQY2M5HZ7EO2 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h950 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X)
  have h949 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicBTI3WTX5LYSO (TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) factXMRMZM7NSOA4 h950
  exact h949
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT7IS5KZTVE5I : T0Space TopologyByExample.RigidTreeRefinement.X := by
  have h954 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (T0Space TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.rigid-implies-t0» (X := X) : T0Space TopologyByExample.RigidTreeRefinement.X)
  have h953 : T0Space TopologyByExample.RigidTreeRefinement.X := propLogic2ONNXVYZFURY (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) (T0Space TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB h954
  exact h953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAOB7ELHON54T : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h956 : (TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) → (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X)) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h955 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) := propLogicYFONIEFLNX4A (TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factAED3XOZ5VJZZ factMYOSR27YLOWX h956
  exact h955
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factM5AO7AN3XCJR : ¬(Finite TopologyByExample.RigidTreeRefinement.X) := by
  have h957 : (Finite TopologyByExample.RigidTreeRefinement.X) → (T0Space TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : Finite TopologyByExample.RigidTreeRefinement.X := h1
    let : T0Space TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.finite-t0-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X)
  have h952 : ¬(Finite TopologyByExample.RigidTreeRefinement.X) := propLogicT6Q6UI2ZKA6R (Finite TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.ScatteredSpace TopologyByExample.RigidTreeRefinement.X) (T0Space TopologyByExample.RigidTreeRefinement.X) factT7IS5KZTVE5I factAOB7ELHON54T h957
  exact h952
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHDAROYGD2AD6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h958 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X) → (Finite TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := X) : Finite TopologyByExample.RigidTreeRefinement.X)
  have h951 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHXGCY2TARWSJ (Finite TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X) factFTVZHLICBBMP factM5AO7AN3XCJR h958
  exact h951
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQMEMUJPIWING : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h960 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X := h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.open-orbits-rigid-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h959 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) := propLogicPO62FX7M2V75 (TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB factMYOSR27YLOWX h960
  exact h959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOP7S5PFXY624 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidTreeRefinement.X := by
  have h962 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidTreeRefinement.X)) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h961 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidTreeRefinement.X := propLogicZAO4KPUPURWI (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB factMYOSR27YLOWX h962
  exact h961
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUWI2LL7IE2CI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h964 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X)
  have h963 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) factQMEMUJPIWING h964
  exact h963
private theorem factYJE6GJVS6UZS : Countable TopologyByExample.RigidTreeRefinement.X := TopologyByExample.RigidTreeRefinement.countableX
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQGAZOQ2CL247 : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X := by
  have h967 : (Countable TopologyByExample.RigidTreeRefinement.X) → (TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : Countable TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.countable-implies-separable» (X := X) : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X)
  have h966 : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X := propLogic2ONNXVYZFURY (Countable TopologyByExample.RigidTreeRefinement.X) (TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X) factYJE6GJVS6UZS h967
  exact h966
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZGM2IMLWZHZH : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h968 : (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) → (TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2 h3
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X := h1
    let : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X := h2
    let : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X := h3
    exact («conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h965 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) := propLogicVDM227JSYIR7 (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) (TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) factF5ESVEMWXUEB factQGAZOQ2CL247 factMYOSR27YLOWX h968
  exact h965
private theorem factMXH7G6SKIIT7 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X) := TopologyByExample.RigidTreeRefinement.not_semiregular
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64K2MN3CXOWO : ¬(RegularSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h972 : (RegularSpace TopologyByExample.RigidTreeRefinement.X) → (TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : RegularSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.regular-implies-semiregular» (X := X) : TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X)
  have h971 : ¬(RegularSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (RegularSpace TopologyByExample.RigidTreeRefinement.X) (TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X) factMXH7G6SKIIT7 h972
  exact h971
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSCHAWR23AM54 : ¬(CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h973 : (CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) → (RegularSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.RigidTreeRefinement.X)
  have h970 : ¬(CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) (RegularSpace TopologyByExample.RigidTreeRefinement.X) fact64K2MN3CXOWO h973
  exact h970
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKNPHXXRGDSTA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X) := by
  have h974 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X) → (CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X)
  have h969 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X) (CompletelyRegularSpace TopologyByExample.RigidTreeRefinement.X) factSCHAWR23AM54 h974
  exact h969
private theorem factETF6G2RTRT2R : TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X := TopologyByExample.RigidTreeRefinement.totallySeparated
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCTCT5PK4KEMK : T2Space TopologyByExample.RigidTreeRefinement.X := by
  have h977 : (TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X) → (T2Space TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space TopologyByExample.RigidTreeRefinement.X)
  have h976 : T2Space TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (T2Space TopologyByExample.RigidTreeRefinement.X) (TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X) factETF6G2RTRT2R h977
  exact h976
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPKOPZI6OGWCQ : T1Space TopologyByExample.RigidTreeRefinement.X := by
  have h978 : (T2Space TopologyByExample.RigidTreeRefinement.X) → (T1Space TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : T2Space TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RigidTreeRefinement.X)
  have h975 : T1Space TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (T1Space TopologyByExample.RigidTreeRefinement.X) (T2Space TopologyByExample.RigidTreeRefinement.X) factCTCT5PK4KEMK h978
  exact h975
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDH5WJDZXS666 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h981 : (T2Space TopologyByExample.RigidTreeRefinement.X) → (WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) → (RegularSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : T2Space TopologyByExample.RigidTreeRefinement.X := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace TopologyByExample.RigidTreeRefinement.X)
  have h980 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHXGCY2TARWSJ (RegularSpace TopologyByExample.RigidTreeRefinement.X) (T2Space TopologyByExample.RigidTreeRefinement.X) (WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) factCTCT5PK4KEMK fact64K2MN3CXOWO h981
  exact h980
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS7LI5KWVJ3EP : ¬(CompactSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h982 : (CompactSpace TopologyByExample.RigidTreeRefinement.X) → (WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : CompactSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.compact-implies-weakly-locally-compact» (X := X) : WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X)
  have h979 : ¬(CompactSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (CompactSpace TopologyByExample.RigidTreeRefinement.X) (WeaklyLocallyCompactSpace TopologyByExample.RigidTreeRefinement.X) factDH5WJDZXS666 h982
  exact h979
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOEQ5FDEIERC3 : TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X := by
  have h985 : (TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X) → (TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.totally-separated-implies-totally-disconnected» (X := X) : TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X)
  have h984 : TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X := propLogicOVQ5B3QYRHE2 (TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X) (TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X) factETF6G2RTRT2R h985
  exact h984
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP6ERJB36BA7H : ¬(PreconnectedSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h986 : (PreconnectedSpace TopologyByExample.RigidTreeRefinement.X) → (TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X) → (Subsingleton TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.RigidTreeRefinement.X := h1
    let : TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X := h2
    exact («conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.RigidTreeRefinement.X)
  have h983 : ¬(PreconnectedSpace TopologyByExample.RigidTreeRefinement.X) := propLogicT6Q6UI2ZKA6R (PreconnectedSpace TopologyByExample.RigidTreeRefinement.X) (Subsingleton TopologyByExample.RigidTreeRefinement.X) (TotallyDisconnectedSpace TopologyByExample.RigidTreeRefinement.X) factOEQ5FDEIERC3 factMYOSR27YLOWX h986
  exact h983
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH5DBM4EEMRDD : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) := by
  have h988 : (TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) → (RegularSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.RigidTreeRefinement.X)
  have h987 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) (RegularSpace TopologyByExample.RigidTreeRefinement.X) fact64K2MN3CXOWO h988
  exact h987
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4Q6C647Q4OJV : ¬(DiscreteTopology TopologyByExample.RigidTreeRefinement.X) := by
  have h990 : (DiscreteTopology TopologyByExample.RigidTreeRefinement.X) → (TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidTreeRefinement.X
    intro h1
    let : DiscreteTopology TopologyByExample.RigidTreeRefinement.X := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X)
  have h989 : ¬(DiscreteTopology TopologyByExample.RigidTreeRefinement.X) := propLogicHSOW4744KAQM (DiscreteTopology TopologyByExample.RigidTreeRefinement.X) (TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X) factH5DBM4EEMRDD h990
  exact h989
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact6CDE4X7Q5CML, fact3AIGZPEIP2BU, factKYP2S5XVPHFJ, factLSFKIR4RP7FF, factRTGRHZUDQDCT, fact7SNUGTZLKVUL, factUWAYACED5VBE, factWITU7W6UJ5PN, factCPGPWR23K333, factP3PP4LWAOLXI, factBSUKCG3567B6, factUAMMSDIPFW5H, factLUUM34SYXHZ7, factI7HCZJL3VDL5, factOZ5CRM4ZXMYB, factKGFACFQKIHXR, factAP75PYGUY3MV, factZCBEKDM32AV5, factFM3I27MBA7NY, factMT7JDLKZJMFP, factAX7VMF5A6I7R, fact2NUEVCENTYO4, factKZHPUSFPENC4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact6CDE4X7Q5CML) (dec_false fact3AIGZPEIP2BU) (dec_false factKYP2S5XVPHFJ) (dec_false factLSFKIR4RP7FF) (dec_false factRTGRHZUDQDCT) (dec_true fact7SNUGTZLKVUL) (dec_false factUWAYACED5VBE) (dec_false factWITU7W6UJ5PN) (dec_false factCPGPWR23K333) (dec_false factP3PP4LWAOLXI) (dec_false factBSUKCG3567B6) (dec_false factUAMMSDIPFW5H) (dec_true factLUUM34SYXHZ7) (dec_false factI7HCZJL3VDL5) (dec_false factOZ5CRM4ZXMYB) (dec_false factKGFACFQKIHXR) (dec_false factAP75PYGUY3MV) (dec_false factZCBEKDM32AV5) (dec_false factFM3I27MBA7NY) (dec_true factMT7JDLKZJMFP) (dec_false factAX7VMF5A6I7R) (dec_false fact2NUEVCENTYO4) (dec_false factKZHPUSFPENC4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, factKIHM2ZFZEX7D, realises7⟩
-- 01101100000000001110100: three-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨factOS7L3X7YFBZM, factPXXXKTAIUB3K, factFERXYKAG6KNE, factHCARQVU5ML5V, factMSDOGJ3Y5RBH, factL4VLXUQAUJ62, factOAKJZWCM6XGK, factXVJTTYFQX6CJ, factYN26IWVV2QC6, fact3BM3AOZQWMRP, fact3DA4ENCXZIEE, factOUKBKPF75XV3, factMAM7XFRIACTQ, factRVCRAGURUHFB, factSVDF3RJEVIHI, fact4TR4P7TGO226, factIP5QSUY3NJWH, factVBNLMZIFUQNK, factU2VXPLG37G3G, factBIJD2AMUY76T, factBQFPC7AUSRWI, fact5M5SZL7PRFXZ, factNYPNIO4GIVAG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  Core.mk_realises 1507382 (dec_false factOS7L3X7YFBZM) (dec_true factPXXXKTAIUB3K) (dec_true factFERXYKAG6KNE) (dec_false factHCARQVU5ML5V) (dec_true factMSDOGJ3Y5RBH) (dec_true factL4VLXUQAUJ62) (dec_false factOAKJZWCM6XGK) (dec_false factXVJTTYFQX6CJ) (dec_false factYN26IWVV2QC6) (dec_false fact3BM3AOZQWMRP) (dec_false fact3DA4ENCXZIEE) (dec_false factOUKBKPF75XV3) (dec_false factMAM7XFRIACTQ) (dec_false factRVCRAGURUHFB) (dec_false factSVDF3RJEVIHI) (dec_false fact4TR4P7TGO226) (dec_true factIP5QSUY3NJWH) (dec_true factVBNLMZIFUQNK) (dec_true factU2VXPLG37G3G) (dec_false factBIJD2AMUY76T) (dec_true factBQFPC7AUSRWI) (dec_false fact5M5SZL7PRFXZ) (dec_false factNYPNIO4GIVAG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact2IOOJEUPYSBF, realises34⟩
-- 01101100000010000011000: open-extension(three-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact3LACAUIFMPOP, factUSWFWBI4S5UZ, fact42DBXTWDN7YM, factQ7PCS7BTVZJ3, fact7N3U7LOAYVO5, factAPKHXVDRX62M, factYYWMPK5EFYDC, factG3YMRDREAFZL, factHJH7IIFFDQLZ, factQA55C5YDS32U, factFYQ66YTR3A3P, fact6E3LAQWBCWFB, factGSPNBHIQ24F5, fact7Z2XWXPZ6ZUA, factH2K7YV7Z5IUB, factBJTFE5KFKVKB, factQRTBN5VFD4DF, factDW5RQ5XDSHH7, fact2LGB6WJRZAGL, fact5MGQPG2JH4PR, fact6J2IQVWS3ER2, factDKMGLIM2UHHZ, factL33IMCY4BOKY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact3LACAUIFMPOP) (dec_true factUSWFWBI4S5UZ) (dec_true fact42DBXTWDN7YM) (dec_false factQ7PCS7BTVZJ3) (dec_true fact7N3U7LOAYVO5) (dec_true factAPKHXVDRX62M) (dec_false factYYWMPK5EFYDC) (dec_false factG3YMRDREAFZL) (dec_false factHJH7IIFFDQLZ) (dec_false factQA55C5YDS32U) (dec_false factFYQ66YTR3A3P) (dec_false fact6E3LAQWBCWFB) (dec_true factGSPNBHIQ24F5) (dec_false fact7Z2XWXPZ6ZUA) (dec_false factH2K7YV7Z5IUB) (dec_false factBJTFE5KFKVKB) (dec_false factQRTBN5VFD4DF) (dec_false factDW5RQ5XDSHH7) (dec_true fact2LGB6WJRZAGL) (dec_true fact5MGQPG2JH4PR) (dec_false fact6J2IQVWS3ER2) (dec_false factDKMGLIM2UHHZ) (dec_false factL33IMCY4BOKY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, factLXSWWTVV6HP2, realises36⟩
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared00.fact4WSYKLXBZIHL, Shared00.factG3SJC4XOMEJJ, Shared00.factANICPWYD6OPJ, Shared00.factXKGAJDMB4VGW, Shared00.factLRERPZQODQUQ, Shared00.fact4SQWIXIYUABC, factSWLZUM3YVLJA, factIJHJPDBAICYW, factZQ4WDRIH7PZR, factE55CBRFPXRXE, Shared00.fact3N6SY4P5KWF6, Shared00.factVJ6VAE4Z6IGO, Shared00.factTF26X47AWI3S, Shared00.factHO7QWCBHZ2VK, Shared00.factIOEO3TVNVT5J, factSPRIZRZZBXM5, Shared00.factUQ752RRYFBVT, Shared00.factGA2W32FWTYA4, Shared00.factBOUAPUXFDJCB, Shared00.factOWQD2UW4V7ER, Shared00.factS64TRGGBJP6S, Shared00.factKQ7V5K6DEPVM, Shared00.factDT3LUYZLND3I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared00.fact4WSYKLXBZIHL) (dec_true Shared00.factG3SJC4XOMEJJ) (dec_true Shared00.factANICPWYD6OPJ) (dec_true Shared00.factXKGAJDMB4VGW) (dec_true Shared00.factLRERPZQODQUQ) (dec_true Shared00.fact4SQWIXIYUABC) (dec_false factSWLZUM3YVLJA) (dec_false factIJHJPDBAICYW) (dec_false factZQ4WDRIH7PZR) (dec_false factE55CBRFPXRXE) (dec_false Shared00.fact3N6SY4P5KWF6) (dec_false Shared00.factVJ6VAE4Z6IGO) (dec_true Shared00.factTF26X47AWI3S) (dec_false Shared00.factHO7QWCBHZ2VK) (dec_false Shared00.factIOEO3TVNVT5J) (dec_false factSPRIZRZZBXM5) (dec_true Shared00.factUQ752RRYFBVT) (dec_true Shared00.factGA2W32FWTYA4) (dec_false Shared00.factBOUAPUXFDJCB) (dec_true Shared00.factOWQD2UW4V7ER) (dec_true Shared00.factS64TRGGBJP6S) (dec_false Shared00.factKQ7V5K6DEPVM) (dec_false Shared00.factDT3LUYZLND3I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared00.fact2MTBVXYC5KBK, realises51⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨factP2X7L3LGB24Q, factTYP6VPEA6KK7, fact5TUO47PZOMUM, factF4SILRD7J527, fact5XCBUOO7H62X, fact3ABDHPXW6I3Y, fact44WLQOWT3VQE, factHN3WEAF7R4N2, factXF5KCNYXGEBG, factLUQVIGMZRGXP, factS44S6RCQCGIU, factBM6KYH62NJ3Y, factLTITTV3AFQ3E, factJJA2RCELJ5U3, fact55QFVAY7UQLL, factWT544TK4RMUC, factATFBRQJBFCUT, factJ4R7NBXWV6ZZ, factR4T2Q77AEV2V, factZSKP2VENLHC6, fact2QHQVCH65X4C, factBVF2BDZIHWGG, factG64KSS3WFMHO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false factP2X7L3LGB24Q) (dec_false factTYP6VPEA6KK7) (dec_true fact5TUO47PZOMUM) (dec_true factF4SILRD7J527) (dec_true fact5XCBUOO7H62X) (dec_true fact3ABDHPXW6I3Y) (dec_true fact44WLQOWT3VQE) (dec_false factHN3WEAF7R4N2) (dec_false factXF5KCNYXGEBG) (dec_true factLUQVIGMZRGXP) (dec_true factS44S6RCQCGIU) (dec_true factBM6KYH62NJ3Y) (dec_false factLTITTV3AFQ3E) (dec_false factJJA2RCELJ5U3) (dec_false fact55QFVAY7UQLL) (dec_false factWT544TK4RMUC) (dec_true factATFBRQJBFCUT) (dec_false factJ4R7NBXWV6ZZ) (dec_true factR4T2Q77AEV2V) (dec_true factZSKP2VENLHC6) (dec_false fact2QHQVCH65X4C) (dec_false factBVF2BDZIHWGG) (dec_false factG64KSS3WFMHO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855676 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary), inferInstance, factFWVCF6X7DYQC, realises80⟩
-- 00000000000010001100000: sum(open-rigid-dendrite, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨factNUKEHTTA7LDH, factKHDRYUZI7GFN, factA2OFRZTZ22CJ, factQUSDWXUDJYY3, factQE3K3SJWLFDK, factOHZT7D6NZ5QE, factDH3UIF5C7GLW, factZVX3M3PYGCQE, fact6FVR3JO2YVHQ, fact74SRPDSEWXTK, fact4VJNM6KRI2I6, fact5WDX3P5ZH5RO, fact4F45Z6JOVT4I, fact5C326FRNXYVB, fact4W3TT6RI7PGL, factZSGUBUTFDS6V, factPKW4CS3NFD36, factCEXFBOS35YN3, factQCUAU5GOZCAC, factGORZHYRIAXQ5, fact4EFLC23I7MTS, factC6N3TKFTZPVU, factGUAYMSGQSSDV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (200704 : Nat).testBit i.val) :=
  Core.mk_realises 200704 (dec_false factNUKEHTTA7LDH) (dec_false factKHDRYUZI7GFN) (dec_false factA2OFRZTZ22CJ) (dec_false factQUSDWXUDJYY3) (dec_false factQE3K3SJWLFDK) (dec_false factOHZT7D6NZ5QE) (dec_false factDH3UIF5C7GLW) (dec_false factZVX3M3PYGCQE) (dec_false fact6FVR3JO2YVHQ) (dec_false fact74SRPDSEWXTK) (dec_false fact4VJNM6KRI2I6) (dec_false fact5WDX3P5ZH5RO) (dec_true fact4F45Z6JOVT4I) (dec_false fact5C326FRNXYVB) (dec_false fact4W3TT6RI7PGL) (dec_false factZSGUBUTFDS6V) (dec_true factPKW4CS3NFD36) (dec_true factCEXFBOS35YN3) (dec_false factQCUAU5GOZCAC) (dec_false factGORZHYRIAXQ5) (dec_false fact4EFLC23I7MTS) (dec_false factC6N3TKFTZPVU) (dec_false factGUAYMSGQSSDV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, factPMFBENW4VOQZ, realises87⟩
-- 00000000000010101100100: sum(open-rigid-dendrite, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact4QMMR7WPLMEP, factNTPUEGETWYQO, factL6MX2DKBVM77, factBH45BQUEL2CZ, factP7PGCTSCPJ3A, factTHU2FZ65Z7NP, factOCW7T6LPDBX2, fact4VPK65E3BEQE, factEPBEE7SWHOAF, factANVLJTC5CSPE, fact25KOKCRSIJ54, factEDYMKTTHYDZ7, factHDHTOJIF3VMQ, factP7OG7YEKTBZW, fact4VZJYU2K5ENT, factTCAJQECD7CTT, factXC5WQGV5LCDT, factQGBRLBD76SD7, factOPHRT3FF4UXO, factRJ5OVQU7KE2X, factHGCFS6ROCGXN, factIM3LSCPG76EH, factBOJLT6RC7H2A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  Core.mk_realises 1265664 (dec_false fact4QMMR7WPLMEP) (dec_false factNTPUEGETWYQO) (dec_false factL6MX2DKBVM77) (dec_false factBH45BQUEL2CZ) (dec_false factP7PGCTSCPJ3A) (dec_false factTHU2FZ65Z7NP) (dec_false factOCW7T6LPDBX2) (dec_false fact4VPK65E3BEQE) (dec_false factEPBEE7SWHOAF) (dec_false factANVLJTC5CSPE) (dec_false fact25KOKCRSIJ54) (dec_false factEDYMKTTHYDZ7) (dec_true factHDHTOJIF3VMQ) (dec_false factP7OG7YEKTBZW) (dec_true fact4VZJYU2K5ENT) (dec_false factTCAJQECD7CTT) (dec_true factXC5WQGV5LCDT) (dec_true factQGBRLBD76SD7) (dec_false factOPHRT3FF4UXO) (dec_false factRJ5OVQU7KE2X) (dec_true factHGCFS6ROCGXN) (dec_false factIM3LSCPG76EH) (dec_false factBOJLT6RC7H2A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, factPX5TTR5JE5LR, realises91⟩
-- 00000000001010101100000: sum(closed-long-ray, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.RigidSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨factIB6FDUGZSLAJ, factWV5UWRCFXCFE, factNFII5HW3S7TU, factVTJ6UA2BTWOZ, factYSPNOZNMIZQW, factF3LH62XZWZL3, fact5WC7LXKQ66MH, factTZV32U4CCGYA, factRLD3E6WF7W5B, factK2XPOPQ6LBIL, factAF326D37IORE, factDGXBWSS34SYF, factKERSGLR27YLS, factHO5LSLUU5AIJ, factJKAN7IWINEPP, factOOOGFXKHL6IT, factZPF4FVPBRGOL, factCLA4BDF6BPH4, factTMG2U6IPHEHC, factD6AKO5LF4FUY, factQJRN24M5V6YF, factPSIEMU6NUBQE, factDSEYEIOE5ABI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (218112 : Nat).testBit i.val) :=
  Core.mk_realises 218112 (dec_false factIB6FDUGZSLAJ) (dec_false factWV5UWRCFXCFE) (dec_false factNFII5HW3S7TU) (dec_false factVTJ6UA2BTWOZ) (dec_false factYSPNOZNMIZQW) (dec_false factF3LH62XZWZL3) (dec_false fact5WC7LXKQ66MH) (dec_false factTZV32U4CCGYA) (dec_false factRLD3E6WF7W5B) (dec_false factK2XPOPQ6LBIL) (dec_true factAF326D37IORE) (dec_false factDGXBWSS34SYF) (dec_true factKERSGLR27YLS) (dec_false factHO5LSLUU5AIJ) (dec_true factJKAN7IWINEPP) (dec_false factOOOGFXKHL6IT) (dec_true factZPF4FVPBRGOL) (dec_true factCLA4BDF6BPH4) (dec_false factTMG2U6IPHEHC) (dec_false factD6AKO5LF4FUY) (dec_false factQJRN24M5V6YF) (dec_false factPSIEMU6NUBQE) (dec_false factDSEYEIOE5ABI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218112 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.LongRay) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, factMYBRHOBYQVVK, realises105⟩
-- 00000011101100111100100: product(baire-metric-c, erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)))) := ⟨fact3UF3OCEUQ7N6, fact3TNOPO6XCHDI, factMDNNS4KRDLVP, factDWF3E4X76UQB, factEX4ELRP3XFDP, factRISUFKQ7UTIG, factJU7GW5AZTMVG, factSOMDYSHYQK4I, factVPRRXWVKNJM3, factSQ4XB2XIN4QR, factISO6H4UKNWIG, factFL3TIKCHGKRZ, factBPCZNEX4LSL4, fact4VPTDHKER7HH, factMSCNBAIQGUWL, factBUKDEC2FECPE, fact4JTOH3QUE6VX, fact7R7A7GEYA2ON, factZUASBILSYILS, fact6GM4BYNEX5N6, factJB5HKW3BG6EK, factWIA4CRIVRV4D, factF4TAL7VXNH64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)) = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  Core.mk_realises 1297856 (dec_false fact3UF3OCEUQ7N6) (dec_false fact3TNOPO6XCHDI) (dec_false factMDNNS4KRDLVP) (dec_false factDWF3E4X76UQB) (dec_false factEX4ELRP3XFDP) (dec_false factRISUFKQ7UTIG) (dec_true factJU7GW5AZTMVG) (dec_true factSOMDYSHYQK4I) (dec_true factVPRRXWVKNJM3) (dec_false factSQ4XB2XIN4QR) (dec_true factISO6H4UKNWIG) (dec_true factFL3TIKCHGKRZ) (dec_false factBPCZNEX4LSL4) (dec_false fact4VPTDHKER7HH) (dec_true factMSCNBAIQGUWL) (dec_true factBUKDEC2FECPE) (dec_true fact4JTOH3QUE6VX) (dec_true fact7R7A7GEYA2ON) (dec_false factZUASBILSYILS) (dec_false fact6GM4BYNEX5N6) (dec_true factJB5HKW3BG6EK) (dec_false factWIA4CRIVRV4D) (dec_false factF4TAL7VXNH64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1297856 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (TopologyByExample.ErdosSpace)), inferInstance, factM7EBUQOR6LB2, realises121⟩
-- 00000011101101101100000: product(baire-metric-c, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact47NVNC5YWPAJ, factSLJES3O4Q64S, fact7ELK2QM3QUHE, factG7C6ZWJOASYO, factWVYSP42YY2RQ, factCP6Z2GCF53I5, factNBEDYM6YX3CZ, factF7G4IW6NC4AE, factBDHAOQIVJ3QD, factOIACHPMVVJHL, factSUSM2QRJ6LGM, factV7EVEHIUAFJL, factFDIZ3AJEXMSP, fact56W6QO65Q6UG, factJGV6LBVZD7B7, fact2VB2VJCGHIZJ, factRZRIASCKSOJV, factFNBT3EQECGGJ, factS2KO4NVFHW6B, factFJAESVL3FOA6, fact6WGVDQJESBTC, fact2YEKQYNYH67B, factE2OKCXCYJ2RJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (224704 : Nat).testBit i.val) :=
  Core.mk_realises 224704 (dec_false fact47NVNC5YWPAJ) (dec_false factSLJES3O4Q64S) (dec_false fact7ELK2QM3QUHE) (dec_false factG7C6ZWJOASYO) (dec_false factWVYSP42YY2RQ) (dec_false factCP6Z2GCF53I5) (dec_true factNBEDYM6YX3CZ) (dec_true factF7G4IW6NC4AE) (dec_true factBDHAOQIVJ3QD) (dec_false factOIACHPMVVJHL) (dec_true factSUSM2QRJ6LGM) (dec_true factV7EVEHIUAFJL) (dec_false factFDIZ3AJEXMSP) (dec_true fact56W6QO65Q6UG) (dec_true factJGV6LBVZD7B7) (dec_false fact2VB2VJCGHIZJ) (dec_true factRZRIASCKSOJV) (dec_true factFNBT3EQECGGJ) (dec_false factS2KO4NVFHW6B) (dec_false factFJAESVL3FOA6) (dec_false fact6WGVDQJESBTC) (dec_false fact2YEKQYNYH67B) (dec_false factE2OKCXCYJ2RJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224704 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, factSMFGR4GRHUNQ, realises122⟩
-- 00111100001010000011000: closed-extension(incidence-abelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) := ⟨factARSN6GSQZBEV, factXN3YVSNUSN5A, factZ4E4AGV2PDMI, fact26H35K4OECDW, factGEBBZZLBRGPQ, factUC7YB4KHYVTW, factUINEFGFH7C3S, factQWSVRW7V6JKR, factZNI756ACWC3M, factSNWF6H77M364, factR62YZG22SKNV, fact5KAXZTYREOCZ, factLFAWKSJUPPVF, factYYOAR5GOTOXT, factTMBF6S3EKUVG, factPODRSOOIZV45, factB4W2I5BTDVJ2, factRT52LQP5KDBG, factEVQUFISUXSLZ, factIWHXUEO7XHYW, fact77Q2RQZYPL7L, factV3OB6T7L3YRY, fact466ULVJ6DKQ6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) = (fun i ↦ (791612 : Nat).testBit i.val) :=
  Core.mk_realises 791612 (dec_false factARSN6GSQZBEV) (dec_false factXN3YVSNUSN5A) (dec_true factZ4E4AGV2PDMI) (dec_true fact26H35K4OECDW) (dec_true factGEBBZZLBRGPQ) (dec_true factUC7YB4KHYVTW) (dec_false factUINEFGFH7C3S) (dec_false factQWSVRW7V6JKR) (dec_false factZNI756ACWC3M) (dec_false factSNWF6H77M364) (dec_true factR62YZG22SKNV) (dec_false fact5KAXZTYREOCZ) (dec_true factLFAWKSJUPPVF) (dec_false factYYOAR5GOTOXT) (dec_false factTMBF6S3EKUVG) (dec_false factPODRSOOIZV45) (dec_false factB4W2I5BTDVJ2) (dec_false factRT52LQP5KDBG) (dec_true factEVQUFISUXSLZ) (dec_true factIWHXUEO7XHYW) (dec_false fact77Q2RQZYPL7L) (dec_false factV3OB6T7L3YRY) (dec_false fact466ULVJ6DKQ6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)), inferInstance, factVF4Y4AKZN22N, realises176⟩
-- 00000100001110001100100: sum(discrete-naturals, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (T2Space ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨factW2MYHOZKV2VB, factA5JL6I7Z2CLS, factBFU44AHXU46I, factR3X2MEVMOGIW, factRCD66MHV2YXQ, fact3KMONST2JPSS, factXQYKXSNZXQLR, factGIKBDG7P2ODK, factRIS6VGII3PF2, factPBRWP5EGCCJ6, factTFYHSRDSVP3V, factHRV5VHNYPNH6, factJ36RDSB4DQ52, factDLM2VP5IVOEL, factP7SVEO6S6C4X, factCCG5S32PF5AV, factZFYOY2EWI24E, factOJUQWG45DDCP, factEJFZCHSJKH2T, fact7B3BJ2R4EGAG, factZPGBOLOHW4BA, factNSFLBTLQLNED, factG2VU22XU5ZHU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1252384 : Nat).testBit i.val) :=
  Core.mk_realises 1252384 (dec_false factW2MYHOZKV2VB) (dec_false factA5JL6I7Z2CLS) (dec_false factBFU44AHXU46I) (dec_false factR3X2MEVMOGIW) (dec_false factRCD66MHV2YXQ) (dec_true fact3KMONST2JPSS) (dec_false factXQYKXSNZXQLR) (dec_false factGIKBDG7P2ODK) (dec_false factRIS6VGII3PF2) (dec_false factPBRWP5EGCCJ6) (dec_true factTFYHSRDSVP3V) (dec_true factHRV5VHNYPNH6) (dec_true factJ36RDSB4DQ52) (dec_false factDLM2VP5IVOEL) (dec_false factP7SVEO6S6C4X) (dec_false factCCG5S32PF5AV) (dec_true factZFYOY2EWI24E) (dec_true factOJUQWG45DDCP) (dec_false factEJFZCHSJKH2T) (dec_false fact7B3BJ2R4EGAG) (dec_true factZPGBOLOHW4BA) (dec_false factNSFLBTLQLNED) (dec_false factG2VU22XU5ZHU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252384 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, factAK35JLOA4DT2, realises191⟩
-- 11111100000010001100000: refined-rigid-tree
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidTreeRefinement.X) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidTreeRefinement.X) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidTreeRefinement.X) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidTreeRefinement.X)) ∧ (T1Space TopologyByExample.RigidTreeRefinement.X) ∧ (T2Space TopologyByExample.RigidTreeRefinement.X) ∧ (¬(CompactSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(PreconnectedSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(DiscreteTopology TopologyByExample.RigidTreeRefinement.X)) ∧ (¬(Finite TopologyByExample.RigidTreeRefinement.X)) := ⟨factF5ESVEMWXUEB, factFTVZHLICBBMP, factXZ5FNNANOLNJ, fact7V2ZUS5K5ERG, factOYW3YUZOSXFC, factS4OBAT6ALZY3, factXMRMZM7NSOA4, factLQRCS5AQPK3K, factYFXEWVCDIDGD, factFQY2M5HZ7EO2, factHDAROYGD2AD6, factQMEMUJPIWING, factOP7S5PFXY624, factUWI2LL7IE2CI, factZGM2IMLWZHZH, factKNPHXXRGDSTA, factPKOPZI6OGWCQ, factCTCT5PK4KEMK, factS7LI5KWVJ3EP, factP6ERJB36BA7H, factH5DBM4EEMRDD, fact4Q6C647Q4OJV, factM5AO7AN3XCJR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow (TopologyByExample.RigidTreeRefinement.X) = (fun i ↦ (200767 : Nat).testBit i.val) :=
  Core.mk_realises 200767 (dec_true factF5ESVEMWXUEB) (dec_true factFTVZHLICBBMP) (dec_true factXZ5FNNANOLNJ) (dec_true fact7V2ZUS5K5ERG) (dec_true factOYW3YUZOSXFC) (dec_true factS4OBAT6ALZY3) (dec_false factXMRMZM7NSOA4) (dec_false factLQRCS5AQPK3K) (dec_false factYFXEWVCDIDGD) (dec_false factFQY2M5HZ7EO2) (dec_false factHDAROYGD2AD6) (dec_false factQMEMUJPIWING) (dec_true factOP7S5PFXY624) (dec_false factUWI2LL7IE2CI) (dec_false factZGM2IMLWZHZH) (dec_false factKNPHXXRGDSTA) (dec_true factPKOPZI6OGWCQ) (dec_true factCTCT5PK4KEMK) (dec_false factS7LI5KWVJ3EP) (dec_false factP6ERJB36BA7H) (dec_false factH5DBM4EEMRDD) (dec_false fact4Q6C647Q4OJV) (dec_false factM5AO7AN3XCJR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200767 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidTreeRefinement.X), inferInstance, factT7IS5KZTVE5I, realises205⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
