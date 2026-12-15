/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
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
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster9MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrderedOrbitCountsPlus
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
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
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev spOKMVQQUOW6TM := (TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev spUTFXRNWFR34X := (TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev spJLWPFNA75JNE := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev spHUUK3JOBJKN2 := (TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev spH6G7MWIYT3ES := (TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)
private noncomputable abbrev spUKNKSSG3FTL5 := (TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev spB7BRDX6KSG4D := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp5JNPWAAU5HSM := (TopologyByExample.Appert) × (WithDiscreteTopology ℝ)
private noncomputable abbrev spLZCYURYQE23S := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spWAMEHCMOTPXM := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private noncomputable abbrev spI22K6WRRM7VA := (TopologyByExample.Appert) × (ℕ)
private theorem factKZOKDYDTDABY : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact77GRXGEKH4RP : ¬(TopologyByExample.RigidSpace (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factKZOKDYDTDABY («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2M7P2RUURLKQ : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factFPJBSD44N5BM : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ fact2M7P2RUURLKQ («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factVYPELESX7MIY : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact3J6GJOHE6C6D : ¬(TopologyByExample.CountableHomeomorphismGroup (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factVYPELESX7MIY («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factFWFTO6FIKDFZ : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factELRRF7FCBGG3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factFWFTO6FIKDFZ («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factPT2S6P2CKGQN : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factFGGIMK2RN7DF : ¬(TopologyByExample.TorsionHomeomorphismGroup (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factPT2S6P2CKGQN («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factVYSCROMUNY7X : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem factP4GEKBKPIQH4 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem fact4SQWIXIYUABC : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factVYSCROMUNY7X factP4GEKBKPIQH4 Shared01.factGA2W32FWTYA4 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h25 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h28 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h28
  have h27 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h28
    exact (inferInstance))
  exact h27
private theorem factNP4IQF6XDWSX : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h26 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h29 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factUVHLNSEAZAAW fact4SQWIXIYUABC Shared01.fact7CFA3XEKTBXX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factTAGSD2ZADQHP : TopologyByExample.CompactOpenHomeoGroup (spJLWPFNA75JNE) :=
  propLogic4PMWLDHUWOJX _ _ factNP4IQF6XDWSX («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h34 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGJ63JD6CAIDF : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h35 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h35
  have h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h33
private theorem factUIJQ3FVBW34O : ¬(TopologyByExample.HomogeneousSpace (spJLWPFNA75JNE)) :=
  have _h36 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact7ZE6C5ZM4PIP : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2MTBVXYC5KBK Shared01.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factIYGMS5GDETY6 : T0Space (spJLWPFNA75JNE) :=
  propLogic4PMWLDHUWOJX _ _ fact7ZE6C5ZM4PIP («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factGTVLKCJOPC3H : ¬(T1Space (spJLWPFNA75JNE)) :=
  have _h44 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factAMQ7RQNJ4U7Q : ¬(TopologyByExample.BihomogeneousSpace (spJLWPFNA75JNE)) :=
  propLogicNXLAYIACK4BU _ _ _ factIYGMS5GDETY6 factGTVLKCJOPC3H (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spJLWPFNA75JNE)))
private theorem factP7VAM533CKKA : ¬(T2Space (spJLWPFNA75JNE)) :=
  have _h49 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact63DSYG3AXHWK : ¬(PreirreducibleSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h53 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h54 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factVTWLSG6PIHRD : ¬(PreirreducibleSpace (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ fact63DSYG3AXHWK («conditional_rule.open-extension-hyperconnected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact7ZXX6M77SW2L : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJLWPFNA75JNE)) :=
  propLogicMOXRQAPASZVF _ _ _ factP7VAM533CKKA factVTWLSG6PIHRD (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spJLWPFNA75JNE)) (h2 := h2))
private theorem factLZ6G3FN2A6DJ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJLWPFNA75JNE)) :=
  propLogicBTI3WTX5LYSO _ _ factUIJQ3FVBW34O (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spJLWPFNA75JNE)))
private theorem factG3SJC4XOMEJJ : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3N6SY4P5KWF6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHXGCY2TARWSJ _ _ _ factG3SJC4XOMEJJ Shared01.factDT3LUYZLND3I (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factYAGTDTIDE65A : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h66 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h67 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factUVHLNSEAZAAW fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factXMB2X7RREJBG : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factYAGTDTIDE65A («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factSPIM6VA3CQOO : ¬(TopologyByExample.OpenOrbitsSpace (spJLWPFNA75JNE)) :=
  have _h71 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact3LZBQ2FJAIZR : TopologyByExample.HomeomorphismFixedPointProperty (spJLWPFNA75JNE) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2VGT7NCT52RU : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJLWPFNA75JNE)) :=
  propLogicBTI3WTX5LYSO _ _ factSPIM6VA3CQOO (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spJLWPFNA75JNE)))
private theorem factXTH3BXOMBMNL : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3NJMOD33LRSJ Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factTZE5SBIYJG4C : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJLWPFNA75JNE)) :=
  have _h80 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicQA3ETDHLA3MO _ _ factXTH3BXOMBMNL («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factTJW2J3NZXTXM : ¬(CompletelyRegularSpace (spJLWPFNA75JNE)) :=
  have _h84 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23YLSCWC2B2E : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJLWPFNA75JNE)) :=
  propLogicHSOW4744KAQM _ _ factTJW2J3NZXTXM (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spJLWPFNA75JNE)))
private theorem factFVJ4SSGI7FAU : CompactSpace (spJLWPFNA75JNE) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factPB6L7UVMUHDG : PreconnectedSpace (spJLWPFNA75JNE) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factH2STGX6A7L6J : ¬(TopologicalSpace.MetrizableSpace (spJLWPFNA75JNE)) :=
  have _h92 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factKKINX2WXBUMW : ¬(DiscreteTopology (spJLWPFNA75JNE)) :=
  have _h95 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := conditionGJ63JD6CAIDF
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem factP3E6CXJTVVSQ : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem factD65AVQDYL3GD : ¬(Finite (spJLWPFNA75JNE)) :=
  propLogicNKU4AAMQSKQG _ _ factP3E6CXJTVVSQ («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact6DTQ5IY7GHLF : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factNS7TNJQWK57P (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem factJ3AZZAXPYBT4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factXQSY6M62PGWG Shared01.factWV6UURYYNDCH (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem factXZPVJHJYVHJH : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.factGCLO5JYUA56H Shared01.factCW52WQBCEBFA (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem factS75FRNMC7QY7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ factXZPVJHJYVHJH (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem factRDMLNDUIF4AT : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factNS7TNJQWK57P (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem factYS5FYQZEPOQO : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogicCEAWPNL42FWE _ _ _ Shared01.fact4JWEU65XFI3G factRDMLNDUIF4AT (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem factO2GC3W6XZILH : Countable TopologyByExample.SierpinskiCube :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem factOAMV3DCKFK4G : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogicIILMPSK7RW6E _ _ _ factO2GC3W6XZILH Shared01.factWV6UURYYNDCH (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
private theorem factM2VBY5CY3FP5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.factGCLO5JYUA56H Shared01.factRC7LZY3NN4W3 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h120 : Nonempty Unit := inferInstance
  exact h120
private theorem factCH4MBWTNOEA6 : TopologyByExample.RigidSpace (spLZCYURYQE23S) :=
  have _h121 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h122 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER Shared01.factXADWT2GUID4E Shared01.fact4WSYKLXBZIHL («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factUVWEKLIZIAVV : TopologyByExample.FiniteHomeomorphismGroup (spLZCYURYQE23S) :=
  have _h125 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h126 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicZF5VVIBR6TYK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factMRLWKAAAPLYF factG3SJC4XOMEJJ Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factANICPWYD6OPJ : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factG3SJC4XOMEJJ (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factEW753Q4CSCJT : TopologyByExample.CountableHomeomorphismGroup (spLZCYURYQE23S) :=
  have _h131 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h132 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factKLZ5NKU754W7 factANICPWYD6OPJ Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factEE4BLFCOIC2W : TopologyByExample.AbelianHomeomorphismGroup (spLZCYURYQE23S) :=
  have _h135 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h136 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact3I7WSCRIXY7S Shared01.factXKGAJDMB4VGW Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factLRERPZQODQUQ : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factG3SJC4XOMEJJ (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factADIADEXPCI22 : TopologyByExample.TorsionHomeomorphismGroup (spLZCYURYQE23S) :=
  have _h141 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h142 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicLMLLR55AU2CK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factYWKN43VUY37S factLRERPZQODQUQ Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factC2XCQX7G7IS3 : TopologyByExample.CompactOpenHomeoGroup (spLZCYURYQE23S) :=
  have _h145 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h146 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6KX7BNVQRFFG fact4SQWIXIYUABC Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factUY3A7A6DKYRJ : ¬(TopologyByExample.HomogeneousSpace (spLZCYURYQE23S)) :=
  have _h149 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h150 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factQJLIOGCZCLF4 : ¬(TopologyByExample.BihomogeneousSpace (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factUY3A7A6DKYRJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLZCYURYQE23S)))
private theorem factG33ZMH6VT5B5 : ¬(PreconnectedSpace (spLZCYURYQE23S)) :=
  have _h156 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h157 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factZRBOYAOQGPFB : ¬(TotallySeparatedSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5DE6KOQGEZR2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spLZCYURYQE23S)) :=
  propLogicYFONIEFLNX4A _ _ _ factG33ZMH6VT5B5 factZRBOYAOQGPFB (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spLZCYURYQE23S)) (h2 := h2))
private theorem factHCB3LSXUGJZT : ¬(DiscreteTopology (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factW67D5I3XEXJE : ¬(TopologyByExample.UniquelyHomogeneousSpace (spLZCYURYQE23S)) :=
  propLogicLWJE4IVQAAPA _ _ _ factG33ZMH6VT5B5 factHCB3LSXUGJZT (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spLZCYURYQE23S)) (h2 := h2))
private theorem factIJGYOOXS2VIY : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spLZCYURYQE23S)) :=
  have _h167 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h168 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogic2I2UEC7WLPYO _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6ZK5UQVYNU3M fact3N6SY4P5KWF6 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factZKGO7SAOQAS4 : ¬(TopologyByExample.OpenOrbitsSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6AXA7WBJBYL6 : TopologyByExample.HomeomorphismFixedPointProperty (spLZCYURYQE23S) :=
  have _h173 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h174 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN Shared01.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact7YD2B2JHTAWO : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2GZKOG57PSLX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLZCYURYQE23S)) :=
  have _h179 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h180 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared01.factOJZBE3JPJAET Shared01.fact3NJMOD33LRSJ Shared01.fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER Shared01.factIOEO3TVNVT5J («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOPB42LKANLV5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factQJLIOGCZCLF4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLZCYURYQE23S)))
private theorem factFWFEXRUGJNGI : T1Space (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGXCD5IOTW6PQ Shared01.factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4BYNRBBP56EL : T2Space (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3FCIORDIKNBW Shared01.factGA2W32FWTYA4 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2KC4VX47WJNS : ¬(CompactSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factEGYOBTFCHNCF : TopologicalSpace.MetrizableSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMB24NQOEDL6 Shared01.factS64TRGGBJP6S («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOYJOYTK7ZIWN : ¬(Finite (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDT3LUYZLND3I («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factPCCPVS236OKP : T0Space (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.fact2MTBVXYC5KBK («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factGEORFBCAEQOG : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem factI2I5MRTH6M7O : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factGEORFBCAEQOG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem factWHTWB7WWYXVA : TopologyByExample.HomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factI2I5MRTH6M7O (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact5Z5MNGNK7DGG : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact7ASXJ2EDWFH4 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ Shared01.factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem factCBPUPQBNNFUG : PreconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem factBRSZJF6TDI6R : Finite Unit :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionT2MQL6PXSS4D : Nonempty TopologyByExample.FourPointCrown := by
  have h209 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionE7MDNK7HLY4E : Nonempty TopologyByExample.SierpinskiCube := by
  have h211 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h211
private theorem factAMCTKD6FPI3E : ¬(TopologyByExample.RigidSpace (spH6G7MWIYT3ES)) :=
  have _h210 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h212 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogicNACS6WE5I6RT _ _ _ Shared01.factUKA7ZSVDYNBU («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factYUFF77KSTW4U : Finite (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factWURFYKNVL554 Shared01.factNRZEHJD6EXPZ (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factXF6LIL5R4BXN : TopologyByExample.FiniteHomeomorphismGroup (spH6G7MWIYT3ES) :=
  propLogic2ONNXVYZFURY _ _ factYUFF77KSTW4U (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (spH6G7MWIYT3ES)))
private theorem factMMG7MEGTJ2F5 : TopologyByExample.CountableEndomorphisms (spH6G7MWIYT3ES) :=
  propLogicOVQ5B3QYRHE2 _ _ factYUFF77KSTW4U (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (spH6G7MWIYT3ES)))
private theorem factX47XMTNQJ5OD : TopologyByExample.CountableHomeomorphismGroup (spH6G7MWIYT3ES) :=
  propLogic2ONNXVYZFURY _ _ factMMG7MEGTJ2F5 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (spH6G7MWIYT3ES)))
private theorem fact5JIOAZZC3PQY : ¬(TopologyByExample.AbelianHomeomorphismGroup (spH6G7MWIYT3ES)) :=
  have _h223 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h224 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogicJTINVRQPEKBV _ _ _ Shared01.factNS7TNJQWK57P («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factFZVCJOEDOZD3 : TopologyByExample.TorsionHomeomorphismGroup (spH6G7MWIYT3ES) :=
  propLogic2ONNXVYZFURY _ _ factXF6LIL5R4BXN (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spH6G7MWIYT3ES)))
private theorem factCQEX2NGNXXMR : TopologyByExample.ScatteredSpace (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factCJF5HOYM4DMP Shared01.factXQSY6M62PGWG (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factF2KAL5YSHFGT : TopologyByExample.AnticompactSpace TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.FourPointCrown)))
private theorem factNL5APIU6RI2S : TopologyByExample.AnticompactSpace TopologyByExample.SierpinskiCube :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factNRZEHJD6EXPZ (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.SierpinskiCube)))
private theorem factGQIDV53FZYOD : TopologyByExample.AnticompactSpace (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ factF2KAL5YSHFGT factNL5APIU6RI2S (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factTPRV7JHFJUP3 : TopologyByExample.CompactOpenHomeoGroup (spH6G7MWIYT3ES) :=
  propLogicILAKSUV5ZV37 _ _ _ factCQEX2NGNXXMR factGQIDV53FZYOD (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (spH6G7MWIYT3ES)))
private theorem factETASS2Q26H2H : ¬(DiscreteTopology (spH6G7MWIYT3ES)) :=
  have _h240 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogicFMFBO3QBI4TO _ _ Shared01.factIVJ4QCQ6ARWV («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factRL6OSWKDD5YR : ¬(TopologyByExample.HomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factCQEX2NGNXXMR factETASS2Q26H2H (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spH6G7MWIYT3ES)))
private theorem fact6BJKTDDSLZQM : T0Space (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.factGCLO5JYUA56H (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factTCRW4K7BASHN : ¬(T1Space (spH6G7MWIYT3ES)) :=
  have _h247 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h248 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factFZTU7MRSHAVA : ¬(TopologyByExample.BihomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogicNXLAYIACK4BU _ _ _ fact6BJKTDDSLZQM factTCRW4K7BASHN (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spH6G7MWIYT3ES)))
private theorem factOQSPH2RS5AQP : ¬(TopologyByExample.SemiregularSpace (spH6G7MWIYT3ES)) :=
  have _h253 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h254 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.product-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factSNDNOE5QB56S : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogicMOXRQAPASZVF _ _ _ factTCRW4K7BASHN factOQSPH2RS5AQP (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spH6G7MWIYT3ES)) (h2 := h2))
private theorem factTT3QMCP7JGH3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogicBTI3WTX5LYSO _ _ factRL6OSWKDD5YR (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spH6G7MWIYT3ES)))
private theorem factJTVRDH7EWKPY : TopologyByExample.FinitelyManyOrbitsSpace (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factL2OVGAPPLGFR Shared01.factILKWPTL2P7IH (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact5F2AHJFLNE6A : ¬(TopologyByExample.OpenOrbitsSpace (spH6G7MWIYT3ES)) :=
  propLogic7P4VMALEVM6E _ _ _ factCQEX2NGNXXMR factETASS2Q26H2H (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spH6G7MWIYT3ES)))
private theorem factBTNAPMX5FBER : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spH6G7MWIYT3ES)) :=
  have _h264 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h265 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogicNACS6WE5I6RT _ _ _ Shared01.factXYBZ3O7LXMQV («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factZRBWCZZUB3NR : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogicBTI3WTX5LYSO _ _ fact5F2AHJFLNE6A (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spH6G7MWIYT3ES)))
private theorem fact4MABQVHTR2AN : Countable TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem factWPF54K2DNOLG : Countable (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ fact4MABQVHTR2AN factO2GC3W6XZILH (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factLEVCXQP7RJLO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spH6G7MWIYT3ES)) :=
  propLogicIILMPSK7RW6E _ _ _ factWPF54K2DNOLG factETASS2Q26H2H (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (spH6G7MWIYT3ES)) (h2 := h2))
private theorem factCPYIE3YB4ZSG : ¬(CompletelyRegularSpace (spH6G7MWIYT3ES)) :=
  have _h277 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h278 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factU62RGKCSMY4T : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spH6G7MWIYT3ES)) :=
  propLogicHSOW4744KAQM _ _ factCPYIE3YB4ZSG (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spH6G7MWIYT3ES)))
private theorem factYX4RNVNKC7SY : ¬(T2Space (spH6G7MWIYT3ES)) :=
  have _h282 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h283 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factCMBLMALBLLUX : CompactSpace (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZYAIY5AKYIML Shared01.factHFXPN4PNM25W (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factSUEW4VTLEZE4 : PreconnectedSpace (spH6G7MWIYT3ES) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factUM2HW7JKITDA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factXKYP7VAUTOF3 : ¬(TopologicalSpace.MetrizableSpace (spH6G7MWIYT3ES)) :=
  have _h290 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h291 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMSTLCRRLGM5K («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem factPSYNUL4IZGNF : ¬(TopologyByExample.RigidSpace (spWAMEHCMOTPXM)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factUKA7ZSVDYNBU («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact2DZNHHLSYH3Y : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionV6Z5A7AKJSVN : Nontrivial TopologyByExample.FourPointCrown := by
  have h298 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h298
private theorem factVE35WTLZIBDK : TopologyByExample.FiniteHomeomorphismGroup (spWAMEHCMOTPXM) :=
  have _h299 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h300 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT fact2DZNHHLSYH3Y Shared01.factMRLWKAAAPLYF («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factQ7FDXYDT2IEO : TopologyByExample.CountableEndomorphisms TopologyByExample.FourPointCrown :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factWURFYKNVL554 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.FourPointCrown)))
private theorem factHYKIANKDYLYO : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ factQ7FDXYDT2IEO (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
private theorem fact6UBESIYSSQ3N : TopologyByExample.CountableHomeomorphismGroup (spWAMEHCMOTPXM) :=
  have _h307 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h308 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT factHYKIANKDYLYO Shared01.factKLZ5NKU754W7 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factHGLFX3G4MJWL : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem factNWKSTCHIULGK : TopologyByExample.AbelianHomeomorphismGroup (spWAMEHCMOTPXM) :=
  have _h311 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h312 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT factHGLFX3G4MJWL Shared01.fact3I7WSCRIXY7S («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factNJUNQZ2YFFGK : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ fact2DZNHHLSYH3Y (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
private theorem factBLQKNGUHOMNG : TopologyByExample.TorsionHomeomorphismGroup (spWAMEHCMOTPXM) :=
  have _h317 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h318 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT factNJUNQZ2YFFGK Shared01.factYWKN43VUY37S («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factQPA6FDTZLZ3L : TopologyByExample.CompactOpenHomeoGroup (spWAMEHCMOTPXM) :=
  have _h321 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h322 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT Shared01.factYGHIXWDPNMXY Shared01.fact6KX7BNVQRFFG («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factHPGP772AQPI3 : ¬(TopologyByExample.HomogeneousSpace (spWAMEHCMOTPXM)) :=
  have _h325 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h326 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factE3YT4DJNBXFI : T0Space (spWAMEHCMOTPXM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factR6H6BPUQRKK2 : ¬(T1Space (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factSRS76NKTHWRA : ¬(TopologyByExample.BihomogeneousSpace (spWAMEHCMOTPXM)) :=
  propLogicNXLAYIACK4BU _ _ _ factE3YT4DJNBXFI factR6H6BPUQRKK2 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spWAMEHCMOTPXM)))
private theorem factFUU3MPHGF2MM : ¬(TopologyByExample.SemiregularSpace (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factSPANT36CNRRV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spWAMEHCMOTPXM)) :=
  propLogicMOXRQAPASZVF _ _ _ factR6H6BPUQRKK2 factFUU3MPHGF2MM (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spWAMEHCMOTPXM)) (h2 := h2))
private theorem factR2LGXWBLHOMS : ¬(PreconnectedSpace (spWAMEHCMOTPXM)) :=
  have _h340 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h341 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factZEBJCS5SD53G : ¬(DiscreteTopology (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factSISWGYBW6GZ4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spWAMEHCMOTPXM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factR2LGXWBLHOMS factZEBJCS5SD53G (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spWAMEHCMOTPXM)) (h2 := h2))
private theorem fact4XQXQVAQ6DSF : TopologyByExample.FinitelyManyOrbitsSpace (spWAMEHCMOTPXM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factL2OVGAPPLGFR Shared01.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factXTWICPCTIEIM : ¬(TopologyByExample.OpenOrbitsSpace (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factYARPO7SUGIYW : TopologyByExample.HomeomorphismFixedPointProperty (spWAMEHCMOTPXM) :=
  have _h351 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h352 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.fact6RO6MRN2JPXT Shared01.factVI2MFZXAHSYN («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factPDDWMBZTZQQT : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factVTL2EYDWFZZX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWAMEHCMOTPXM)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factBZ6KLZQAS5QG Shared01.factOKPNDP4FG3A3 Shared01.factCJF5HOYM4DMP Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factH3MNIV65HFWH : ¬(CompletelyRegularSpace (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factEEUAWTDKXYGZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWAMEHCMOTPXM)) :=
  propLogicHSOW4744KAQM _ _ factH3MNIV65HFWH (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spWAMEHCMOTPXM)))
private theorem fact5JEW73IMSYUQ : ¬(T2Space (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factYR2LFSP4EI64 : CompactSpace (spWAMEHCMOTPXM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZYAIY5AKYIML Shared01.factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factWITGPBMYW6UA : ¬(TopologicalSpace.MetrizableSpace (spWAMEHCMOTPXM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factXUOAEAMIUUCT : Finite (spWAMEHCMOTPXM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWURFYKNVL554 factBRSZJF6TDI6R («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem factA66YXWCH26SL : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
private theorem factO3DJVCGIHRQY : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
private theorem factP3XD7JAP36L4 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factO3DJVCGIHRQY (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact4PON6NPAMEL2 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
private theorem fact3UMRJMKD6HFU : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ fact4PON6NPAMEL2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factZP5WLMVZDTUU : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ fact3UMRJMKD6HFU (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact2TEXTFHNFIHL : ¬(TopologyByExample.RigidSpace TopologyByExample.FranklinRajagopalan) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factA66YXWCH26SL factP3XD7JAP36L4 factZP5WLMVZDTUU (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact2DXADOVNGOBV : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ fact2TEXTFHNFIHL («conditional_rule.one-point-compactification-rigid» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factH7BGGTJFV6PH : ¬(TopologyByExample.RigidSpace (spUTFXRNWFR34X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact2DXADOVNGOBV («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factR7NK6W53YBFP : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
private theorem factUDYQIJC4EZMD : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogicBTI3WTX5LYSO _ _ factR7NK6W53YBFP (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factTAEN7FEVN4NR : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factA66YXWCH26SL factP3XD7JAP36L4 factUDYQIJC4EZMD (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact6MTAN2N6HMVT : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factTAEN7FEVN4NR («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact3GJTZG4R664H : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUTFXRNWFR34X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact6MTAN2N6HMVT («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTHXCEZCHINTB : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
private theorem factT7CLZUDIM7A7 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogicNA4FZDH3CX7X _ _ _ factO3DJVCGIHRQY factTHXCEZCHINTB (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factQBO2IOG4SO7H : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogicDYFBLI66A5FD _ _ _ _ factT7CLZUDIM7A7 factA66YXWCH26SL factUDYQIJC4EZMD (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact3QDULESTHUAO : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factQBO2IOG4SO7H («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factGLRBJSHTVS7A : ¬(TopologyByExample.CountableHomeomorphismGroup (spUTFXRNWFR34X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact3QDULESTHUAO («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factPVIPQXVN4HO7 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogicDYFBLI66A5FD _ _ _ _ factA66YXWCH26SL factP3XD7JAP36L4 factUDYQIJC4EZMD (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact2UUNCMW4QKJZ : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factPVIPQXVN4HO7 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factKYLMBPUIIQN5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUTFXRNWFR34X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact2UUNCMW4QKJZ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factF73EHX7UTWEO : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ factT7CLZUDIM7A7 factA66YXWCH26SL factUDYQIJC4EZMD (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factPUKNBH6SHHNK : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factF73EHX7UTWEO («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factBLZGMUUZ4UQD : ¬(TopologyByExample.TorsionHomeomorphismGroup (spUTFXRNWFR34X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factPUKNBH6SHHNK («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factIOXQCF5P3DU3 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ factA66YXWCH26SL («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factUHLZDWRV57MZ : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ factP3XD7JAP36L4 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factFIFVCM6HPC2M : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicVXPYTCAQVOBL _ _ _ factIOXQCF5P3DU3 factUHLZDWRV57MZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factO445VATANYZJ : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factEIYDYXU2YZQM : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogicEKXBWKHCEO2D _ _ _ factO3DJVCGIHRQY factTHXCEZCHINTB («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factQFVWAUSSNLCD : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompactFranklinRajagopalan :=
  propLogicB6XQEAJICZUX _ _ _ factO445VATANYZJ factEIYDYXU2YZQM (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIYZ54657UTJD : Nontrivial TopologyByExample.SierpinskiCube := by
  have h423 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL5C2AOWYQXJT : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h425 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h425
private theorem factB4JCPUWMINQM : TopologyByExample.CompactOpenHomeoGroup (spUTFXRNWFR34X) :=
  have _h424 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h426 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factUM2HW7JKITDA factFIFVCM6HPC2M Shared01.fact7YO3HVWYXSFN factQFVWAUSSNLCD («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact53JO7DV57LP4 : ¬(TopologyByExample.HomogeneousSpace (spUTFXRNWFR34X)) :=
  have _h429 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h430 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factUM2HW7JKITDA factFIFVCM6HPC2M («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact4CSQNQZMH7PG : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2ONNXVYZFURY _ _ factA66YXWCH26SL (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factDBZHKDTVMXFZ : T0Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ fact4CSQNQZMH7PG («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factENFUEQBUFCZ2 : T0Space (spUTFXRNWFR34X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGCLO5JYUA56H factDBZHKDTVMXFZ («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact5U6XOWDQKKYQ : ¬(T1Space (spUTFXRNWFR34X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCW52WQBCEBFA («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact7GR5LGB3WSD4 : ¬(TopologyByExample.BihomogeneousSpace (spUTFXRNWFR34X)) :=
  propLogicNXLAYIACK4BU _ _ _ factENFUEQBUFCZ2 fact5U6XOWDQKKYQ (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spUTFXRNWFR34X)))
private theorem factN2PG2RVXHBOO : ¬(TopologyByExample.SemiregularSpace (spUTFXRNWFR34X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWOPOB6LCRB76 («conditional_rule.sum-semiregular» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factYNTPWJUUJAJO : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUTFXRNWFR34X)) :=
  propLogicMOXRQAPASZVF _ _ _ fact5U6XOWDQKKYQ factN2PG2RVXHBOO (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spUTFXRNWFR34X)) (h2 := h2))
private theorem factDRPTJ7RUWYAY : ¬(PreconnectedSpace (spUTFXRNWFR34X)) :=
  have _h448 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  have _h449 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factQOQXZZOVGFUW : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicAHLBXSEGHYIE _ _ factR7NK6W53YBFP («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factKH5YW5WY5DNO : ¬(DiscreteTopology (spUTFXRNWFR34X)) :=
  propLogicEORSNBC7IGRK _ _ _ factQOQXZZOVGFUW («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact3TYUJEQC6N27 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUTFXRNWFR34X)) :=
  propLogicLWJE4IVQAAPA _ _ _ factDRPTJ7RUWYAY factKH5YW5WY5DNO (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spUTFXRNWFR34X)) (h2 := h2))
private theorem factDE6JH3X5INBY : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
private theorem factASWGJKN5QULD : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factDE6JH3X5INBY (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factLI4EX7QI3YQI : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic2ONNXVYZFURY _ _ factASWGJKN5QULD (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factPQ3IAIRW3SDH : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogicOVQ5B3QYRHE2 _ _ factLI4EX7QI3YQI (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
private theorem factIM2QXKUWKMXY : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factASWGJKN5QULD factR7NK6W53YBFP (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factTQD4FJBNEJDB : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogicYBXLQPAK6EFF _ _ _ factPQ3IAIRW3SDH factIM2QXKUWKMXY (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
private theorem factUCYSN5MEYTZK : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic65OWCPMFE6TS _ _ factTQD4FJBNEJDB («conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factRX3XRJEYUZA6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic7P4VMALEVM6E _ _ _ factIOXQCF5P3DU3 factUCYSN5MEYTZK (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factLI62K3AYNMSB : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spUTFXRNWFR34X)) :=
  have _h471 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h472 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.factUM2HW7JKITDA factFIFVCM6HPC2M factRX3XRJEYUZA6 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact5CTYXB2P3DKJ : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic7P4VMALEVM6E _ _ _ factIOXQCF5P3DU3 factQOQXZZOVGFUW (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factAMXM2CCL2ODF : ¬(TopologyByExample.OpenOrbitsSpace (spUTFXRNWFR34X)) :=
  propLogicEORSNBC7IGRK _ _ _ fact5CTYXB2P3DKJ («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factCF72MEXA2SZJ : TopologyByExample.HomeomorphismFixedPointProperty (spUTFXRNWFR34X) :=
  have _h479 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h480 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factUM2HW7JKITDA factFIFVCM6HPC2M Shared01.fact4JWEU65XFI3G («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factD5DCL3F7LKUP : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicBTI3WTX5LYSO _ _ fact5CTYXB2P3DKJ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factBITW55VYHAMB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUTFXRNWFR34X)) :=
  propLogicEORSNBC7IGRK _ _ _ factD5DCL3F7LKUP («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factYYR34233Y56M : TopologicalSpace.SeparableSpace TopologyByExample.SierpinskiCube :=
  propLogic2ONNXVYZFURY _ _ Shared01.factNGA6SYZUZGCU (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SierpinskiCube)))
private theorem factEQCBW64HFZFP : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
private theorem factRHFU2UAJOLJB : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ factEQCBW64HFZFP («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factZGSK2KVEBR22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUTFXRNWFR34X)) :=
  have _h491 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h492 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ factYYR34233Y56M factRHFU2UAJOLJB Shared01.factUM2HW7JKITDA factFIFVCM6HPC2M factOAMV3DCKFK4G («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact5OWKX2BRJLJK : ¬(CompletelyRegularSpace (spUTFXRNWFR34X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTV67VG7S66HP («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factWXTTC2EZ4W6E : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUTFXRNWFR34X)) :=
  propLogicHSOW4744KAQM _ _ fact5OWKX2BRJLJK (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spUTFXRNWFR34X)))
private theorem factZXZ5KT5JRKG4 : ¬(T2Space (spUTFXRNWFR34X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRC7LZY3NN4W3 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact4VBU3AG7EXHC : CompactSpace (spUTFXRNWFR34X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHFXPN4PNM25W factO445VATANYZJ («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factUK6N566DNC6N : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ fact4PON6NPAMEL2 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factSE22TKL353DF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ factUK6N566DNC6N (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factSAJM2Z42GKVT : ¬(TopologicalSpace.MetrizableSpace (spUTFXRNWFR34X)) :=
  propLogicEORSNBC7IGRK _ _ _ factSE22TKL353DF («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factEYHHGNDKLI7M : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic65OWCPMFE6TS _ _ factUDYQIJC4EZMD («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factOTVMJJMFI3OB : ¬(Finite (spUTFXRNWFR34X)) :=
  propLogicEORSNBC7IGRK _ _ _ factEYHHGNDKLI7M («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTDJU65K2RPD3 : ¬(TopologyByExample.RigidSpace (spUKNKSSG3FTL5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factFQVDMET7BHA5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUKNKSSG3FTL5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact2EX6GJDJ4RCM : ¬(TopologyByExample.CountableHomeomorphismGroup (spUKNKSSG3FTL5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factTTHMQQRTRS37 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUKNKSSG3FTL5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factTQXRZATPCEID : ¬(TopologyByExample.TorsionHomeomorphismGroup (spUKNKSSG3FTL5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25XC75I46JMY : Nonempty TopologyByExample.Appert := by
  have h524 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h524
private theorem factDDXHONAQC5GT : TopologyByExample.CompactOpenHomeoGroup (spUKNKSSG3FTL5) :=
  have _h523 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h525 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factLHVJKFA2SPL5 fact4SQWIXIYUABC Shared01.fact4P7GVYFV67LX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factMFRZGZBJFIDM : ¬(TopologyByExample.HomogeneousSpace (spUKNKSSG3FTL5)) :=
  have _h528 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h529 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factLHVJKFA2SPL5 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact7ZTB63O6PVGD : ¬(TopologyByExample.BihomogeneousSpace (spUKNKSSG3FTL5)) :=
  propLogicHSOW4744KAQM _ _ factMFRZGZBJFIDM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spUKNKSSG3FTL5)))
private theorem fact3JE3NJMCANXN : ¬(PreconnectedSpace (spUKNKSSG3FTL5)) :=
  have _h535 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h536 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factTELKFL6WC3RP : ¬(TotallySeparatedSpace (spUKNKSSG3FTL5)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factS6CMDNXC5Z3I : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUKNKSSG3FTL5)) :=
  propLogicYFONIEFLNX4A _ _ _ fact3JE3NJMCANXN factTELKFL6WC3RP (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spUKNKSSG3FTL5)) (h2 := h2))
private theorem factTMOSPNCXL46W : ¬(DiscreteTopology (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factYLQ5CM6SLSF4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUKNKSSG3FTL5)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact3JE3NJMCANXN factTMOSPNCXL46W (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spUKNKSSG3FTL5)) (h2 := h2))
private theorem factPXJOLG7VQCA5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spUKNKSSG3FTL5)) :=
  have _h546 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h547 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factLHVJKFA2SPL5 fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factP5H7HOKMO4QD : ¬(TopologyByExample.OpenOrbitsSpace (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGRELI2UT72IV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factTF26X47AWI3S : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogicZAO4KPUPURWI _ _ _ Shared01.fact4WSYKLXBZIHL Shared01.factA32YXRXOM3BS (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem factBDTCVDQIIGQ3 : TopologyByExample.HomeomorphismFixedPointProperty (spUKNKSSG3FTL5) :=
  have _h554 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h555 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factLHVJKFA2SPL5 factTF26X47AWI3S («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factZQMYOKC2V6VY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGI2Y2U7SECL («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact2J7WOQK2JYTR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUKNKSSG3FTL5)) :=
  have _h560 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h561 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicCRYVWUOXSLIU _ _ _ _ _ _ _ _ _ _ _ Shared01.fact3NJMOD33LRSJ Shared01.factC4IN6O5PSUGY Shared01.factOWQD2UW4V7ER Shared01.factLHVJKFA2SPL5 Shared01.factEJQDWYBDXODJ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factEK5CTVKSRUD7 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factNCR7YA2I3AZR : TopologyByExample.CountablePiCharacter TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factEK5CTVKSRUD7 (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factO5BISUPTABBL : TopologyByExample.CountablePiCharacter (spUKNKSSG3FTL5) :=
  propLogicWZFWVUAVDWQS _ _ _ factNCR7YA2I3AZR Shared01.factDCWIV3OHJMVX («conditional_rule.sum-countable-pi-character» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact6MKWSRRC6KDX : ¬(FirstCountableTopology (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDPHU4IORFAVP («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factWQVUAGEMWCFJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUKNKSSG3FTL5)) :=
  propLogicPO62FX7M2V75 _ _ _ factO5BISUPTABBL fact6MKWSRRC6KDX (fun _ _ ↦ «conditional_rule.group-countable-pi-character-implies-first-countable» (X := (spUKNKSSG3FTL5)))
private theorem factUN6JUPZ4U5EL : T1Space (spUKNKSSG3FTL5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUQ752RRYFBVT Shared01.fact3XCEXMARS2QN («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factGLHXQPSFZIAI : T2Space (spUKNKSSG3FTL5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGA2W32FWTYA4 Shared01.factG2RMWR4NNPVS («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact5ZTZ3UW3A4ZN : ¬(CompactSpace (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factFRNBESBMIJCX : ¬(TopologicalSpace.MetrizableSpace (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact5WQLLGKJUFOR : ¬(Finite (spUKNKSSG3FTL5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factQ2M65NCTWGYK : T0Space (spUKNKSSG3FTL5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2MTBVXYC5KBK Shared01.factQ4JIYQXSO2LS («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem factCHX55HJ7VZJG : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem factOSZOYPFQBQZ3 : ¬(TopologyByExample.RigidSpace (spOKMVQQUOW6TM)) :=
  propLogicNACS6WE5I6RT _ _ _ factCHX55HJ7VZJG («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factQRK6OKABC435 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spOKMVQQUOW6TM)) :=
  propLogicJTINVRQPEKBV _ _ _ fact6MTAN2N6HMVT («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factUQPIBE5UOTRA : ¬(TopologyByExample.CountableHomeomorphismGroup (spOKMVQQUOW6TM)) :=
  propLogicJTINVRQPEKBV _ _ _ fact3QDULESTHUAO («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factSBXETQ5PRJ3X : ¬(TopologyByExample.AbelianHomeomorphismGroup (spOKMVQQUOW6TM)) :=
  propLogicJTINVRQPEKBV _ _ _ fact2UUNCMW4QKJZ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact23I2KHBYF3YE : ¬(TopologyByExample.TorsionHomeomorphismGroup (spOKMVQQUOW6TM)) :=
  propLogicJTINVRQPEKBV _ _ _ factPUKNBH6SHHNK («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factB455A4ID6JH2 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem factEBSWG6JQ4BLC : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem factNRUA6YPAACKN : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact43CIMYUXFNVP : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact4B6LL335BGKW : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BucketHandle.Space :=
  propLogicB6XQEAJICZUX _ _ _ factEBSWG6JQ4BLC fact43CIMYUXFNVP (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGMGSH5UMNMV : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h600 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h600
private theorem factCRRBZMEVPZ2L : TopologyByExample.CompactOpenHomeoGroup (spOKMVQQUOW6TM) :=
  have _h601 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h602 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ factB455A4ID6JH2 factFIFVCM6HPC2M fact4B6LL335BGKW factQFVWAUSSNLCD («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factEYJJW56PYAPI : ¬(TopologyByExample.HomogeneousSpace (spOKMVQQUOW6TM)) :=
  have _h605 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h606 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factB455A4ID6JH2 factFIFVCM6HPC2M («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factDH7FRWROF2KB : ¬(TopologyByExample.BihomogeneousSpace (spOKMVQQUOW6TM)) :=
  propLogicHSOW4744KAQM _ _ factEYJJW56PYAPI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spOKMVQQUOW6TM)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYRPAVMEHOXME : Nonempty TopologyByExample.BucketHandle.Space := by
  have h612 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h612
private theorem factSZUUBYZ4AWRR : ¬(PreconnectedSpace (spOKMVQQUOW6TM)) :=
  have _h613 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h614 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factIKAOX4UUVOP3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem factAQISRF3RO52I : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factIKAOX4UUVOP3 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factNXTPVST2JB5V : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAQISRF3RO52I (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factXJNZA7MYO5QM : ¬(TotallySeparatedSpace (spOKMVQQUOW6TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNXTPVST2JB5V («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factRSX74DYPMD7E : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spOKMVQQUOW6TM)) :=
  propLogicYFONIEFLNX4A _ _ _ factSZUUBYZ4AWRR factXJNZA7MYO5QM (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spOKMVQQUOW6TM)) (h2 := h2))
private theorem fact6W2JIJCMZYKB : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem factP4SQVZXYNWGZ : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ fact6W2JIJCMZYKB (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factRKVTY5TJUOHO : ¬(DiscreteTopology (spOKMVQQUOW6TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factP4SQVZXYNWGZ («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factICRJV6SYURG5 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spOKMVQQUOW6TM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factSZUUBYZ4AWRR factRKVTY5TJUOHO (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spOKMVQQUOW6TM)) (h2 := h2))
private theorem factJE6KOCFFDBFF : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spOKMVQQUOW6TM)) :=
  have _h630 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h631 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicNBBD4STOB2LB _ _ _ _ factB455A4ID6JH2 factFIFVCM6HPC2M factRX3XRJEYUZA6 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factP6VF7SKVYNK2 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem factLGDQGF67CCJK : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factB455A4ID6JH2 factP6VF7SKVYNK2 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factIEH4TH4K4JZJ : ¬(TopologyByExample.OpenOrbitsSpace (spOKMVQQUOW6TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLGDQGF67CCJK («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact4VM65YVNSZMI : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem factWSRSO5KAKY2W : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ fact4VM65YVNSZMI (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factRAWKR7FG5VRX : TopologyByExample.HomeomorphismFixedPointProperty (spOKMVQQUOW6TM) :=
  have _h640 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h641 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicV6SBFFCWOE6F _ _ _ _ factB455A4ID6JH2 factFIFVCM6HPC2M factWSRSO5KAKY2W («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factRPRMRTNEBVLL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factLGDQGF67CCJK (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factRLUEIOVZNKTD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spOKMVQQUOW6TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRPRMRTNEBVLL («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factLVPXP7RK2KSF : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem factSPWEUUAAIKAH : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHCHBSJV7XT5M : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factLVPXP7RK2KSF factLGDQGF67CCJK (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factM2A7AHLM7CKG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOKMVQQUOW6TM)) :=
  have _h652 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h653 : Nonempty TopologyByExample.CompactFranklinRajagopalan := conditionL5C2AOWYQXJT
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ factSPWEUUAAIKAH factRHFU2UAJOLJB factB455A4ID6JH2 factFIFVCM6HPC2M factHCHBSJV7XT5M («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact2PTWVBL4V5AZ : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factETCHMXWQ5ZSL : TopologyByExample.CountablePiCharacter TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2PTWVBL4V5AZ (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factGP3PESIKI3BV : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan :=
  propLogicNA4FZDH3CX7X _ _ _ factA66YXWCH26SL factEQCBW64HFZFP (fun _ _ ↦ «conditional_rule.scattered-separable-implies-countable-pi-weight» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factYYPLACIKMVF3 : TopologyByExample.CountablePiWeight TopologyByExample.CompactFranklinRajagopalan :=
  propLogicQM2ZADIZB74N _ _ factGP3PESIKI3BV («conditional_rule.one-point-compactification-countable-pi-weight» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factKQWAAJNYIWMP : TopologyByExample.CountablePiCharacter TopologyByExample.CompactFranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factYYPLACIKMVF3 (fun _ ↦ «conditional_rule.countable-pi-weight-implies-countable-pi-character» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factXNRDWAJKMJYV : TopologyByExample.CountablePiCharacter (spOKMVQQUOW6TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factETCHMXWQ5ZSL factKQWAAJNYIWMP («conditional_rule.sum-countable-pi-character» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact6NH4QYKVK46R : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicTEVUGE4BC52B _ _ _ factP3XD7JAP36L4 factIM2QXKUWKMXY («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem factVMFOYHXZ3I5Q : ¬(FirstCountableTopology (spOKMVQQUOW6TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact6NH4QYKVK46R («conditional_rule.sum-first-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factVYMNYL3NYRQ4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOKMVQQUOW6TM)) :=
  propLogicPO62FX7M2V75 _ _ _ factXNRDWAJKMJYV factVMFOYHXZ3I5Q (fun _ _ ↦ «conditional_rule.group-countable-pi-character-implies-first-countable» (X := (spOKMVQQUOW6TM)))
private theorem fact7URDSSAG2TM4 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact43CIMYUXFNVP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factIIVGT5R7MFHG : T1Space (spOKMVQQUOW6TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7URDSSAG2TM4 factUHLZDWRV57MZ («conditional_rule.sum-t1» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact56EJ4CJAFQCZ : T2Space (spOKMVQQUOW6TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact43CIMYUXFNVP factEIYDYXU2YZQM («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factLMQCJW4NJJN2 : CompactSpace (spOKMVQQUOW6TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factEBSWG6JQ4BLC factO445VATANYZJ («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factTGBKNHAGN2RE : ¬(TopologicalSpace.MetrizableSpace (spOKMVQQUOW6TM)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSE22TKL353DF («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factZ6LQ47EQJG3A : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem factZVL22WAS2YCP : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factZ6LQ47EQJG3A (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHVK3HWDK7EEW : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZVL22WAS2YCP (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factIC7INMQGXDYP : ¬(Finite (spOKMVQQUOW6TM)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHVK3HWDK7EEW («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factVX3GQV7RF4BM : T0Space TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ fact4VM65YVNSZMI (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factAVXAJ4KCGNDF : T0Space (spOKMVQQUOW6TM) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVX3GQV7RF4BM factDBZHKDTVMXFZ («conditional_rule.sum-t0» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem factEEIZJOPVZ2NE : ¬(TopologyByExample.RigidSpace (spHUUK3JOBJKN2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact3PQK5JJRAGWD : ¬(TopologyByExample.FiniteHomeomorphismGroup (spHUUK3JOBJKN2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact4WBYYL2SKSRL : ¬(TopologyByExample.CountableHomeomorphismGroup (spHUUK3JOBJKN2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factJLGFCFMUYMVC : ¬(TopologyByExample.AbelianHomeomorphismGroup (spHUUK3JOBJKN2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact3KLBEJRKBBX6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spHUUK3JOBJKN2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factRSR6YVTF5JVO : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem factTBILCVGP7LOL : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem factW6X6FWD3AAI6 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem factXOP7ZDVEWCJ4 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicB6XQEAJICZUX _ _ _ factTBILCVGP7LOL factW6X6FWD3AAI6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKOCDIH2YLFJI : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := by
  have h706 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nontrivial
  exact h706
private theorem fact6AYPI3EZ3YON : TopologyByExample.CompactOpenHomeoGroup (spHUUK3JOBJKN2) :=
  have _h707 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := conditionKOCDIH2YLFJI
  have _h708 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogic75U42VJDZFPT _ _ _ _ _ factRSR6YVTF5JVO Shared01.factLHVJKFA2SPL5 factXOP7ZDVEWCJ4 Shared01.fact4P7GVYFV67LX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factY3ZCDAGRYXGW : ¬(TopologyByExample.HomogeneousSpace (spHUUK3JOBJKN2)) :=
  have _h711 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := conditionKOCDIH2YLFJI
  have _h712 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factRSR6YVTF5JVO Shared01.factLHVJKFA2SPL5 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factK7TJ74Z5HDRK : ¬(TopologyByExample.BihomogeneousSpace (spHUUK3JOBJKN2)) :=
  propLogicHSOW4744KAQM _ _ factY3ZCDAGRYXGW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHUUK3JOBJKN2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTJUT3RHT7TOE : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := by
  have h718 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.nonempty
  exact h718
private theorem factD5PM5HAM7EP4 : ¬(PreconnectedSpace (spHUUK3JOBJKN2)) :=
  have _h719 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := conditionTJUT3RHT7TOE
  have _h720 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factSE4XMOP3YACR : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.closedLongRayCPlus_not_totallyPathDisconnectedSpace
private theorem factWHU6UD6Z7LXA : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factSE4XMOP3YACR (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factW3QXHBTX4BGG : ¬(TotallySeparatedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWHU6UD6Z7LXA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factP6YIPFPWNDOU : ¬(TotallySeparatedSpace (spHUUK3JOBJKN2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factW3QXHBTX4BGG («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factTKNII5IOZVVT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spHUUK3JOBJKN2)) :=
  propLogicYFONIEFLNX4A _ _ _ factD5PM5HAM7EP4 factP6YIPFPWNDOU (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spHUUK3JOBJKN2)) (h2 := h2))
private theorem factFO24REYRZZI6 : ¬(DiscreteTopology (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factMA4QB7JCJD5V : ¬(TopologyByExample.UniquelyHomogeneousSpace (spHUUK3JOBJKN2)) :=
  propLogicLWJE4IVQAAPA _ _ _ factD5PM5HAM7EP4 factFO24REYRZZI6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spHUUK3JOBJKN2)) (h2 := h2))
private theorem factPKASFH5B7AI6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_finitelyManyOrbits
private theorem factXCQCAZVKOEXS : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spHUUK3JOBJKN2)) :=
  have _h734 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := conditionKOCDIH2YLFJI
  have _h735 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicNBBD4STOB2LB _ _ _ _ factRSR6YVTF5JVO Shared01.factLHVJKFA2SPL5 factPKASFH5B7AI6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact7E5IGKM3NE7N : ¬(TopologyByExample.OpenOrbitsSpace (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGRELI2UT72IV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact3GVUONQSED34 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZIXKBVWN5HRT : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h743 : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := conditionTJUT3RHT7TOE
    have h744 : (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder) := by
      clear * - h743
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      let : Nonempty TopologyByExample.ClosedLongRayCPlus.Space := h743
      intro h1 h2
      let : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
      | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder)
    have h742 : ∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder := propLogicB6XQEAJICZUX (CompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) factTBILCVGP7LOL fact3GVUONQSED34 h744
    exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVKQA5DYFS5G6 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h745 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space)
    have h741 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space := propLogicIRMZMUXRMMDI (∃ o : CompleteLinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (TopologyByExample.FixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space) factRSR6YVTF5JVO factZIXKBVWN5HRT h745
    exact h741
private theorem factEKVAGLXRNO3L : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factVKQA5DYFS5G6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem factKM33ZQI7S7QD : TopologyByExample.HomeomorphismFixedPointProperty (spHUUK3JOBJKN2) :=
  have _h747 : Nontrivial TopologyByExample.ClosedLongRayCPlus.Space := conditionKOCDIH2YLFJI
  have _h748 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicV6SBFFCWOE6F _ _ _ _ factRSR6YVTF5JVO Shared01.factLHVJKFA2SPL5 factEKVAGLXRNO3L («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factWZZ6DOHWN22F : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGI2Y2U7SECL («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact3Y7PQ3APGHIZ : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem factIRPPKO5R3KNX : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ fact3Y7PQ3APGHIZ (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL6RG7MVZDKEY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h757 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h754 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogicHCJW77YT22FH (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) factRSR6YVTF5JVO fact3GVUONQSED34 factIRPPKO5R3KNX h757
  exact h754
private theorem factWVJ2GI722ZSR : ¬(TopologicalSpace.SeparableSpace (spHUUK3JOBJKN2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factL6RG7MVZDKEY («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact2DWXAWRKDJ2H : TopologyByExample.CountableDenseHomogeneousSpace (spHUUK3JOBJKN2) :=
  propLogicCMPIRBUYC3IY _ _ factWVJ2GI722ZSR (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spHUUK3JOBJKN2)) (h1 := h1))
private theorem factMPF6CKKM5UOZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHUUK3JOBJKN2)) :=
  propLogicHSOW4744KAQM _ _ factK7TJ74Z5HDRK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHUUK3JOBJKN2)))
private theorem factUMO6JJUUSF73 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factW6X6FWD3AAI6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact6LVXI6NPYZUD : T1Space (spHUUK3JOBJKN2) :=
  propLogicWZFWVUAVDWQS _ _ _ factUMO6JJUUSF73 Shared01.fact3XCEXMARS2QN («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem fact464NJJXQ47EK : T2Space (spHUUK3JOBJKN2) :=
  propLogicWZFWVUAVDWQS _ _ _ factW6X6FWD3AAI6 Shared01.factG2RMWR4NNPVS («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factE5NHOQ5JL5FM : ¬(CompactSpace (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factAKO56F2FACMC : ¬(TopologicalSpace.MetrizableSpace (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factT2JWDI3DQYSB : ¬(Finite (spHUUK3JOBJKN2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factIKOVCWD434LU : T0Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUMO6JJUUSF73 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact6WHN4R2KAZ4P : T0Space (spHUUK3JOBJKN2) :=
  propLogicWZFWVUAVDWQS _ _ _ factIKOVCWD434LU Shared01.factQ4JIYQXSO2LS («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (Y := (TopologyByExample.Appert)))
private theorem factC4QPNBQVA56B : ¬(TopologyByExample.RigidSpace (spB7BRDX6KSG4D)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factAMYFL6EBM4JQ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spB7BRDX6KSG4D)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factZPUPG5KDB755 : ¬(TopologyByExample.CountableHomeomorphismGroup (spB7BRDX6KSG4D)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact4ZHNXLWJ6LHT : ¬(TopologyByExample.AbelianHomeomorphismGroup (spB7BRDX6KSG4D)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factVZ5GD3JB3LVM : ¬(TopologyByExample.TorsionHomeomorphismGroup (spB7BRDX6KSG4D)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factWLEZGLTEJGW5 : TopologyByExample.CompactOpenHomeoGroup (spB7BRDX6KSG4D) :=
  have _h789 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h790 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factLHVJKFA2SPL5 Shared01.factYGHIXWDPNMXY Shared01.fact4P7GVYFV67LX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factWYHDJ6LR5DXZ : ¬(TopologyByExample.HomogeneousSpace (spB7BRDX6KSG4D)) :=
  have _h793 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h794 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factLHVJKFA2SPL5 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factO6F7X2N6JQ3C : T0Space (spB7BRDX6KSG4D) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.factQ4JIYQXSO2LS («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factMVPFCP5GIFMU : ¬(T1Space (spB7BRDX6KSG4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact6XLMMG3X2PCZ : ¬(TopologyByExample.BihomogeneousSpace (spB7BRDX6KSG4D)) :=
  propLogicNXLAYIACK4BU _ _ _ factO6F7X2N6JQ3C factMVPFCP5GIFMU (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spB7BRDX6KSG4D)))
private theorem factBLZ3W53TJAMY : ¬(TopologyByExample.SemiregularSpace (spB7BRDX6KSG4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factR6XJEIA5RV4K : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spB7BRDX6KSG4D)) :=
  propLogicMOXRQAPASZVF _ _ _ factMVPFCP5GIFMU factBLZ3W53TJAMY (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spB7BRDX6KSG4D)) (h2 := h2))
private theorem factCFAXZ63FDJXP : ¬(PreconnectedSpace (spB7BRDX6KSG4D)) :=
  have _h808 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h809 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factPANBY7FE2RAV : ¬(DiscreteTopology (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factITHB6XXUJSNY : ¬(TopologyByExample.UniquelyHomogeneousSpace (spB7BRDX6KSG4D)) :=
  propLogicLWJE4IVQAAPA _ _ _ factCFAXZ63FDJXP factPANBY7FE2RAV (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spB7BRDX6KSG4D)) (h2 := h2))
private theorem fact7ZKABIPKW24K : TopologyByExample.FinitelyManyOrbitsSpace (spB7BRDX6KSG4D) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL2OVGAPPLGFR Shared01.factNE5KQ7U6YY5E (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factABD7KVV25N4X : ¬(TopologyByExample.OpenOrbitsSpace (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGRELI2UT72IV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factIJUF6NDH4PRB : TopologyByExample.HomeomorphismFixedPointProperty (spB7BRDX6KSG4D) :=
  have _h819 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h820 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factLHVJKFA2SPL5 Shared01.factVEXXV2J75LLG («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factBYHSDSS3LA3X : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGI2Y2U7SECL («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factMUFYUTYDIP7F : TopologicalSpace.SeparableSpace TopologyByExample.FourPointCrown :=
  propLogic2ONNXVYZFURY _ _ Shared01.factBZ6KLZQAS5QG (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FourPointCrown)))
private theorem factP4FDULBFXV52 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spB7BRDX6KSG4D)) :=
  have _h827 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h828 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicCRYVWUOXSLIU _ _ _ _ _ _ _ _ _ _ _ factMUFYUTYDIP7F Shared01.factC4IN6O5PSUGY Shared01.factNHK25I5ZVUSG Shared01.factLHVJKFA2SPL5 Shared01.factEJQDWYBDXODJ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factD4QS5JXCLMRU : ¬(CompletelyRegularSpace (spB7BRDX6KSG4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factQZMAMKBZUS3L : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spB7BRDX6KSG4D)) :=
  propLogicHSOW4744KAQM _ _ factD4QS5JXCLMRU (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spB7BRDX6KSG4D)))
private theorem fact2ZMNNLV77YOW : ¬(T2Space (spB7BRDX6KSG4D)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact4VBLVUOAN2HO : ¬(CompactSpace (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factJLRRYVOXJ3A4 : ¬(TopologicalSpace.MetrizableSpace (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factBINZ25WYPTS4 : ¬(Finite (spB7BRDX6KSG4D)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem factTODC5WFXSJ4E : ¬(TopologyByExample.RigidSpace (spI22K6WRRM7VA)) :=
  have _h843 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h844 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factPL2BE24LR6EH : ¬(TopologyByExample.FiniteHomeomorphismGroup (spI22K6WRRM7VA)) :=
  have _h847 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h848 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factS2RDUDWKOV5V : ¬(TopologyByExample.CountableHomeomorphismGroup (spI22K6WRRM7VA)) :=
  have _h851 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h852 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factWP4IDOAMVDE3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spI22K6WRRM7VA)) :=
  have _h855 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h856 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact63Z3AG4IORT5 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spI22K6WRRM7VA)) :=
  have _h859 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h860 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNACS6WE5I6RT _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factHNYFTJXGNR2S : TopologyByExample.ScatteredSpace (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factY73BQNC3R56T Shared01.factJY2G4VY62ZXB (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factPHGADCPCBKL5 : TopologyByExample.LocallyFiniteSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-finite» (X := (ℕ)))
private theorem factC3YPN3IV7NFV : TopologyByExample.AnticompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factPHGADCPCBKL5 (fun _ ↦ «conditional_rule.locally-finite-implies-anticompact» (X := (ℕ)))
private theorem factYSCL3KRRC2TM : TopologyByExample.AnticompactSpace (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMVDSMBMKGH2F factC3YPN3IV7NFV (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factZ3CFGZBIMOUU : TopologyByExample.CompactOpenHomeoGroup (spI22K6WRRM7VA) :=
  propLogicILAKSUV5ZV37 _ _ _ factHNYFTJXGNR2S factYSCL3KRRC2TM (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (spI22K6WRRM7VA)))
private theorem factL5WLB2GYN5NH : ¬(DiscreteTopology (spI22K6WRRM7VA)) :=
  have _h874 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factKG4OXXTUDFMC : ¬(TopologyByExample.HomogeneousSpace (spI22K6WRRM7VA)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factHNYFTJXGNR2S factL5WLB2GYN5NH (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spI22K6WRRM7VA)))
private theorem fact5HCW52R7NBCT : ¬(TopologyByExample.BihomogeneousSpace (spI22K6WRRM7VA)) :=
  propLogicHSOW4744KAQM _ _ factKG4OXXTUDFMC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spI22K6WRRM7VA)))
private theorem fact6XLHTTTOVZU2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spI22K6WRRM7VA)) :=
  propLogicBTI3WTX5LYSO _ _ fact5HCW52R7NBCT (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spI22K6WRRM7VA)))
private theorem factMDHJ5H3EEUDP : ¬(TopologyByExample.UniquelyHomogeneousSpace (spI22K6WRRM7VA)) :=
  have _h882 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h883 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factHGPMQ6ALBPPA Shared01.factECCDRE7LBHV6 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact42Q6C4EVIROT : TopologyByExample.FinitelyManyOrbitsSpace (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factNE5KQ7U6YY5E Shared01.factMBKX3KC6WEL3 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factQD3XGEJZ34BQ : ¬(TopologyByExample.OpenOrbitsSpace (spI22K6WRRM7VA)) :=
  propLogic7P4VMALEVM6E _ _ _ factHNYFTJXGNR2S factL5WLB2GYN5NH (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spI22K6WRRM7VA)))
private theorem factLW5EQRRLU4EQ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spI22K6WRRM7VA)) :=
  have _h890 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h891 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicJTINVRQPEKBV _ _ _ Shared01.factGFKFR5NLJZ3A («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factWNJGJVAKNCP6 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spI22K6WRRM7VA)) :=
  propLogicBTI3WTX5LYSO _ _ factQD3XGEJZ34BQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spI22K6WRRM7VA)))
private theorem fact2GQLKQQULWID : Countable (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZXTWZKQ442DB Shared01.factHOXYCXMPGV2K (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factGMUJLRPCE5AU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spI22K6WRRM7VA)) :=
  propLogicIILMPSK7RW6E _ _ _ fact2GQLKQQULWID factL5WLB2GYN5NH (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (spI22K6WRRM7VA)) (h2 := h2))
private theorem factQRQCZJRUWNIJ : TopologyByExample.CountablePiCharacter (spI22K6WRRM7VA) :=
  propLogicUF7YLF6L3JTO _ _ _ Shared01.factDCWIV3OHJMVX Shared01.factPUQ7QJMOT7IC («conditional_rule.product-countable-pi-character» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factCZB4ZOUF37VX : ¬(FirstCountableTopology (spI22K6WRRM7VA)) :=
  have _h903 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared01.factDPHU4IORFAVP («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factWZ7ICQP326C2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spI22K6WRRM7VA)) :=
  propLogicPO62FX7M2V75 _ _ _ factQRQCZJRUWNIJ factCZB4ZOUF37VX (fun _ _ ↦ «conditional_rule.group-countable-pi-character-implies-first-countable» (X := (spI22K6WRRM7VA)))
private theorem factMTBQDDIT5SWD : T1Space (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact3XCEXMARS2QN Shared01.factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factIPOMWPSBXSKZ : T2Space (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factG2RMWR4NNPVS Shared01.factSKNEE3JBF5W7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factUQIY3FLHMEC2 : ¬(CompactSpace (spI22K6WRRM7VA)) :=
  have _h911 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h912 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factLI3ML7FOAW6G : ¬(PreconnectedSpace (spI22K6WRRM7VA)) :=
  have _h915 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h916 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAFIY25CAOXW7 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factIYUNXVTC4I6C : ¬(TopologicalSpace.MetrizableSpace (spI22K6WRRM7VA)) :=
  have _h919 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h920 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem factKWJETKRBX7TK : ¬(Finite (spI22K6WRRM7VA)) :=
  have _h923 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h924 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact5WX2IQZEQYFB : T0Space (spI22K6WRRM7VA) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQ4JIYQXSO2LS Shared01.fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4YJZZN433PMG : Nonempty (WithDiscreteTopology ℝ) := by
  have h931 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h931
  have h932 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h931
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h932
  have h930 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h931
    let h_infinite := h932
    exact (inferInstance))
  exact h930
private theorem factVEXY3MSGYLMZ : ¬(TopologyByExample.RigidSpace (sp5JNPWAAU5HSM)) :=
  have _h929 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h933 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factQF4ZQF4IILQG : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5JNPWAAU5HSM)) :=
  have _h936 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h937 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factWYCZAG57LCCC : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5JNPWAAU5HSM)) :=
  have _h940 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h941 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factZS5RZ2PHBX4E : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5JNPWAAU5HSM)) :=
  have _h944 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h945 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factATAORGVYF5WQ : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5JNPWAAU5HSM)) :=
  have _h948 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h949 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicNACS6WE5I6RT _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factK3FZUPELK5WB : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact3K75A7Z5AE6E : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
private theorem factPBRDU5HOM5VN : TopologyByExample.ScatteredSpace (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factY73BQNC3R56T fact3K75A7Z5AE6E (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factK56LCVIPWMQD : TopologyByExample.LocallyFiniteSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-locally-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factKY7ANXZKGKXX : TopologyByExample.AnticompactSpace (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factK56LCVIPWMQD (fun _ ↦ «conditional_rule.locally-finite-implies-anticompact» (X := (WithDiscreteTopology ℝ)))
private theorem factEBEO7V3KJVK7 : TopologyByExample.AnticompactSpace (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMVDSMBMKGH2F factKY7ANXZKGKXX (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factD24LEPZE2DSH : TopologyByExample.CompactOpenHomeoGroup (sp5JNPWAAU5HSM) :=
  propLogicILAKSUV5ZV37 _ _ _ factPBRDU5HOM5VN factEBEO7V3KJVK7 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp5JNPWAAU5HSM)))
private theorem factBRLU5EZ6WOHP : ¬(DiscreteTopology (sp5JNPWAAU5HSM)) :=
  have _h966 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factEWSQ5VGAILGL : ¬(TopologyByExample.HomogeneousSpace (sp5JNPWAAU5HSM)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPBRDU5HOM5VN factBRLU5EZ6WOHP (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5JNPWAAU5HSM)))
private theorem factIGGNGXD2BF43 : ¬(TopologyByExample.BihomogeneousSpace (sp5JNPWAAU5HSM)) :=
  propLogicHSOW4744KAQM _ _ factEWSQ5VGAILGL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5JNPWAAU5HSM)))
private theorem factGSCV5IATJJGQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5JNPWAAU5HSM)) :=
  propLogicBTI3WTX5LYSO _ _ factIGGNGXD2BF43 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5JNPWAAU5HSM)))
private theorem fact3T6EW3ZSVBJ5 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem factPJSHMPQU5QP4 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact3T6EW3ZSVBJ5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem factQIQAPTNGZWDQ : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factPJSHMPQU5QP4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem factZE45X2SKL3TN : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h980 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h980
  have h981 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h980
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h981
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h980
    let h_infinite := h981
    exact (Infinite.not_finite))
private theorem factFF3WL3BKRC3Z : ¬(TopologyByExample.UniquelyHomogeneousSpace (WithDiscreteTopology ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factK3FZUPELK5WB factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factYB3JPXLR5IKR : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5JNPWAAU5HSM)) :=
  have _h983 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h984 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogic46MFS6NT5XIC _ _ _ _ _ factQIQAPTNGZWDQ factFF3WL3BKRC3Z («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factBUUPCRNCSM6U : TopologyByExample.DoorSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (WithDiscreteTopology ℝ)))
private theorem factKLZW6O4PU7VU : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factBUUPCRNCSM6U (fun _ ↦ «conditional_rule.door-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem factFH646J6NOW75 : TopologyByExample.FinitelyManyOrbitsSpace (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factNE5KQ7U6YY5E factKLZW6O4PU7VU (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factWMCR5Y7TJ7OB : ¬(TopologyByExample.OpenOrbitsSpace (sp5JNPWAAU5HSM)) :=
  propLogic7P4VMALEVM6E _ _ _ factPBRDU5HOM5VN factBRLU5EZ6WOHP (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5JNPWAAU5HSM)))
private theorem factVQDULEIEZN2V : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factZE45X2SKL3TN (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factFWDWS3W55STY : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factK3FZUPELK5WB factVQDULEIEZN2V (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
private theorem factWT6RSMU3M54J : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5JNPWAAU5HSM)) :=
  have _h999 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h1000 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicJTINVRQPEKBV _ _ _ factFWDWS3W55STY («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact66QXLKF4ZD44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5JNPWAAU5HSM)) :=
  propLogicBTI3WTX5LYSO _ _ factWMCR5Y7TJ7OB (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5JNPWAAU5HSM)))
private theorem factKGEKHVUOHFYR : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1009 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1009
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1009
    exact (not_countable))
private theorem fact7DOPPSE2MYTN : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4UB2S7LKD7V7 _ _ _ factK3FZUPELK5WB factKGEKHVUOHFYR (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem factSJPH7UI5OZJL : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ fact7DOPPSE2MYTN (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
private theorem factLUSJBBCZK5NP : ¬(TopologicalSpace.SeparableSpace (sp5JNPWAAU5HSM)) :=
  have _h1012 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicFMFBO3QBI4TO _ _ factSJPH7UI5OZJL («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factKX3RRFQKR3O4 : TopologyByExample.CountableDenseHomogeneousSpace (sp5JNPWAAU5HSM) :=
  propLogicCMPIRBUYC3IY _ _ factLUSJBBCZK5NP (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5JNPWAAU5HSM)) (h1 := h1))
private theorem factISXZDUCPQPHH : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem factS2K2TY4DIAW6 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem factIPGKRWZG5ZSB : TopologyByExample.CountablePiCharacter (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factS2K2TY4DIAW6 (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (WithDiscreteTopology ℝ)))
private theorem factEJJMZVU42LU7 : TopologyByExample.CountablePiCharacter (sp5JNPWAAU5HSM) :=
  propLogicUF7YLF6L3JTO _ _ _ Shared01.factDCWIV3OHJMVX factIPGKRWZG5ZSB («conditional_rule.product-countable-pi-character» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factYN3QSFMWVYHA : ¬(FirstCountableTopology (sp5JNPWAAU5HSM)) :=
  have _h1025 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicFMFBO3QBI4TO _ _ Shared01.factDPHU4IORFAVP («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factELKWKOJ55TAL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5JNPWAAU5HSM)) :=
  propLogicPO62FX7M2V75 _ _ _ factEJJMZVU42LU7 factYN3QSFMWVYHA (fun _ _ ↦ «conditional_rule.group-countable-pi-character-implies-first-countable» (X := (sp5JNPWAAU5HSM)))
private theorem fact2GWMHHM5CSAP : TopologyByExample.StronglyTwoHomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factK3FZUPELK5WB (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem factOE6AIDVSNH6X : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum
private theorem factWX2J22GJJVB5 : TopologyByExample.HasClosedPoint (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOE6AIDVSNH6X (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem factKREAG4TBOH5B : T1Space (WithDiscreteTopology ℝ) :=
  propLogicLLVWTUDTSYOY _ _ _ fact2GWMHHM5CSAP factWX2J22GJJVB5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
private theorem factJ6BNLRBVUNFF : T1Space (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact3XCEXMARS2QN factKREAG4TBOH5B (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factYZ7D7U77WUOJ : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factISXZDUCPQPHH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
private theorem factRLTSFB7BCHNQ : T2Space (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factG2RMWR4NNPVS factYZ7D7U77WUOJ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factUZLSLK7AVP4I : ¬(CompactSpace (sp5JNPWAAU5HSM)) :=
  have _h1041 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h1042 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factYTA5PYUH5MHS : ¬(PreconnectedSpace (sp5JNPWAAU5HSM)) :=
  have _h1045 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h1046 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAFIY25CAOXW7 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factEUB6Q6V2BEHW : ¬(TopologicalSpace.MetrizableSpace (sp5JNPWAAU5HSM)) :=
  have _h1049 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h1050 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factWKFV2V5KV2MM : ¬(Finite (sp5JNPWAAU5HSM)) :=
  have _h1053 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h1054 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
private theorem factFXLCPT3ASATC : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact3K75A7Z5AE6E (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
private theorem factWSAOZDKWRZMQ : T0Space (sp5JNPWAAU5HSM) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQ4JIYQXSO2LS factFXLCPT3ASATC (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (WithDiscreteTopology ℝ)))
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact77GRXGEKH4RP, factFPJBSD44N5BM, fact3J6GJOHE6C6D, factELRRF7FCBGG3, factFGGIMK2RN7DF, factTAGSD2ZADQHP, factUIJQ3FVBW34O, factAMQ7RQNJ4U7Q, fact7ZXX6M77SW2L, factLZ6G3FN2A6DJ, factXMB2X7RREJBG, factSPIM6VA3CQOO, fact3LZBQ2FJAIZR, fact2VGT7NCT52RU, factTZE5SBIYJG4C, fact23YLSCWC2B2E, factGTVLKCJOPC3H, factP7VAM533CKKA, factFVJ4SSGI7FAU, factPB6L7UVMUHDG, factH2STGX6A7L6J, factKKINX2WXBUMW, factD65AVQDYL3GD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact77GRXGEKH4RP) (dec_false factFPJBSD44N5BM) (dec_false fact3J6GJOHE6C6D) (dec_false factELRRF7FCBGG3) (dec_false factFGGIMK2RN7DF) (dec_true factTAGSD2ZADQHP) (dec_false factUIJQ3FVBW34O) (dec_false factAMQ7RQNJ4U7Q) (dec_false fact7ZXX6M77SW2L) (dec_false factLZ6G3FN2A6DJ) (dec_false factXMB2X7RREJBG) (dec_false factSPIM6VA3CQOO) (dec_true fact3LZBQ2FJAIZR) (dec_false fact2VGT7NCT52RU) (dec_false factTZE5SBIYJG4C) (dec_false fact23YLSCWC2B2E) (dec_false factGTVLKCJOPC3H) (dec_false factP7VAM533CKKA) (dec_true factFVJ4SSGI7FAU) (dec_true factPB6L7UVMUHDG) (dec_false factH2STGX6A7L6J) (dec_false factKKINX2WXBUMW) (dec_false factD65AVQDYL3GD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, factIYGMS5GDETY6, realises8⟩
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact6DTQ5IY7GHLF, Shared01.factOYUO3YOL4CLH, Shared01.fact3I4DZZABZ7YY, Shared01.factNS7TNJQWK57P, Shared01.factJHSE6KTDTYG2, Shared01.fact7YO3HVWYXSFN, factJ3AZZAXPYBT4, factXZPVJHJYVHJH, factS75FRNMC7QY7, factYS5FYQZEPOQO, Shared01.factILKWPTL2P7IH, Shared01.fact7PQAJ3FAEB2Q, Shared01.fact4JWEU65XFI3G, Shared01.factUOB3GQPHTS3Z, factOAMV3DCKFK4G, factM2VBY5CY3FP5, Shared01.factCW52WQBCEBFA, Shared01.factRC7LZY3NN4W3, Shared01.factHFXPN4PNM25W, Shared01.factUM2HW7JKITDA, Shared01.fact67B4I3KE4OFY, Shared01.factWV6UURYYNDCH, Shared01.factNRZEHJD6EXPZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact6DTQ5IY7GHLF) (dec_true Shared01.factOYUO3YOL4CLH) (dec_true Shared01.fact3I4DZZABZ7YY) (dec_false Shared01.factNS7TNJQWK57P) (dec_true Shared01.factJHSE6KTDTYG2) (dec_true Shared01.fact7YO3HVWYXSFN) (dec_false factJ3AZZAXPYBT4) (dec_false factXZPVJHJYVHJH) (dec_false factS75FRNMC7QY7) (dec_false factYS5FYQZEPOQO) (dec_true Shared01.factILKWPTL2P7IH) (dec_false Shared01.fact7PQAJ3FAEB2Q) (dec_true Shared01.fact4JWEU65XFI3G) (dec_false Shared01.factUOB3GQPHTS3Z) (dec_false factOAMV3DCKFK4G) (dec_false factM2VBY5CY3FP5) (dec_false Shared01.factCW52WQBCEBFA) (dec_false Shared01.factRC7LZY3NN4W3) (dec_true Shared01.factHFXPN4PNM25W) (dec_true Shared01.factUM2HW7JKITDA) (dec_false Shared01.fact67B4I3KE4OFY) (dec_false Shared01.factWV6UURYYNDCH) (dec_true Shared01.factNRZEHJD6EXPZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, Shared01.factGCLO5JYUA56H, realises38⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨factCH4MBWTNOEA6, factUVWEKLIZIAVV, factEW753Q4CSCJT, factEE4BLFCOIC2W, factADIADEXPCI22, factC2XCQX7G7IS3, factUY3A7A6DKYRJ, factQJLIOGCZCLF4, fact5DE6KOQGEZR2, factW67D5I3XEXJE, factIJGYOOXS2VIY, factZKGO7SAOQAS4, fact6AXA7WBJBYL6, fact7YD2B2JHTAWO, fact2GZKOG57PSLX, factOPB42LKANLV5, factFWFEXRUGJNGI, fact4BYNRBBP56EL, fact2KC4VX47WJNS, factG33ZMH6VT5B5, factEGYOBTFCHNCF, factHCB3LSXUGJZT, factOYJOYTK7ZIWN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true factCH4MBWTNOEA6) (dec_true factUVWEKLIZIAVV) (dec_true factEW753Q4CSCJT) (dec_true factEE4BLFCOIC2W) (dec_true factADIADEXPCI22) (dec_true factC2XCQX7G7IS3) (dec_false factUY3A7A6DKYRJ) (dec_false factQJLIOGCZCLF4) (dec_false fact5DE6KOQGEZR2) (dec_false factW67D5I3XEXJE) (dec_false factIJGYOOXS2VIY) (dec_false factZKGO7SAOQAS4) (dec_true fact6AXA7WBJBYL6) (dec_false fact7YD2B2JHTAWO) (dec_false fact2GZKOG57PSLX) (dec_false factOPB42LKANLV5) (dec_true factFWFEXRUGJNGI) (dec_true fact4BYNRBBP56EL) (dec_false fact2KC4VX47WJNS) (dec_false factG33ZMH6VT5B5) (dec_true factEGYOBTFCHNCF) (dec_false factHCB3LSXUGJZT) (dec_false factOYJOYTK7ZIWN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, factPCCPVS236OKP, realises50⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared01.factXADWT2GUID4E, Shared01.factMRLWKAAAPLYF, Shared01.factKLZ5NKU754W7, Shared01.fact3I7WSCRIXY7S, Shared01.factYWKN43VUY37S, Shared01.fact6KX7BNVQRFFG, factWHTWB7WWYXVA, factI2I5MRTH6M7O, fact5Z5MNGNK7DGG, fact7ASXJ2EDWFH4, Shared01.factOLGLR5ZMB4EB, Shared01.factIQA5ETZ4WE6D, Shared01.factVI2MFZXAHSYN, Shared01.factJ6SKHGAGWVHS, Shared01.factMX2RCWVFLGQL, factGEORFBCAEQOG, Shared01.factGXCD5IOTW6PQ, Shared01.fact3FCIORDIKNBW, Shared01.factUWJ5QALIGAHT, factCBPUPQBNNFUG, Shared01.factFMB24NQOEDL6, Shared01.fact56263QZYBQ4A, factBRSZJF6TDI6R⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared01.factXADWT2GUID4E) (dec_true Shared01.factMRLWKAAAPLYF) (dec_true Shared01.factKLZ5NKU754W7) (dec_true Shared01.fact3I7WSCRIXY7S) (dec_true Shared01.factYWKN43VUY37S) (dec_true Shared01.fact6KX7BNVQRFFG) (dec_true factWHTWB7WWYXVA) (dec_true factI2I5MRTH6M7O) (dec_true fact5Z5MNGNK7DGG) (dec_true fact7ASXJ2EDWFH4) (dec_true Shared01.factOLGLR5ZMB4EB) (dec_true Shared01.factIQA5ETZ4WE6D) (dec_true Shared01.factVI2MFZXAHSYN) (dec_true Shared01.factJ6SKHGAGWVHS) (dec_true Shared01.factMX2RCWVFLGQL) (dec_true factGEORFBCAEQOG) (dec_true Shared01.factGXCD5IOTW6PQ) (dec_true Shared01.fact3FCIORDIKNBW) (dec_true Shared01.factUWJ5QALIGAHT) (dec_true factCBPUPQBNNFUG) (dec_true Shared01.factFMB24NQOEDL6) (dec_true Shared01.fact56263QZYBQ4A) (dec_true factBRSZJF6TDI6R)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared01.fact4D5NKS2MQEVE, realises56⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨factAMCTKD6FPI3E, factXF6LIL5R4BXN, factX47XMTNQJ5OD, fact5JIOAZZC3PQY, factFZVCJOEDOZD3, factTPRV7JHFJUP3, factRL6OSWKDD5YR, factFZTU7MRSHAVA, factSNDNOE5QB56S, factTT3QMCP7JGH3, factJTVRDH7EWKPY, fact5F2AHJFLNE6A, factBTNAPMX5FBER, factZRBWCZZUB3NR, factLEVCXQP7RJLO, factU62RGKCSMY4T, factTCRW4K7BASHN, factYX4RNVNKC7SY, factCMBLMALBLLUX, factSUEW4VTLEZE4, factXKYP7VAUTOF3, factETASS2Q26H2H, factYUFF77KSTW4U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false factAMCTKD6FPI3E) (dec_true factXF6LIL5R4BXN) (dec_true factX47XMTNQJ5OD) (dec_false fact5JIOAZZC3PQY) (dec_true factFZVCJOEDOZD3) (dec_true factTPRV7JHFJUP3) (dec_false factRL6OSWKDD5YR) (dec_false factFZTU7MRSHAVA) (dec_false factSNDNOE5QB56S) (dec_false factTT3QMCP7JGH3) (dec_true factJTVRDH7EWKPY) (dec_false fact5F2AHJFLNE6A) (dec_false factBTNAPMX5FBER) (dec_false factZRBWCZZUB3NR) (dec_false factLEVCXQP7RJLO) (dec_false factU62RGKCSMY4T) (dec_false factTCRW4K7BASHN) (dec_false factYX4RNVNKC7SY) (dec_true factCMBLMALBLLUX) (dec_true factSUEW4VTLEZE4) (dec_false factXKYP7VAUTOF3) (dec_false factETASS2Q26H2H) (dec_true factYUFF77KSTW4U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact6BJKTDDSLZQM, realises65⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨factPSYNUL4IZGNF, factVE35WTLZIBDK, fact6UBESIYSSQ3N, factNWKSTCHIULGK, factBLQKNGUHOMNG, factQPA6FDTZLZ3L, factHPGP772AQPI3, factSRS76NKTHWRA, factSPANT36CNRRV, factSISWGYBW6GZ4, fact4XQXQVAQ6DSF, factXTWICPCTIEIM, factYARPO7SUGIYW, factPDDWMBZTZQQT, factVTL2EYDWFZZX, factEEUAWTDKXYGZ, factR6H6BPUQRKK2, fact5JEW73IMSYUQ, factYR2LFSP4EI64, factR2LGXWBLHOMS, factWITGPBMYW6UA, factZEBJCS5SD53G, factXUOAEAMIUUCT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false factPSYNUL4IZGNF) (dec_true factVE35WTLZIBDK) (dec_true fact6UBESIYSSQ3N) (dec_true factNWKSTCHIULGK) (dec_true factBLQKNGUHOMNG) (dec_true factQPA6FDTZLZ3L) (dec_false factHPGP772AQPI3) (dec_false factSRS76NKTHWRA) (dec_false factSPANT36CNRRV) (dec_false factSISWGYBW6GZ4) (dec_true fact4XQXQVAQ6DSF) (dec_false factXTWICPCTIEIM) (dec_true factYARPO7SUGIYW) (dec_false factPDDWMBZTZQQT) (dec_false factVTL2EYDWFZZX) (dec_false factEEUAWTDKXYGZ) (dec_false factR6H6BPUQRKK2) (dec_false fact5JEW73IMSYUQ) (dec_true factYR2LFSP4EI64) (dec_false factR2LGXWBLHOMS) (dec_false factWITGPBMYW6UA) (dec_false factZEBJCS5SD53G) (dec_true factXUOAEAMIUUCT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, factE3YT4DJNBXFI, realises68⟩
-- 00000100000010000010000: sum(sierpinski-cube, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨factH7BGGTJFV6PH, fact3GJTZG4R664H, factGLRBJSHTVS7A, factKYLMBPUIIQN5, factBLZGMUUZ4UQD, factB4JCPUWMINQM, fact53JO7DV57LP4, fact7GR5LGB3WSD4, factYNTPWJUUJAJO, fact3TYUJEQC6N27, factLI62K3AYNMSB, factAMXM2CCL2ODF, factCF72MEXA2SZJ, factBITW55VYHAMB, factZGSK2KVEBR22, factWXTTC2EZ4W6E, fact5U6XOWDQKKYQ, factZXZ5KT5JRKG4, fact4VBU3AG7EXHC, factDRPTJ7RUWYAY, factSAJM2Z42GKVT, factKH5YW5WY5DNO, factOTVMJJMFI3OB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (266272 : Nat).testBit i.val) :=
  Core.mk_realises 266272 (dec_false factH7BGGTJFV6PH) (dec_false fact3GJTZG4R664H) (dec_false factGLRBJSHTVS7A) (dec_false factKYLMBPUIIQN5) (dec_false factBLZGMUUZ4UQD) (dec_true factB4JCPUWMINQM) (dec_false fact53JO7DV57LP4) (dec_false fact7GR5LGB3WSD4) (dec_false factYNTPWJUUJAJO) (dec_false fact3TYUJEQC6N27) (dec_false factLI62K3AYNMSB) (dec_false factAMXM2CCL2ODF) (dec_true factCF72MEXA2SZJ) (dec_false factBITW55VYHAMB) (dec_false factZGSK2KVEBR22) (dec_false factWXTTC2EZ4W6E) (dec_false fact5U6XOWDQKKYQ) (dec_false factZXZ5KT5JRKG4) (dec_true fact4VBU3AG7EXHC) (dec_false factDRPTJ7RUWYAY) (dec_false factSAJM2Z42GKVT) (dec_false factKH5YW5WY5DNO) (dec_false factOTVMJJMFI3OB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, factENFUEQBUFCZ2, realises127⟩
-- 00000100000010001100000: sum(open-rigid-dendrite, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) := ⟨factTDJU65K2RPD3, factFQVDMET7BHA5, fact2EX6GJDJ4RCM, factTTHMQQRTRS37, factTQXRZATPCEID, factDDXHONAQC5GT, factMFRZGZBJFIDM, fact7ZTB63O6PVGD, factS6CMDNXC5Z3I, factYLQ5CM6SLSF4, factPXJOLG7VQCA5, factP5H7HOKMO4QD, factBDTCVDQIIGQ3, factZQMYOKC2V6VY, fact2J7WOQK2JYTR, factWQVUAGEMWCFJ, factUN6JUPZ4U5EL, factGLHXQPSFZIAI, fact5ZTZ3UW3A4ZN, fact3JE3NJMCANXN, factFRNBESBMIJCX, factTMOSPNCXL46W, fact5WQLLGKJUFOR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (200736 : Nat).testBit i.val) :=
  Core.mk_realises 200736 (dec_false factTDJU65K2RPD3) (dec_false factFQVDMET7BHA5) (dec_false fact2EX6GJDJ4RCM) (dec_false factTTHMQQRTRS37) (dec_false factTQXRZATPCEID) (dec_true factDDXHONAQC5GT) (dec_false factMFRZGZBJFIDM) (dec_false fact7ZTB63O6PVGD) (dec_false factS6CMDNXC5Z3I) (dec_false factYLQ5CM6SLSF4) (dec_false factPXJOLG7VQCA5) (dec_false factP5H7HOKMO4QD) (dec_true factBDTCVDQIIGQ3) (dec_false factZQMYOKC2V6VY) (dec_false fact2J7WOQK2JYTR) (dec_false factWQVUAGEMWCFJ) (dec_true factUN6JUPZ4U5EL) (dec_true factGLHXQPSFZIAI) (dec_false fact5ZTZ3UW3A4ZN) (dec_false fact3JE3NJMCANXN) (dec_false factFRNBESBMIJCX) (dec_false factTMOSPNCXL46W) (dec_false fact5WQLLGKJUFOR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)), inferInstance, factQ2M65NCTWGYK, realises128⟩
-- 00000100000010001110000: sum(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (T1Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨factOSZOYPFQBQZ3, factQRK6OKABC435, factUQPIBE5UOTRA, factSBXETQ5PRJ3X, fact23I2KHBYF3YE, factCRRBZMEVPZ2L, factEYJJW56PYAPI, factDH7FRWROF2KB, factRSX74DYPMD7E, factICRJV6SYURG5, factJE6KOCFFDBFF, factIEH4TH4K4JZJ, factRAWKR7FG5VRX, factRLUEIOVZNKTD, factM2A7AHLM7CKG, factVYMNYL3NYRQ4, factIIVGT5R7MFHG, fact56EJ4CJAFQCZ, factLMQCJW4NJJN2, factSZUUBYZ4AWRR, factTGBKNHAGN2RE, factRKVTY5TJUOHO, factIC7INMQGXDYP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (462880 : Nat).testBit i.val) :=
  Core.mk_realises 462880 (dec_false factOSZOYPFQBQZ3) (dec_false factQRK6OKABC435) (dec_false factUQPIBE5UOTRA) (dec_false factSBXETQ5PRJ3X) (dec_false fact23I2KHBYF3YE) (dec_true factCRRBZMEVPZ2L) (dec_false factEYJJW56PYAPI) (dec_false factDH7FRWROF2KB) (dec_false factRSX74DYPMD7E) (dec_false factICRJV6SYURG5) (dec_false factJE6KOCFFDBFF) (dec_false factIEH4TH4K4JZJ) (dec_true factRAWKR7FG5VRX) (dec_false factRLUEIOVZNKTD) (dec_false factM2A7AHLM7CKG) (dec_false factVYMNYL3NYRQ4) (dec_true factIIVGT5R7MFHG) (dec_true fact56EJ4CJAFQCZ) (dec_true factLMQCJW4NJJN2) (dec_false factSZUUBYZ4AWRR) (dec_false factTGBKNHAGN2RE) (dec_false factRKVTY5TJUOHO) (dec_false factIC7INMQGXDYP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (462880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, factAVXAJ4KCGNDF, realises129⟩
-- 00000100000010101100000: sum(closed-long-ray-c-plus, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)))) := ⟨factEEIZJOPVZ2NE, fact3PQK5JJRAGWD, fact4WBYYL2SKSRL, factJLGFCFMUYMVC, fact3KLBEJRKBBX6, fact6AYPI3EZ3YON, factY3ZCDAGRYXGW, factK7TJ74Z5HDRK, factTKNII5IOZVVT, factMA4QB7JCJD5V, factXCQCAZVKOEXS, fact7E5IGKM3NE7N, factKM33ZQI7S7QD, factWZZ6DOHWN22F, fact2DWXAWRKDJ2H, factMPF6CKKM5UOZ, fact6LVXI6NPYZUD, fact464NJJXQ47EK, factE5NHOQ5JL5FM, factD5PM5HAM7EP4, factAKO56F2FACMC, factFO24REYRZZI6, factT2JWDI3DQYSB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (217120 : Nat).testBit i.val) :=
  Core.mk_realises 217120 (dec_false factEEIZJOPVZ2NE) (dec_false fact3PQK5JJRAGWD) (dec_false fact4WBYYL2SKSRL) (dec_false factJLGFCFMUYMVC) (dec_false fact3KLBEJRKBBX6) (dec_true fact6AYPI3EZ3YON) (dec_false factY3ZCDAGRYXGW) (dec_false factK7TJ74Z5HDRK) (dec_false factTKNII5IOZVVT) (dec_false factMA4QB7JCJD5V) (dec_false factXCQCAZVKOEXS) (dec_false fact7E5IGKM3NE7N) (dec_true factKM33ZQI7S7QD) (dec_false factWZZ6DOHWN22F) (dec_true fact2DWXAWRKDJ2H) (dec_false factMPF6CKKM5UOZ) (dec_true fact6LVXI6NPYZUD) (dec_true fact464NJJXQ47EK) (dec_false factE5NHOQ5JL5FM) (dec_false factD5PM5HAM7EP4) (dec_false factAKO56F2FACMC) (dec_false factFO24REYRZZI6) (dec_false factT2JWDI3DQYSB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedLongRayCPlus.Space) ⊕ (TopologyByExample.Appert)), inferInstance, fact6WHN4R2KAZ4P, realises134⟩
-- 00000100001010000000000: sum(four-point-crown, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) := ⟨factC4QPNBQVA56B, factAMYFL6EBM4JQ, factZPUPG5KDB755, fact4ZHNXLWJ6LHT, factVZ5GD3JB3LVM, factWLEZGLTEJGW5, factWYHDJ6LR5DXZ, fact6XLMMG3X2PCZ, factR6XJEIA5RV4K, factITHB6XXUJSNY, fact7ZKABIPKW24K, factABD7KVV25N4X, factIJUF6NDH4PRB, factBYHSDSS3LA3X, factP4FDULBFXV52, factQZMAMKBZUS3L, factMVPFCP5GIFMU, fact2ZMNNLV77YOW, fact4VBLVUOAN2HO, factCFAXZ63FDJXP, factJLRRYVOXJ3A4, factPANBY7FE2RAV, factBINZ25WYPTS4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (5152 : Nat).testBit i.val) :=
  Core.mk_realises 5152 (dec_false factC4QPNBQVA56B) (dec_false factAMYFL6EBM4JQ) (dec_false factZPUPG5KDB755) (dec_false fact4ZHNXLWJ6LHT) (dec_false factVZ5GD3JB3LVM) (dec_true factWLEZGLTEJGW5) (dec_false factWYHDJ6LR5DXZ) (dec_false fact6XLMMG3X2PCZ) (dec_false factR6XJEIA5RV4K) (dec_false factITHB6XXUJSNY) (dec_true fact7ZKABIPKW24K) (dec_false factABD7KVV25N4X) (dec_true factIJUF6NDH4PRB) (dec_false factBYHSDSS3LA3X) (dec_false factP4FDULBFXV52) (dec_false factQZMAMKBZUS3L) (dec_false factMVPFCP5GIFMU) (dec_false fact2ZMNNLV77YOW) (dec_false fact4VBLVUOAN2HO) (dec_false factCFAXZ63FDJXP) (dec_false factJLRRYVOXJ3A4) (dec_false factPANBY7FE2RAV) (dec_false factBINZ25WYPTS4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)), inferInstance, factO6F7X2N6JQ3C, realises143⟩
-- 00000100001000001100000: product(appert-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ)))) := ⟨factTODC5WFXSJ4E, factPL2BE24LR6EH, factS2RDUDWKOV5V, factWP4IDOAMVDE3, fact63Z3AG4IORT5, factZ3CFGZBIMOUU, factKG4OXXTUDFMC, fact5HCW52R7NBCT, fact6XLHTTTOVZU2, factMDHJ5H3EEUDP, fact42Q6C4EVIROT, factQD3XGEJZ34BQ, factLW5EQRRLU4EQ, factWNJGJVAKNCP6, factGMUJLRPCE5AU, factWZ7ICQP326C2, factMTBQDDIT5SWD, factIPOMWPSBXSKZ, factUQIY3FLHMEC2, factLI3ML7FOAW6G, factIYUNXVTC4I6C, factL5WLB2GYN5NH, factKWJETKRBX7TK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow ((TopologyByExample.Appert) × (ℕ)) = (fun i ↦ (197664 : Nat).testBit i.val) :=
  Core.mk_realises 197664 (dec_false factTODC5WFXSJ4E) (dec_false factPL2BE24LR6EH) (dec_false factS2RDUDWKOV5V) (dec_false factWP4IDOAMVDE3) (dec_false fact63Z3AG4IORT5) (dec_true factZ3CFGZBIMOUU) (dec_false factKG4OXXTUDFMC) (dec_false fact5HCW52R7NBCT) (dec_false fact6XLHTTTOVZU2) (dec_false factMDHJ5H3EEUDP) (dec_true fact42Q6C4EVIROT) (dec_false factQD3XGEJZ34BQ) (dec_false factLW5EQRRLU4EQ) (dec_false factWNJGJVAKNCP6) (dec_false factGMUJLRPCE5AU) (dec_false factWZ7ICQP326C2) (dec_true factMTBQDDIT5SWD) (dec_true factIPOMWPSBXSKZ) (dec_false factUQIY3FLHMEC2) (dec_false factLI3ML7FOAW6G) (dec_false factIYUNXVTC4I6C) (dec_false factL5WLB2GYN5NH) (dec_false factKWJETKRBX7TK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ)), inferInstance, fact5WX2IQZEQYFB, realises187⟩
-- 00000100001000101100000: product(appert-space, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)))) := ⟨factVEXY3MSGYLMZ, factQF4ZQF4IILQG, factWYCZAG57LCCC, factZS5RZ2PHBX4E, factATAORGVYF5WQ, factD24LEPZE2DSH, factEWSQ5VGAILGL, factIGGNGXD2BF43, factGSCV5IATJJGQ, factYB3JPXLR5IKR, factFH646J6NOW75, factWMCR5Y7TJ7OB, factWT6RSMU3M54J, fact66QXLKF4ZD44, factKX3RRFQKR3O4, factELKWKOJ55TAL, factJ6BNLRBVUNFF, factRLTSFB7BCHNQ, factUZLSLK7AVP4I, factYTA5PYUH5MHS, factEUB6Q6V2BEHW, factBRLU5EZ6WOHP, factWKFV2V5KV2MM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow ((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)) = (fun i ↦ (214048 : Nat).testBit i.val) :=
  Core.mk_realises 214048 (dec_false factVEXY3MSGYLMZ) (dec_false factQF4ZQF4IILQG) (dec_false factWYCZAG57LCCC) (dec_false factZS5RZ2PHBX4E) (dec_false factATAORGVYF5WQ) (dec_true factD24LEPZE2DSH) (dec_false factEWSQ5VGAILGL) (dec_false factIGGNGXD2BF43) (dec_false factGSCV5IATJJGQ) (dec_false factYB3JPXLR5IKR) (dec_true factFH646J6NOW75) (dec_false factWMCR5Y7TJ7OB) (dec_false factWT6RSMU3M54J) (dec_false fact66QXLKF4ZD44) (dec_true factKX3RRFQKR3O4) (dec_false factELKWKOJ55TAL) (dec_true factJ6BNLRBVUNFF) (dec_true factRLTSFB7BCHNQ) (dec_false factUZLSLK7AVP4I) (dec_false factYTA5PYUH5MHS) (dec_false factEUB6Q6V2BEHW) (dec_false factBRLU5EZ6WOHP) (dec_false factWKFV2V5KV2MM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (WithDiscreteTopology ℝ)), inferInstance, factWSAOZDKWRZMQ, realises188⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
