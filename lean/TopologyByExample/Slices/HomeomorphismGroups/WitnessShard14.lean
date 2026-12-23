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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidTreeProperties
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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev spA556OTJOKKZH := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev spRVOQAN63MFHG := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev spRS5ZU6MYQDXV := TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spNKA5WLH4E642 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean
private noncomputable abbrev spTFOANHOIDHLP := (TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)
private noncomputable abbrev spPIDNBZBMC74W := (CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp7O2UARLQWBKQ := (ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spCRS5X4O5BQC7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev spUQXRNDGRMK3G := (TopologyByExample.Appert) × (ℕ × OnePoint ℕ)
private theorem fact2CAKJZJF7T47 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem factW7YH2WZ4QIHJ : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2W7GEV4TXFLB : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ factW7YH2WZ4QIHJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factSGXB5GEVEH2S : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ fact2W7GEV4TXFLB (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factE6SFFCYHVNBW : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factW7YH2WZ4QIHJ (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factBUDEDFFGJ2YX : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ Shared01.fact3L6H6WHKYNVI factW7YH2WZ4QIHJ (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factPRMXLJPRFKTB : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem factPZLLY4S3GYA4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factBUDEDFFGJ2YX (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factLQTRWRZX3WAM : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factPYHLCNXAWHYE (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factZOWNJIZNXCIA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicSP3Q2EB54K4Z _ _ _ _ _ _ Shared01.factREV4H6YGSS2R factLQTRWRZX3WAM Shared01.fact3L6H6WHKYNVI Shared01.factQAQGCL5UB5RH fact2W7GEV4TXFLB (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factZQP3QOZDY2IH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ fact2W7GEV4TXFLB (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factEI6OMLV4HYPQ : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h19 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h19
private theorem factD6YRZ36PPKAI : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicBTI3WTX5LYSO _ _ factEI6OMLV4HYPQ (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factSWEKIUFRWEIB : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogicPO62FX7M2V75 _ _ _ factPRMXLJPRFKTB factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factCGF7BAGXVLHA : ¬(TopologyByExample.HomogeneousSpace (spRS5ZU6MYQDXV)) :=
  propLogicHSOW4744KAQM _ _ Shared01.factTVSSW2OXBQ3Z (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spRS5ZU6MYQDXV)))
private theorem factBVXRRCZXS73U : ¬(TopologyByExample.BihomogeneousSpace (spRS5ZU6MYQDXV)) :=
  propLogicHSOW4744KAQM _ _ factCGF7BAGXVLHA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRS5ZU6MYQDXV)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h29 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUO7KT7644HP : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := by
  have h32 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h32
  have h31 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
  exact h31
private theorem factAFQEMLM4CH46 : ¬(PreconnectedSpace (spRS5ZU6MYQDXV)) :=
  have _h30 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h33 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := conditionNUO7KT7644HP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem factHRCB6UBJPR7Y : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRS5ZU6MYQDXV)) :=
  propLogicYFONIEFLNX4A _ _ _ factAFQEMLM4CH46 Shared01.factFUKELX2BLOR3 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spRS5ZU6MYQDXV)) (h2 := h2))
private theorem factCFHZLJ5QD7W6 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spRS5ZU6MYQDXV)) :=
  propLogicLWJE4IVQAAPA _ _ _ factAFQEMLM4CH46 Shared01.factCNDY5FFJIAC5 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spRS5ZU6MYQDXV)) (h2 := h2))
private theorem factA74IMV6JJNRR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRS5ZU6MYQDXV)) := TopologyByExample.HomeoGroups.threeOpenRigidDendrites_not_hfpp
private theorem fact5WO2Q5AWDKVX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRS5ZU6MYQDXV)) :=
  propLogicHSOW4744KAQM _ _ factBVXRRCZXS73U (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRS5ZU6MYQDXV)))
private theorem factTNWVGQF7D4JL : ¬(TopologyByExample.RigidSpace (spRVOQAN63MFHG)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factXMI3YSOQXRUE («conditional_rule.closed-extension-rigid» (X := (spRS5ZU6MYQDXV)))
private theorem factI6YIWHHCSB7F : TopologyByExample.FiniteHomeomorphismGroup (spRVOQAN63MFHG) :=
  propLogicKYWSBY647C7G _ _ Shared01.factQGQNNO6HWIOY («conditional_rule.closed-extension-finite-homeo» (X := (spRS5ZU6MYQDXV)))
private theorem factXQVHFO4XUCPI : TopologyByExample.CountableHomeomorphismGroup (spRVOQAN63MFHG) :=
  propLogicKYWSBY647C7G _ _ Shared01.factBNGXWQ3LWKLC («conditional_rule.closed-extension-countable-homeo» (X := (spRS5ZU6MYQDXV)))
private theorem fact5ZRO3X5GFNWU : ¬(TopologyByExample.AbelianHomeomorphismGroup (spRVOQAN63MFHG)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNKNKZXEBNDPL («conditional_rule.closed-extension-abelian-homeo» (X := (spRS5ZU6MYQDXV)))
private theorem factMKBXG4MKDYRO : TopologyByExample.TorsionHomeomorphismGroup (spRVOQAN63MFHG) :=
  propLogicKYWSBY647C7G _ _ Shared01.factZSUHCUGHHOXJ («conditional_rule.closed-extension-torsion-homeo» (X := (spRS5ZU6MYQDXV)))
private theorem fact6WP4EMXLBDEU : TopologyByExample.CompactOpenHomeoGroup (spRVOQAN63MFHG) :=
  propLogicKYWSBY647C7G _ _ Shared01.factMN55CKCDYSKJ («conditional_rule.closed-extension-compact-open-homeo-group» (X := (spRS5ZU6MYQDXV)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSCHLCCGWEZ37 : Nonempty (spRS5ZU6MYQDXV) := by
  have h54 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h54
  have h53 : Nonempty (spRS5ZU6MYQDXV) := inferInstance
  exact h53
private theorem factQRQ3XK32BGYC : ¬(TopologyByExample.HomogeneousSpace (spRVOQAN63MFHG)) :=
  have _h55 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (spRS5ZU6MYQDXV)))
private theorem factHAXU6FM3LF7Q : T0Space (spRVOQAN63MFHG) :=
  propLogicKYWSBY647C7G _ _ Shared01.factRLDFNOOPSIGS («conditional_rule.closed-extension-t0» (X := (spRS5ZU6MYQDXV)))
private theorem fact2R47ARGGOCC2 : ¬(T1Space (spRVOQAN63MFHG)) :=
  have _h61 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spRS5ZU6MYQDXV)))
private theorem factEK44TQXONJO6 : ¬(TopologyByExample.BihomogeneousSpace (spRVOQAN63MFHG)) :=
  propLogicNXLAYIACK4BU _ _ _ factHAXU6FM3LF7Q fact2R47ARGGOCC2 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spRVOQAN63MFHG)))
private theorem fact5VZ76CULFTFO : TopologyByExample.HasClosedPoint (spRS5ZU6MYQDXV) :=
  propLogicFB2KH5IHWZ4I _ _ _ Shared01.factR6PW77FFJNKC («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem factLMUZ2LOMGKKY : TopologyByExample.HasClosedPoint (spRVOQAN63MFHG) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5VZ76CULFTFO (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (spRS5ZU6MYQDXV)))
private theorem fact4TQAHJNXNE6Y : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRVOQAN63MFHG)) :=
  propLogicWXQKIVGF57I7 _ _ _ fact2R47ARGGOCC2 factLMUZ2LOMGKKY (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spRVOQAN63MFHG)) (h2 := h2))
private theorem factI3DVT5O3VACQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spRVOQAN63MFHG)) :=
  propLogicBTI3WTX5LYSO _ _ factQRQ3XK32BGYC (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spRVOQAN63MFHG)))
private theorem fact3XQDCNZLVNSP : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spRVOQAN63MFHG)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDCKW7ERRPXLZ («conditional_rule.closed-extension-finitely-many-orbits» (X := (spRS5ZU6MYQDXV)))
private theorem factMM4SVB6O3C43 : ¬(TopologyByExample.OpenOrbitsSpace (spRVOQAN63MFHG)) :=
  have _h75 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (spRS5ZU6MYQDXV)))
private theorem factMJY2GFELKCIS : TopologyByExample.HomeomorphismFixedPointProperty (spRVOQAN63MFHG) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (spRS5ZU6MYQDXV)))
private theorem factZWVBVIGLSSXT : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRVOQAN63MFHG)) :=
  propLogicBTI3WTX5LYSO _ _ factMM4SVB6O3C43 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spRVOQAN63MFHG)))
private theorem factH6RXGNNVBU3W : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRVOQAN63MFHG)) :=
  have _h82 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (spRS5ZU6MYQDXV)))
private theorem factJAIJFRTV3KM6 : ¬(T2Space (spRVOQAN63MFHG)) :=
  have _h86 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spRS5ZU6MYQDXV)))
private theorem factDVLD7IQ6SWJC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRVOQAN63MFHG)) :=
  propLogicNXLAYIACK4BU _ _ _ factHAXU6FM3LF7Q factJAIJFRTV3KM6 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spRVOQAN63MFHG)))
private theorem factOYYWME2OSQCA : ¬(CompactSpace (spRVOQAN63MFHG)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact47AJEK7Q6DQ2 («conditional_rule.closed-extension-compact» (X := (spRS5ZU6MYQDXV)))
private theorem factU5RVLEFH7JEE : TopologyByExample.PathPreconnectedSpace (spRVOQAN63MFHG) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (spRS5ZU6MYQDXV)))
private theorem factZF5FLXTJGZVM : PreconnectedSpace (spRVOQAN63MFHG) :=
  propLogicOVQ5B3QYRHE2 _ _ factU5RVLEFH7JEE (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spRVOQAN63MFHG)))
private theorem factI5RJWRBEBAAB : ¬(TopologicalSpace.MetrizableSpace (spRVOQAN63MFHG)) :=
  propLogicHSOW4744KAQM _ _ factJAIJFRTV3KM6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spRVOQAN63MFHG)))
private theorem factPOSZSECWXVTQ : ¬(ZeroDimensionalSpace (spRVOQAN63MFHG)) :=
  have _h99 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spRS5ZU6MYQDXV)))
private theorem factTQWNR6TECQ4V : ¬(DiscreteTopology (spRVOQAN63MFHG)) :=
  propLogicHSOW4744KAQM _ _ factPOSZSECWXVTQ (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (spRVOQAN63MFHG)))
private theorem factRUJ6F7QZIRX4 : ¬(Finite (spRVOQAN63MFHG)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factE3G6L5VJYG5K («conditional_rule.closed-extension-finite» (X := (spRS5ZU6MYQDXV)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h106 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h106
  have h105 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h106
    exact (inferInstance))
  exact h105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h108 : Nonempty (OnePoint ℕ) := inferInstance
  exact h108
private theorem factB57HOVINYIEO : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h107 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h109 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factGPCJQD7BK4XP : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem factZU7WIPLS4G2S : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factGPCJQD7BK4XP (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem factM7CMSEECE7E5 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h114 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h115 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factPK7RQCCJAFIQ : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h118 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h119 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factFROG25VMUTNP : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h122 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h123 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factCCGBX7GPPMYA : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem factFTHBFUOWRCFN : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogicHSOW4744KAQM _ _ factCCGBX7GPPMYA (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem factMFDYU3LJ6NMJ : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogicHSOW4744KAQM _ _ factFTHBFUOWRCFN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem factMFTU36S6WN2F : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factMFDYU3LJ6NMJ (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem factAU3UBKDCBL2K : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h132 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h133 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicSUEAREA4GWFT _ _ _ _ _ Shared01.factHGPMQ6ALBPPA Shared01.factECCDRE7LBHV6 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factYRHNHVCF7MG5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem factKVUHZAK5S3WU : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h136 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h137 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factGFKFR5NLJZ3A («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factJ34XNDEZTDYO : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem factLN4ZG2CI54LS : Countable (OnePoint ℕ) :=
  propLogicKYWSBY647C7G _ _ Shared01.factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem factRTTNVUDONCGZ : Countable (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factHOXYCXMPGV2K factLN4ZG2CI54LS (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factGCM5ISQDUGI5 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h145 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAHLBXSEGHYIE _ _ Shared01.factKE7NWQH5YH4U («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factMMEJ2YRXGLOV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogicIILMPSK7RW6E _ _ _ factRTTNVUDONCGZ factGCM5ISQDUGI5 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem factJ2GOAVAFZBGV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogicHSOW4744KAQM _ _ factMFDYU3LJ6NMJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem factX65BABHNUSAI : T1Space (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factJLP57V5TYRIU Shared01.factLEYTNCXV3O3B (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factZCJ2R66BAZKU : T2Space (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factSKNEE3JBF5W7 Shared01.fact62R5D6IZTYWE (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factEALFXD5NEGMN : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h155 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h156 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factZB3CNZBP7A7U : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h159 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h160 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factZGA4XCTFDWJT : TopologicalSpace.MetrizableSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factFRIZUOMV3AWQ (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint ℕ)))
private theorem factLYHO6WW66X5W : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact3PQJRGBLGRZY factZGA4XCTFDWJT (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factCGUAQASW7VPA : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factGPCJQD7BK4XP (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem factWFS7G4UZ5YMI : T0Space (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact653MRF5ZY6ZJ Shared01.factI5XKYE2TLSHR (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factMWVR5ON7VTPP : TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642) :=
  have h173 : ∀ x : TopologyByExample.Spaces.Incidence.boolean.G, x⁻¹ = x := TopologyByExample.Spaces.Incidence.boolean_inv
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    let h_boolean := h173
    exact (TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3RPUQTJPHT7R : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := by
  have h174 : (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642))
  have h171 : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := propLogic2ONNXVYZFURY (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) factMWVR5ON7VTPP h174
  exact h171
private theorem factZ777CH2U65KG : ¬(TopologyByExample.BiconnectedSpace (spNKA5WLH4E642)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSCE67UJURZTB : ¬(Subsingleton (spNKA5WLH4E642)) := by
  have h177 : (Subsingleton (spNKA5WLH4E642)) → (TopologyByExample.BiconnectedSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : Subsingleton (spNKA5WLH4E642) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (spNKA5WLH4E642))
  have h175 : ¬(Subsingleton (spNKA5WLH4E642)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (spNKA5WLH4E642)) (Subsingleton (spNKA5WLH4E642)) factZ777CH2U65KG h177
  exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJU23IZ3A4ZDI : ¬(TopologyByExample.RigidSpace (spNKA5WLH4E642)) := by
  have h178 : (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.RigidSpace (spNKA5WLH4E642)) → (Subsingleton (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.RigidSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (spNKA5WLH4E642))
  have h170 : ¬(TopologyByExample.RigidSpace (spNKA5WLH4E642)) := propLogicZZGHTQPGM6GV (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.RigidSpace (spNKA5WLH4E642)) (Subsingleton (spNKA5WLH4E642)) fact3RPUQTJPHT7R factSCE67UJURZTB h178
  exact h170
private theorem factPDTJWXUOQKB3 : ¬(Finite (spNKA5WLH4E642)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJIBTA3Y6Z22W : ¬(TopologyByExample.FiniteHomeomorphismGroup (spNKA5WLH4E642)) := by
  have h181 : (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.FiniteHomeomorphismGroup (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (spNKA5WLH4E642) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h179 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spNKA5WLH4E642)) := propLogic7P4VMALEVM6E (Finite (spNKA5WLH4E642)) (TopologyByExample.FiniteHomeomorphismGroup (spNKA5WLH4E642)) (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) fact3RPUQTJPHT7R factPDTJWXUOQKB3 h181
  exact h179
private theorem factVW4HGOBSKRBI : Countable (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
private theorem factAKPBQFKOEFZP : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH6UQOROPTFQJ : TopologyByExample.CountableHomeomorphismGroup (spNKA5WLH4E642) := by
  have h185 : (Countable (spNKA5WLH4E642)) → (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.CountableHomeomorphismGroup (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : Countable (spNKA5WLH4E642) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spNKA5WLH4E642))
  have h182 : TopologyByExample.CountableHomeomorphismGroup (spNKA5WLH4E642) := propLogicB6XQEAJICZUX (Countable (spNKA5WLH4E642)) (TopologyByExample.CountableHomeomorphismGroup (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factVW4HGOBSKRBI factAKPBQFKOEFZP h185
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGWN5MG7UZHEI : TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642) := by
  have h187 : (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642))
  have h186 : TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642) := propLogicZ5QG5UVBVFQI (TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642)) (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factAKPBQFKOEFZP factMWVR5ON7VTPP h187
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ6VUAPSQM5AZ : TopologyByExample.TorsionHomeomorphismGroup (spNKA5WLH4E642) := by
  have h189 : (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642)) → (TopologyByExample.TorsionHomeomorphismGroup (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spNKA5WLH4E642))
  have h188 : TopologyByExample.TorsionHomeomorphismGroup (spNKA5WLH4E642) := propLogicIRMZMUXRMMDI (TopologyByExample.AbelianHomeomorphismGroup (spNKA5WLH4E642)) (TopologyByExample.BihomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.TorsionHomeomorphismGroup (spNKA5WLH4E642)) factMWVR5ON7VTPP factGWN5MG7UZHEI h189
  exact h188
private theorem factSIATPBE4VEHH : TopologyByExample.CompactOpenHomeoGroup (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ6L6F4A335Q3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spNKA5WLH4E642)) := by
  have h192 : (TopologyByExample.StronglyTwoHomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h191 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spNKA5WLH4E642)) := propLogic4UB2S7LKD7V7 (Finite (spNKA5WLH4E642)) (TopologyByExample.StronglyTwoHomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factAKPBQFKOEFZP factPDTJWXUOQKB3 h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX43A2JXG7OQK : TopologyByExample.FinitelyManyOrbitsSpace (spNKA5WLH4E642) := by
  have h194 : (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.FinitelyManyOrbitsSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spNKA5WLH4E642))
  have h193 : TopologyByExample.FinitelyManyOrbitsSpace (spNKA5WLH4E642) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spNKA5WLH4E642)) (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) fact3RPUQTJPHT7R h194
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5ZT5TGIFHRLT : TopologyByExample.OpenOrbitsSpace (spNKA5WLH4E642) := by
  have h196 : (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.OpenOrbitsSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : TopologyByExample.HomogeneousSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spNKA5WLH4E642))
  have h195 : TopologyByExample.OpenOrbitsSpace (spNKA5WLH4E642) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.OpenOrbitsSpace (spNKA5WLH4E642)) fact3RPUQTJPHT7R h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2SBGY5JQ6PXT : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spNKA5WLH4E642)) := by
  have h198 : (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.HomeomorphismFixedPointProperty (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spNKA5WLH4E642) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h197 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spNKA5WLH4E642)) := propLogic7P4VMALEVM6E (Finite (spNKA5WLH4E642)) (TopologyByExample.HomeomorphismFixedPointProperty (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factAKPBQFKOEFZP factPDTJWXUOQKB3 h198
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLKOX46GHI6PV : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spNKA5WLH4E642)) := by
  have h200 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spNKA5WLH4E642)) → (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h199 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spNKA5WLH4E642)) := propLogic4UB2S7LKD7V7 (Finite (spNKA5WLH4E642)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factAKPBQFKOEFZP factPDTJWXUOQKB3 h200
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYG3XKTOHPYY2 : ¬(DiscreteTopology (spNKA5WLH4E642)) := by
  have h203 : (DiscreteTopology (spNKA5WLH4E642)) → (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : DiscreteTopology (spNKA5WLH4E642) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h202 : ¬(DiscreteTopology (spNKA5WLH4E642)) := propLogicT6Q6UI2ZKA6R (DiscreteTopology (spNKA5WLH4E642)) (Finite (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factAKPBQFKOEFZP factPDTJWXUOQKB3 h203
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRCEHH6GIKHHU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNKA5WLH4E642)) := by
  have h204 : (Countable (spNKA5WLH4E642)) → (¬(DiscreteTopology (spNKA5WLH4E642))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spNKA5WLH4E642))) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : Countable (spNKA5WLH4E642) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNKA5WLH4E642)))
  have h201 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNKA5WLH4E642)) := propLogicIILMPSK7RW6E (Countable (spNKA5WLH4E642)) (TopologyByExample.CountableDenseHomogeneousSpace (spNKA5WLH4E642)) (DiscreteTopology (spNKA5WLH4E642)) factVW4HGOBSKRBI factYG3XKTOHPYY2 h204
  exact h201
private theorem factHESD7DUBQHRT : T1Space (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUKNPFGUVD57A : T0Space (spNKA5WLH4E642) := by
  have h208 : (T1Space (spNKA5WLH4E642)) → (T0Space (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : T1Space (spNKA5WLH4E642) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spNKA5WLH4E642))
  have h206 : T0Space (spNKA5WLH4E642) := propLogicOVQ5B3QYRHE2 (T0Space (spNKA5WLH4E642)) (T1Space (spNKA5WLH4E642)) factHESD7DUBQHRT h208
  exact h206
private theorem factSGGVQWEMP2F2 : TopologicalSpace.NoetherianSpace (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4MS5QYDL5ZYU : ¬(TopologyByExample.KCSpace (spNKA5WLH4E642)) := by
  have h212 : (TopologicalSpace.NoetherianSpace (spNKA5WLH4E642)) → (TopologyByExample.KCSpace (spNKA5WLH4E642)) → (Finite (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spNKA5WLH4E642) := h1
    let : TopologyByExample.KCSpace (spNKA5WLH4E642) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (spNKA5WLH4E642))
  have h210 : ¬(TopologyByExample.KCSpace (spNKA5WLH4E642)) := propLogic7P4VMALEVM6E (Finite (spNKA5WLH4E642)) (TopologyByExample.KCSpace (spNKA5WLH4E642)) (TopologicalSpace.NoetherianSpace (spNKA5WLH4E642)) factSGGVQWEMP2F2 factPDTJWXUOQKB3 h212
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3GVOYA6OXYM3 : ¬(T2Space (spNKA5WLH4E642)) := by
  have h213 : (T2Space (spNKA5WLH4E642)) → (TopologyByExample.KCSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : T2Space (spNKA5WLH4E642) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (spNKA5WLH4E642))
  have h209 : ¬(T2Space (spNKA5WLH4E642)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (spNKA5WLH4E642)) (T2Space (spNKA5WLH4E642)) fact4MS5QYDL5ZYU h213
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTLJOTITDONAM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNKA5WLH4E642)) := by
  have h214 : (T0Space (spNKA5WLH4E642)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spNKA5WLH4E642)) → (T2Space (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2
    let : T0Space (spNKA5WLH4E642) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spNKA5WLH4E642) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spNKA5WLH4E642))
  have h205 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNKA5WLH4E642)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spNKA5WLH4E642)) (T0Space (spNKA5WLH4E642)) (T2Space (spNKA5WLH4E642)) factUKNPFGUVD57A fact3GVOYA6OXYM3 h214
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDZ6AJDJ4RVIA : CompactSpace (spNKA5WLH4E642) := by
  have h216 : (TopologicalSpace.NoetherianSpace (spNKA5WLH4E642)) → (CompactSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : TopologicalSpace.NoetherianSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (spNKA5WLH4E642))
  have h215 : CompactSpace (spNKA5WLH4E642) := propLogicOVQ5B3QYRHE2 (CompactSpace (spNKA5WLH4E642)) (TopologicalSpace.NoetherianSpace (spNKA5WLH4E642)) factSGGVQWEMP2F2 h216
  exact h215
private theorem fact6JCJI427MUEM : PreirreducibleSpace (spNKA5WLH4E642) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5YETKGBASITR : TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642) := by
  have h220 : (PreirreducibleSpace (spNKA5WLH4E642)) → (TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : PreirreducibleSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642))
  have h218 : TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spNKA5WLH4E642)) (TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642)) fact6JCJI427MUEM h220
  exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFRW5SSO6TDYJ : PreconnectedSpace (spNKA5WLH4E642) := by
  have h221 : (TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642)) → (PreconnectedSpace (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spNKA5WLH4E642))
  have h217 : PreconnectedSpace (spNKA5WLH4E642) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spNKA5WLH4E642)) (TopologyByExample.StronglyConnectedSpace (spNKA5WLH4E642)) fact5YETKGBASITR h221
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNEPFJUT7QTQL : ¬(TopologicalSpace.MetrizableSpace (spNKA5WLH4E642)) := by
  have h223 : (CompactSpace (spNKA5WLH4E642)) → (TopologicalSpace.MetrizableSpace (spNKA5WLH4E642)) → (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) → (DiscreteTopology (spNKA5WLH4E642)) := by
    clear * -
    let X : Type _ := spNKA5WLH4E642
    intro h1 h2 h3
    let : CompactSpace (spNKA5WLH4E642) := h1
    let : TopologicalSpace.MetrizableSpace (spNKA5WLH4E642) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spNKA5WLH4E642))
  have h222 : ¬(TopologicalSpace.MetrizableSpace (spNKA5WLH4E642)) := propLogicIKPKEEQQCJIO (CompactSpace (spNKA5WLH4E642)) (DiscreteTopology (spNKA5WLH4E642)) (TopologicalSpace.MetrizableSpace (spNKA5WLH4E642)) (TopologyByExample.UniquelyHomogeneousSpace (spNKA5WLH4E642)) factDZ6AJDJ4RVIA factAKPBQFKOEFZP factYG3XKTOHPYY2 h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYD467XQHQ3N7 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h225 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35K5G4BI2PVC : Nonempty (ℕ × OnePoint ℕ) := by
  have h228 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h228
  have h229 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  let : Nonempty (OnePoint ℕ) := h229
  have h227 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h227
private theorem factIFLMRLRE6JQD : ¬(TopologyByExample.RigidSpace (spTFOANHOIDHLP)) :=
  have _h226 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h230 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factPZO6OBITIBMD («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factUDXXUXJXTBUA : ¬(TopologyByExample.FiniteHomeomorphismGroup (spTFOANHOIDHLP)) :=
  have _h233 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h234 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7M7AF3B7PXR4 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact5GY6FCRLHETE : ¬(TopologyByExample.CountableHomeomorphismGroup (spTFOANHOIDHLP)) :=
  have _h237 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h238 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factF7VSCRFPUFIZ («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factGL5PVJ3TLJS2 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTFOANHOIDHLP)) :=
  have _h241 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h242 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact74NJ5NH3FEGV («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factQWACJMJRJNJI : ¬(TopologyByExample.TorsionHomeomorphismGroup (spTFOANHOIDHLP)) :=
  have _h245 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h246 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact3HRQSEWRCWA4 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factXKSAJ2YNFTG4 : ¬(TopologyByExample.CompactOpenHomeoGroup (spTFOANHOIDHLP)) :=
  have _h249 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicRUSYUGIJ3EIT _ _ _ _ Shared01.factCFKXWTVWWK5X factZCJ2R66BAZKU factGPCJQD7BK4XP («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factEC7ISC5LBEZI : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factJY2G4VY62ZXB Shared01.fact6TTNLTE7KU5N (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factWCY3UUQRPRVE : TopologyByExample.ScatteredSpace (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factFI3U2AZJSOAV factEC7ISC5LBEZI (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factWPAMLHK35OR3 : ¬(DiscreteTopology (spTFOANHOIDHLP)) :=
  have _h257 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.factSJ6HWXWMFZT3 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factJV4XYWRTMIMS : ¬(TopologyByExample.HomogeneousSpace (spTFOANHOIDHLP)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factWCY3UUQRPRVE factWPAMLHK35OR3 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spTFOANHOIDHLP)))
private theorem factFEEOVID6H7CX : ¬(TopologyByExample.BihomogeneousSpace (spTFOANHOIDHLP)) :=
  propLogicHSOW4744KAQM _ _ factJV4XYWRTMIMS (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTFOANHOIDHLP)))
private theorem factYZP6UIT72Y22 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTFOANHOIDHLP)) :=
  propLogicBTI3WTX5LYSO _ _ factFEEOVID6H7CX (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spTFOANHOIDHLP)))
private theorem fact7E5ML7GD3IZM : ¬(PreconnectedSpace (spTFOANHOIDHLP)) :=
  have _h266 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h267 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7MENM4UNML4U («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact2SXHALDZLPO3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTFOANHOIDHLP)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7E5ML7GD3IZM factWPAMLHK35OR3 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTFOANHOIDHLP)) (h2 := h2))
private theorem factNAH5GYNUSZ3E : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (spTFOANHOIDHLP)) :=
  have _h272 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h273 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPR4KSJUQ6IKC («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factO77O3OAC7FKU : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spTFOANHOIDHLP)) :=
  propLogic7P4VMALEVM6E _ _ _ factWCY3UUQRPRVE factNAH5GYNUSZ3E (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (spTFOANHOIDHLP)))
private theorem factXO7KACQ6F4RQ : ¬(TopologyByExample.OpenOrbitsSpace (spTFOANHOIDHLP)) :=
  propLogic7P4VMALEVM6E _ _ _ factWCY3UUQRPRVE factWPAMLHK35OR3 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spTFOANHOIDHLP)))
private theorem factXES3GBIKPBXC : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spTFOANHOIDHLP)) :=
  have _h279 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h280 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicJTINVRQPEKBV _ _ _ factKVUHZAK5S3WU («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factV7SUX4KN3OFS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spTFOANHOIDHLP)) :=
  propLogicBTI3WTX5LYSO _ _ factXO7KACQ6F4RQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spTFOANHOIDHLP)))
private theorem factFWGFH5QWQTU4 : ¬(TopologicalSpace.SeparableSpace (spTFOANHOIDHLP)) :=
  have _h286 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.factQCXVDIWNNY3G («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factGWAMLHAUWVC4 : TopologyByExample.CountableDenseHomogeneousSpace (spTFOANHOIDHLP) :=
  propLogicCMPIRBUYC3IY _ _ factFWGFH5QWQTU4 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spTFOANHOIDHLP)) (h1 := h1))
private theorem factQKXKNQRZJ2VN : SigmaCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factSEID3ZHK6EUD : SigmaCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
private theorem factJE7WTWHFAT7D : SigmaCompactSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factZZIFOKLGS7S3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint ℕ)))
private theorem factV3QIZQTD6FP5 : SigmaCompactSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ factSEID3ZHK6EUD factJE7WTWHFAT7D (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factU4RUBEPKMODC : SigmaCompactSpace (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ factQKXKNQRZJ2VN factV3QIZQTD6FP5 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factCRZGMKNFOZME : WeaklyLocallyCompactSpace (OnePoint ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factZZIFOKLGS7S3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint ℕ)))
private theorem fact6WM2ORAEAA54 : WeaklyLocallyCompactSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factCB4WWIUZAGXW factCRZGMKNFOZME (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factSUKRE6B552XJ : WeaklyLocallyCompactSpace (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factR5573RZYPUA7 fact6WM2ORAEAA54 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factZAG6EFVZWUUU : ¬(∀ S : Set (Set (spTFOANHOIDHLP)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h307 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.fact5CRK32YYBDWA («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact7OALMJFHZYEX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTFOANHOIDHLP)) :=
  propLogic7L4ZFDP6ZX4U _ _ _ _ factU4RUBEPKMODC factSUKRE6B552XJ factZAG6EFVZWUUU (fun _ _ _ ↦ «conditional_rule.admits-group-structure-sigma-compact-weakly-locally-compact-implies-countable-chain-condition» (X := (spTFOANHOIDHLP)))
private theorem factCZYMEMCPREXQ : T1Space (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact4QRXM5GZXIKM factX65BABHNUSAI (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact3G2WF27VIMWY : T2Space (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factCFKXWTVWWK5X factZCJ2R66BAZKU (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact3IJ3UCBDIOQA : ¬(CompactSpace (spTFOANHOIDHLP)) :=
  have _h315 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h316 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFV2LFWBCLOWO _ _ _ factEALFXD5NEGMN («conditional_rule.product-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact4HATKB56LDIQ : ¬(TopologicalSpace.MetrizableSpace (spTFOANHOIDHLP)) :=
  have _h319 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h320 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGW3PWAKDWMXW («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factVK7WA4YWCGVN : ¬(Finite (spTFOANHOIDHLP)) :=
  have _h323 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h324 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPO3CHGZ4KQ2Y («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factBL6PAG5WCTWN : T0Space (spTFOANHOIDHLP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7CFGPFQGNJCG factWFS7G4UZ5YMI (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25XC75I46JMY : Nonempty TopologyByExample.Appert := by
  have h329 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h329
private theorem factK2SP6RGHMIJC : ¬(TopologyByExample.RigidSpace (spUQXRNDGRMK3G)) :=
  have _h330 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h331 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factZ7IWHFFXX5OM : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUQXRNDGRMK3G)) :=
  have _h334 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h335 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact52JOFXTXSXLN : ¬(TopologyByExample.CountableHomeomorphismGroup (spUQXRNDGRMK3G)) :=
  have _h338 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h339 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact5QNVP4NK767F : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUQXRNDGRMK3G)) :=
  have _h342 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h343 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact3USHILSALJQM : ¬(TopologyByExample.TorsionHomeomorphismGroup (spUQXRNDGRMK3G)) :=
  have _h346 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h347 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factTWNW7DHVN6LQ : ¬(TopologyByExample.CompactOpenHomeoGroup (spUQXRNDGRMK3G)) :=
  have _h350 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicRUSYUGIJ3EIT _ _ _ _ Shared01.factG2RMWR4NNPVS factZCJ2R66BAZKU factGPCJQD7BK4XP («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factKEYWHFQM7TRE : TopologyByExample.ScatteredSpace (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factY73BQNC3R56T factEC7ISC5LBEZI (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factGVCMRNMLOC47 : ¬(DiscreteTopology (spUQXRNDGRMK3G)) :=
  have _h356 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factS6KY27T4U5S7 : ¬(TopologyByExample.HomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKEYWHFQM7TRE factGVCMRNMLOC47 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spUQXRNDGRMK3G)))
private theorem factYB6IHAHZBNXE : ¬(TopologyByExample.BihomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogicHSOW4744KAQM _ _ factS6KY27T4U5S7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spUQXRNDGRMK3G)))
private theorem fact3IUDGEJKIJGQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogicBTI3WTX5LYSO _ _ factYB6IHAHZBNXE (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spUQXRNDGRMK3G)))
private theorem fact3WMO4F5UMAUU : ¬(PreconnectedSpace (spUQXRNDGRMK3G)) :=
  have _h365 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h366 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAFIY25CAOXW7 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factF6OVRHQMHYUH : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact3WMO4F5UMAUU factGVCMRNMLOC47 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spUQXRNDGRMK3G)) (h2 := h2))
private theorem factS6KOSIDKR4CQ : TopologyByExample.FinitelyManyOrbitsSpace (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factNE5KQ7U6YY5E factYRHNHVCF7MG5 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factABJVHSVSJRSV : ¬(TopologyByExample.OpenOrbitsSpace (spUQXRNDGRMK3G)) :=
  propLogic7P4VMALEVM6E _ _ _ factKEYWHFQM7TRE factGVCMRNMLOC47 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spUQXRNDGRMK3G)))
private theorem factS7V262A3HADZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spUQXRNDGRMK3G)) :=
  have _h374 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h375 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicJTINVRQPEKBV _ _ _ factKVUHZAK5S3WU («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factVUJO42AO5PRD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogicBTI3WTX5LYSO _ _ factABJVHSVSJRSV (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spUQXRNDGRMK3G)))
private theorem factFYL3UPBNOF7Z : Countable (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZXTWZKQ442DB factRTTNVUDONCGZ (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factVU4AXWTZHATV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUQXRNDGRMK3G)) :=
  propLogicIILMPSK7RW6E _ _ _ factFYL3UPBNOF7Z factGVCMRNMLOC47 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (spUQXRNDGRMK3G)) (h2 := h2))
private theorem fact52C3HNN3DUAF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUQXRNDGRMK3G)) :=
  propLogicHSOW4744KAQM _ _ factYB6IHAHZBNXE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spUQXRNDGRMK3G)))
private theorem factLK7JC3YSCKN5 : T1Space (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact3XCEXMARS2QN factX65BABHNUSAI (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factK74V7FYEK3ZR : T2Space (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factG2RMWR4NNPVS factZCJ2R66BAZKU (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factVAIIPHZIE7MN : ¬(CompactSpace (spUQXRNDGRMK3G)) :=
  have _h390 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h391 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact22M5FNB7Y42J : ¬(TopologicalSpace.MetrizableSpace (spUQXRNDGRMK3G)) :=
  have _h394 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h395 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact2ZLD6VWITXOY : ¬(Finite (spUQXRNDGRMK3G)) :=
  have _h398 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  have _h399 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem factN5AF75QQZ6GD : T0Space (spUQXRNDGRMK3G) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQ4JIYQXSO2LS factWFS7G4UZ5YMI (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h405 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h405
private theorem factGUCZTY2N3QZR : ¬(TopologyByExample.RigidSpace (sp7O2UARLQWBKQ)) :=
  have _h404 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h406 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factB57HOVINYIEO («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factT4SU44D7XCYE : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7O2UARLQWBKQ)) :=
  have _h409 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h410 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factZU7WIPLS4G2S («conditional_rule.product-finite-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMEJUW77RK7KF : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7O2UARLQWBKQ)) :=
  have _h413 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h414 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factM7CMSEECE7E5 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factL3QZEABOHJHG : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7O2UARLQWBKQ)) :=
  have _h417 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h418 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factPK7RQCCJAFIQ («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZESXIDB7MQYC : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7O2UARLQWBKQ)) :=
  have _h421 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h422 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factFROG25VMUTNP («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6N6HJAQRL6GM : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7O2UARLQWBKQ)) :=
  have _h425 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7VBNBZ2AMHZD _ _ _ _ factZCJ2R66BAZKU Shared01.factCYRCHJDVSCFT factGPCJQD7BK4XP («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXN2P2OLCQ6CA : TopologyByExample.ScatteredSpace (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factEC7ISC5LBEZI Shared01.factJNCWB67SN4MT (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factBETCQJEYVKSQ : ¬(DiscreteTopology (sp7O2UARLQWBKQ)) :=
  have _h431 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ factGCM5ISQDUGI5 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5HKEATVEG4IR : ¬(TopologyByExample.HomogeneousSpace (sp7O2UARLQWBKQ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factXN2P2OLCQ6CA factBETCQJEYVKSQ (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp7O2UARLQWBKQ)))
private theorem factVNKFCGRLJWRA : ¬(TopologyByExample.BihomogeneousSpace (sp7O2UARLQWBKQ)) :=
  propLogicHSOW4744KAQM _ _ fact5HKEATVEG4IR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7O2UARLQWBKQ)))
private theorem factMXX53MIFASQQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7O2UARLQWBKQ)) :=
  propLogicBTI3WTX5LYSO _ _ factVNKFCGRLJWRA (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7O2UARLQWBKQ)))
private theorem fact25OT3C5C4DNC : ¬(PreconnectedSpace (sp7O2UARLQWBKQ)) :=
  have _h440 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h441 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ factZB3CNZBP7A7U («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHHODXJYTQKP7 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7O2UARLQWBKQ)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact25OT3C5C4DNC factBETCQJEYVKSQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7O2UARLQWBKQ)) (h2 := h2))
private theorem factVCI7PU6R3RJK : TopologyByExample.FinitelyManyOrbitsSpace (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRHNHVCF7MG5 Shared01.factSZH3P2X2HONA (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6X434K5MIUT3 : ¬(TopologyByExample.OpenOrbitsSpace (sp7O2UARLQWBKQ)) :=
  propLogic7P4VMALEVM6E _ _ _ factXN2P2OLCQ6CA factBETCQJEYVKSQ (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp7O2UARLQWBKQ)))
private theorem factXC4QUINQQVG3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7O2UARLQWBKQ)) :=
  have _h449 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h450 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicAQEP42RROULG _ _ _ factKVUHZAK5S3WU («conditional_rule.product-hfpp-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factBAECIYFVBLO2 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7O2UARLQWBKQ)) :=
  propLogicBTI3WTX5LYSO _ _ fact6X434K5MIUT3 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7O2UARLQWBKQ)))
private theorem factBCEATSHC3Q5D : ¬(TopologicalSpace.SeparableSpace (sp7O2UARLQWBKQ)) :=
  have _h456 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.factER7QJZGDO7KY («conditional_rule.product-separable-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factN5KSEVUJ2BYI : TopologyByExample.CountableDenseHomogeneousSpace (sp7O2UARLQWBKQ) :=
  propLogicCMPIRBUYC3IY _ _ factBCEATSHC3Q5D (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7O2UARLQWBKQ)) (h1 := h1))
private theorem fact6ASTWSC2NJYN : SigmaCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4QKUINTVUHZ6 : SigmaCompactSpace (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factV3QIZQTD6FP5 fact6ASTWSC2NJYN (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTUEXU5YDRMZY : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factBVQMSKBYP63C : WeaklyLocallyCompactSpace (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact6WM2ORAEAA54 factTUEXU5YDRMZY (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHKEDOQQPTSP7 : ¬(∀ S : Set (Set (sp7O2UARLQWBKQ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h469 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factFNNI5Y5H4FWQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7O2UARLQWBKQ)) :=
  propLogic7L4ZFDP6ZX4U _ _ _ _ fact4QKUINTVUHZ6 factBVQMSKBYP63C factHKEDOQQPTSP7 (fun _ _ _ ↦ «conditional_rule.admits-group-structure-sigma-compact-weakly-locally-compact-implies-countable-chain-condition» (X := (sp7O2UARLQWBKQ)))
private theorem factB2NSJH75WUSM : T1Space (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factX65BABHNUSAI Shared01.factFQRKGSYNHZJO (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIPV36AX4UWUP : T2Space (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factZCJ2R66BAZKU Shared01.factCYRCHJDVSCFT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2VZRMNZPLQS2 : ¬(CompactSpace (sp7O2UARLQWBKQ)) :=
  have _h477 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h478 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ factEALFXD5NEGMN («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLD7ZU3IYZQQZ : ¬(TopologicalSpace.MetrizableSpace (sp7O2UARLQWBKQ)) :=
  have _h481 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h482 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7FS6QTHPHNLK : ¬(Finite (sp7O2UARLQWBKQ)) :=
  have _h485 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ factCGUAQASW7VPA («conditional_rule.product-finite» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact75YP56VXPLL6 : T0Space (sp7O2UARLQWBKQ) :=
  propLogicZ5QG5UVBVFQI _ _ _ factWFS7G4UZ5YMI Shared01.factTU6RBZIMIH3Y (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIFF6RNNSGWHQ : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.fact2THHJDDUCC6Q Shared01.factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factFNETJB5N3XTA : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factIFF6RNNSGWHQ (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factLXWMGJCQNL7G : ¬(TopologyByExample.RigidSpace (spA556OTJOKKZH)) :=
  propLogicNACS6WE5I6RT _ _ _ factFNETJB5N3XTA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factW3AAS5KZAZNM : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.fact2THHJDDUCC6Q Shared01.factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact3VS4X3HBHCRL : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogicBTI3WTX5LYSO _ _ factW3AAS5KZAZNM (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factYAT3UN6TIIRX : ¬(TopologyByExample.FiniteHomeomorphismGroup (spA556OTJOKKZH)) :=
  propLogicNACS6WE5I6RT _ _ _ fact3VS4X3HBHCRL («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem fact5BEKPUSYUJWZ : ¬(TopologyByExample.CountableHomeomorphismGroup (spA556OTJOKKZH)) :=
  propLogicNACS6WE5I6RT _ _ _ factW3AAS5KZAZNM («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factF2KYTFRIUYRD : ¬(TopologyByExample.AbelianHomeomorphismGroup (spA556OTJOKKZH)) :=
  propLogicNACS6WE5I6RT _ _ _ factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factOZ26GRK3SJN3 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared01.fact2THHJDDUCC6Q Shared01.factF7R3VDAWISQO (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factY3RRYHS5JPQC : ¬(TopologyByExample.TorsionHomeomorphismGroup (spA556OTJOKKZH)) :=
  propLogicNACS6WE5I6RT _ _ _ factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBLYAKANVLBQS : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h512 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h512
  have h513 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h512
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h513
  have h511 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h512
    let h_infinite := h513
    exact (inferInstance))
  exact h511
private theorem fact3W47ZGTCEXF6 : TopologyByExample.CompactOpenHomeoGroup (spA556OTJOKKZH) :=
  have _h514 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h515 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact2THHJDDUCC6Q Shared01.factSJLJEIMQ2AVQ Shared01.factMN55CKCDYSKJ Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factLI67UUXLWA7Y : ¬(TopologyByExample.HomogeneousSpace (spA556OTJOKKZH)) :=
  have _h518 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h519 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared01.factXC5ZBSVKEHAS Shared01.factMYCIUQKCSB6H («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem fact62HFQT2RQ5Z4 : ¬(TopologyByExample.BihomogeneousSpace (spA556OTJOKKZH)) :=
  propLogicHSOW4744KAQM _ _ factLI67UUXLWA7Y (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spA556OTJOKKZH)))
private theorem factOMPW3ZSJ4LEZ : ¬(PreconnectedSpace (spA556OTJOKKZH)) :=
  have _h525 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h526 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem fact2I7ZYRA7OBFC : ¬(TotallySeparatedSpace (spA556OTJOKKZH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFUKELX2BLOR3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factHQ2OTVXO36HV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spA556OTJOKKZH)) :=
  propLogicYFONIEFLNX4A _ _ _ factOMPW3ZSJ4LEZ fact2I7ZYRA7OBFC (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spA556OTJOKKZH)) (h2 := h2))
private theorem fact6WFWE7LXZTSM : ¬(DiscreteTopology (spA556OTJOKKZH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCNDY5FFJIAC5 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factYCTGCTPWJGNQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spA556OTJOKKZH)) :=
  propLogicLWJE4IVQAAPA _ _ _ factOMPW3ZSJ4LEZ fact6WFWE7LXZTSM (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spA556OTJOKKZH)) (h2 := h2))
private theorem factOYVZUZ4TSGAF : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spA556OTJOKKZH)) :=
  have _h536 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h537 : Nonempty (spRS5ZU6MYQDXV) := conditionSCHLCCGWEZ37
  propLogic2I2UEC7WLPYO _ _ _ _ Shared01.fact2THHJDDUCC6Q Shared01.factMTOKYK6RXLOZ Shared01.factDCKW7ERRPXLZ («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factLUFRT3Q3MN6D : ¬(TopologyByExample.OpenOrbitsSpace (spA556OTJOKKZH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTVSSW2OXBQ3Z («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factX22Q2PGRWT65 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spA556OTJOKKZH)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.fact5RLT5SHYEUUC factA74IMV6JJNRR («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factBOJZNDRGLX4D : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spA556OTJOKKZH)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRZW3WNP4MHD4 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factJJGSXJGVQZHR : ¬(TopologicalSpace.SeparableSpace (spA556OTJOKKZH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factEO7J7RCTBHAN : TopologyByExample.CountableDenseHomogeneousSpace (spA556OTJOKKZH) :=
  propLogicCMPIRBUYC3IY _ _ factJJGSXJGVQZHR (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spA556OTJOKKZH)) (h1 := h1))
private theorem factE5O2KRJC7TK7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spA556OTJOKKZH)) :=
  propLogicHSOW4744KAQM _ _ fact62HFQT2RQ5Z4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spA556OTJOKKZH)))
private theorem factRKMTA2QTA7OW : T1Space (spA556OTJOKKZH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVHQ3Z4DNMRF2 Shared01.factP56JYJ7SVDER («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factVXUXLYU56YM3 : T2Space (spA556OTJOKKZH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3RSABESDTSZO Shared01.factEEIFP45WU6IQ («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factOFNNKGO3YVSH : ¬(CompactSpace (spA556OTJOKKZH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem fact4AJ3WUHT7N7F : TopologicalSpace.MetrizableSpace (spA556OTJOKKZH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPGHOQJTX7H3C Shared01.factD6L7LYNACWEL («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factNPOFKLUBWL2A : ¬(Finite (spA556OTJOKKZH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factF7R3VDAWISQO («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factUG5IXGN7ZCO5 : T0Space (spA556OTJOKKZH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHG6SFC4PNP6K Shared01.factRLDFNOOPSIGS («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (spRS5ZU6MYQDXV)))
private theorem factQW3NCKXZNGLP : ¬(TopologyByExample.RigidSpace (spCRS5X4O5BQC7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6DDNEMHDGYZA («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact2B5VBV4SO3WX : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCRS5X4O5BQC7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact4OEOU4W4NZ2D («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factKC7HC7BRULLO : ¬(TopologyByExample.CountableHomeomorphismGroup (spCRS5X4O5BQC7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6LD455ZSZOVS («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factO4FZB7FV663T : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCRS5X4O5BQC7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factLHGBICYDPY3P («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factX4O2DIC7ZK5M : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCRS5X4O5BQC7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factMHN6LJAADC74 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVOUPCFAS55WX : Nontrivial (CofiniteTopology ℕ) := by
  have h575 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h575
  have h574 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h575
    exact (inferInstance))
  exact h574
private theorem factZMICHL2IVWZB : TopologyByExample.CompactOpenHomeoGroup (spCRS5X4O5BQC7) :=
  have _h576 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h577 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factLHVJKFA2SPL5 Shared01.factRVO4HR4FUZVT Shared01.fact4P7GVYFV67LX («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factEURE2GEF4UVO : ¬(TopologyByExample.HomogeneousSpace (spCRS5X4O5BQC7)) :=
  have _h580 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h581 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factLHVJKFA2SPL5 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factDZ7XUJ6EZXPR : ¬(TopologyByExample.BihomogeneousSpace (spCRS5X4O5BQC7)) :=
  propLogicHSOW4744KAQM _ _ factEURE2GEF4UVO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCRS5X4O5BQC7)))
private theorem factK4WSL6E6DTMI : ¬(T2Space (spCRS5X4O5BQC7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h590 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h590
  have h589 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h590
    exact (inferInstance))
  exact h589
private theorem factLEGPSPOHIOJN : ¬(PreirreducibleSpace (spCRS5X4O5BQC7)) :=
  have _h591 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h592 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact5ORPWF4755XD : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCRS5X4O5BQC7)) :=
  propLogicMOXRQAPASZVF _ _ _ factK4WSL6E6DTMI factLEGPSPOHIOJN (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spCRS5X4O5BQC7)) (h2 := h2))
private theorem factTDYK7H3QUBGN : ¬(PreconnectedSpace (spCRS5X4O5BQC7)) :=
  have _h597 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h598 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factQHQKMINB7AHW : ¬(DiscreteTopology (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4PF3LVBWGSR7 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact7RRXESEVIYXU : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCRS5X4O5BQC7)) :=
  propLogicLWJE4IVQAAPA _ _ _ factTDYK7H3QUBGN factQHQKMINB7AHW (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCRS5X4O5BQC7)) (h2 := h2))
private theorem fact4UX4PEOH7JDA : TopologyByExample.FinitelyManyOrbitsSpace (spCRS5X4O5BQC7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT Shared01.factNE5KQ7U6YY5E (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factSW36DLKVNACT : ¬(TopologyByExample.OpenOrbitsSpace (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGRELI2UT72IV («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factMDTODOEKAE66 : TopologyByExample.HomeomorphismFixedPointProperty (spCRS5X4O5BQC7) :=
  have _h608 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h609 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factLHVJKFA2SPL5 Shared01.factVEXXV2J75LLG («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact2M4XGRJ37M2O : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKGI2Y2U7SECL («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact6BUQ2ELCHCBI : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
private theorem factDYY42QFTQPN2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCRS5X4O5BQC7)) :=
  have _h615 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h616 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogic5J7ECALSKQ54 _ _ _ _ _ _ _ _ _ _ _ fact6BUQ2ELCHCBI Shared01.factC4IN6O5PSUGY Shared01.factX5L76W6PFZST Shared01.factLHVJKFA2SPL5 Shared01.factEJQDWYBDXODJ («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factXH5I2TBHXR6K : ¬(CompletelyRegularSpace (spCRS5X4O5BQC7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact4BHVUDXKIQKK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCRS5X4O5BQC7)) :=
  propLogicHSOW4744KAQM _ _ factXH5I2TBHXR6K (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spCRS5X4O5BQC7)))
private theorem factP4WC7ZUORWPE : T1Space (spCRS5X4O5BQC7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.fact3XCEXMARS2QN («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factA6P4NTD3AB22 : ¬(CompactSpace (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVQXT77SLGWHF («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factIG37WLPJSPSK : ¬(TopologicalSpace.MetrizableSpace (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCTDW5GPJAD3V («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factWXMO3AQ2MHHC : ¬(Finite (spCRS5X4O5BQC7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factX7BJWSTIBEYQ («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem factEBP3BP6N4P6B : T0Space (spCRS5X4O5BQC7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.factQ4JIYQXSO2LS («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact5AKACR37TH4C : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factY73BQNC3R56T Shared01.fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem factHTA63EI5BQQG : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ fact5AKACR37TH4C (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Appert)))
private theorem factCLLSVH2C42A7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factHTA63EI5BQQG (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.Appert)))
private theorem fact6VFXPS3BXCWR : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert) :=
  propLogicLWJE4IVQAAPA _ _ _ Shared01.factAFIY25CAOXW7 Shared01.fact4PF3LVBWGSR7 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact32Q2WEPZAESW : ¬(Subsingleton TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact4PF3LVBWGSR7 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem factBX4GWZZLXHZY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.factVEXXV2J75LLG fact32Q2WEPZAESW (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Appert)))
private theorem factKTF7LO5IC53H : ¬(TopologyByExample.RigidSpace (spPIDNBZBMC74W)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIIY66Z6C2KGK : ¬(TopologyByExample.FiniteHomeomorphismGroup (spPIDNBZBMC74W)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factB6PGF7FMQKB3 : ¬(TopologyByExample.CountableHomeomorphismGroup (spPIDNBZBMC74W)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3FBHGIXUAYUE : ¬(TopologyByExample.AbelianHomeomorphismGroup (spPIDNBZBMC74W)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2WOWJWKJCEZ7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spPIDNBZBMC74W)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2UFTK7Q7NOQH : TopologyByExample.CompactOpenHomeoGroup (spPIDNBZBMC74W) :=
  have _h655 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h656 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factFPHELOTEZLCO Shared01.factRVO4HR4FUZVT Shared01.factCF62K4ADZ5CI («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEDIR5DLQMHOA : ¬(TopologyByExample.HomogeneousSpace (spPIDNBZBMC74W)) :=
  have _h659 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h660 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factFPHELOTEZLCO («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact6BP5R2432E4G : ¬(TopologyByExample.BihomogeneousSpace (spPIDNBZBMC74W)) :=
  propLogicHSOW4744KAQM _ _ factEDIR5DLQMHOA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPIDNBZBMC74W)))
private theorem factOTEVHYIQVVF6 : ¬(T2Space (spPIDNBZBMC74W)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factT2GWRZXT5FRP : ¬(PreirreducibleSpace (spPIDNBZBMC74W)) :=
  have _h668 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h669 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7C67FFHGRKO4 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spPIDNBZBMC74W)) :=
  propLogicMOXRQAPASZVF _ _ _ factOTEVHYIQVVF6 factT2GWRZXT5FRP (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spPIDNBZBMC74W)) (h2 := h2))
private theorem fact7P7AZPLTT2ND : ¬(PreconnectedSpace (spPIDNBZBMC74W)) :=
  have _h674 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h675 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSABZEAOQJ4O5 : ¬(DiscreteTopology (spPIDNBZBMC74W)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUG2EBF66OJKQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spPIDNBZBMC74W)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7P7AZPLTT2ND factSABZEAOQJ4O5 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spPIDNBZBMC74W)) (h2 := h2))
private theorem factQWNDU3N6X6H4 : TopologyByExample.FinitelyManyOrbitsSpace (spPIDNBZBMC74W) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT Shared01.factSZH3P2X2HONA (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factV73OMKQKPE7S : ¬(TopologyByExample.OpenOrbitsSpace (spPIDNBZBMC74W)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUII2SGJ2ZBQP («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUJHXNGDBTU32 : TopologyByExample.HomeomorphismFixedPointProperty (spPIDNBZBMC74W) :=
  have _h685 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h686 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factFPHELOTEZLCO Shared01.factNLUTKD456HMZ («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSEFRTYQFWVL4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spPIDNBZBMC74W)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRN7RGYRBR2SH («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCGM5QVHWIU7J : ¬(TopologicalSpace.SeparableSpace (spPIDNBZBMC74W)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQCML3QDAPVBB : TopologyByExample.CountableDenseHomogeneousSpace (spPIDNBZBMC74W) :=
  propLogicCMPIRBUYC3IY _ _ factCGM5QVHWIU7J (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spPIDNBZBMC74W)) (h1 := h1))
private theorem factLETMBNJ4AGTN : ¬(CompletelyRegularSpace (spPIDNBZBMC74W)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQNOHARAAOLLV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPIDNBZBMC74W)) :=
  propLogicHSOW4744KAQM _ _ factLETMBNJ4AGTN (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spPIDNBZBMC74W)))
private theorem factKINTBTRVG36C : T1Space (spPIDNBZBMC74W) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factFQRKGSYNHZJO («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNNIWOWPXJKAU : CompactSpace (spPIDNBZBMC74W) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBONXKV6KFI6 Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNNPSA74VA23U : ¬(TopologicalSpace.MetrizableSpace (spPIDNBZBMC74W)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2FEM4RTJAIRP : ¬(Finite (spPIDNBZBMC74W)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQP2726VTHP6E : T0Space (spPIDNBZBMC74W) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.factTU6RBZIMIH3Y («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKDJEFCFQUPY6 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
private theorem factU4CC54EHK2IX : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factKDJEFCFQUPY6 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factBPCSRG4RPITQ : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factU4CC54EHK2IX (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factY7WCUYEJCZSN : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factKDJEFCFQUPY6 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factJOJVBIMOPFBM : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogic2ONNXVYZFURY _ _ factU4CC54EHK2IX (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem fact5X7RKDJDSHT6 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factKDJEFCFQUPY6 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factT6RP3OLP2I43 : T1Space TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
private theorem fact76C4MQ5V2SAF : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
private theorem factMBXIGFU4PN2G : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicILAKSUV5ZV37 _ _ _ factT6RP3OLP2I43 fact76C4MQ5V2SAF (fun _ _ ↦ «conditional_rule.t1-dispersion-implies-hfpp» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factAWK6J6XZ2D5Z : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RigidTree.DenseExtension)) := TopologyByExample.Spaces.RigidTree.DenseExtension.not_not_isMeagre_univ
private theorem factBEL2HAIKTLQ4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factAWK6J6XZ2D5Z (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factCGGYVTRGEW6R : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogic5KWLIOTEXS7A _ _ _ _ factY7WCUYEJCZSN factMBXIGFU4PN2G factBEL2HAIKTLQ4 (fun _ _ _ ↦ «conditional_rule.abelian-homeo-open-orbits-hfpp-implies-has-isolated-point» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factHO4QNRFAQBQJ : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factCGGYVTRGEW6R (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem fact35S3X5C2C7YV : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factHO4QNRFAQBQJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factY543BED5PPT6 : ¬(T2Space TopologyByExample.Spaces.RigidTree.DenseExtension) := TopologyByExample.Spaces.RigidTree.DenseExtension.not_t2Space
private theorem fact7FWYFN773XDS : ¬(∀ S : Set (Set TopologyByExample.Spaces.RigidTree.DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Spaces.RigidTree.DenseExtension.not_countableChainCondition
private theorem fact3KLQOSHDYMZE : ¬(PreirreducibleSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicBTI3WTX5LYSO _ _ fact7FWYFN773XDS (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factES6ZSEWR7XYM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicMOXRQAPASZVF _ _ _ factY543BED5PPT6 fact3KLQOSHDYMZE (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)) (h2 := h2))
private theorem factZ5Q3TQAEQXBR : ¬(LindelofSpace TopologyByExample.Spaces.RigidTree.DenseExtension) := TopologyByExample.Spaces.RigidTree.DenseExtension.not_lindelofSpace
private theorem factFSR7D5MXBVA7 : ¬(SecondCountableTopology TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicBTI3WTX5LYSO _ _ factZ5Q3TQAEQXBR (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factVRTTYBJF4J4T : ¬(Finite TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factFSR7D5MXBVA7 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factPWUARFAYI5MV : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMBXIGFU4PN2G factVRTTYBJF4J4T (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factUH4577MF26LR : ¬(Countable TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factZ5Q3TQAEQXBR (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factDQM3CZB5TTYY : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHXGCY2TARWSJ _ _ _ factBPCSRG4RPITQ factUH4577MF26LR (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem fact27P3GOQVIQQ5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicBTI3WTX5LYSO _ _ factCGGYVTRGEW6R (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factA2Y7CKBMZWSE : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicBTI3WTX5LYSO _ _ fact7FWYFN773XDS (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem fact3OXPVJJ5NKD2 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicCMPIRBUYC3IY _ _ factA2Y7CKBMZWSE (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)) (h1 := h1))
private theorem factHD2TBQSJBQBQ : T0Space TopologyByExample.Spaces.RigidTree.DenseExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factT6RP3OLP2I43 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factZHMQL6G2R3QC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicNXLAYIACK4BU _ _ _ factHD2TBQSJBQBQ factY543BED5PPT6 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factBGIJKHKSJZUE : ¬(ParacompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension) := TopologyByExample.Spaces.RigidTree.DenseExtension.not_paracompactSpace
private theorem fact5PD3JQ6VYBSX : ¬(CompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factBGIJKHKSJZUE (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem factE5DZXD4WQDMD : PreconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension := inferInstance
private theorem factIU46MLUAHHOJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factY543BED5PPT6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
private theorem fact5DCRXG3UAB5N : ¬(DiscreteTopology TopologyByExample.Spaces.RigidTree.DenseExtension) :=
  propLogicHSOW4744KAQM _ _ factIU46MLUAHHOJ (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.Spaces.RigidTree.DenseExtension)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared01.factATWLAYESSI2X, Shared01.factJ7WMMMIXKBTX, Shared01.factAXCXCPEBVPCI, Shared01.factWNBW3A5WVTE6, Shared01.factCMVWD6EIVUY3, fact2CAKJZJF7T47, factW7YH2WZ4QIHJ, fact2W7GEV4TXFLB, factSGXB5GEVEH2S, factE6SFFCYHVNBW, Shared01.factJDRQVFQPJMC4, factBUDEDFFGJ2YX, factPRMXLJPRFKTB, factPZLLY4S3GYA4, factZOWNJIZNXCIA, factZQP3QOZDY2IH, Shared01.factPXTVBANMYLSS, Shared01.factVART6QC2PPLR, Shared01.factUDBW52A4RULK, Shared01.fact3L6H6WHKYNVI, Shared01.fact4GINKCS6A5VH, factSWEKIUFRWEIB, Shared01.factZVOFDFZEMOSB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared01.factATWLAYESSI2X) (dec_false Shared01.factJ7WMMMIXKBTX) (dec_false Shared01.factAXCXCPEBVPCI) (dec_false Shared01.factWNBW3A5WVTE6) (dec_false Shared01.factCMVWD6EIVUY3) (dec_true fact2CAKJZJF7T47) (dec_false factW7YH2WZ4QIHJ) (dec_false fact2W7GEV4TXFLB) (dec_false factSGXB5GEVEH2S) (dec_false factE6SFFCYHVNBW) (dec_true Shared01.factJDRQVFQPJMC4) (dec_false factBUDEDFFGJ2YX) (dec_true factPRMXLJPRFKTB) (dec_false factPZLLY4S3GYA4) (dec_false factZOWNJIZNXCIA) (dec_false factZQP3QOZDY2IH) (dec_true Shared01.factPXTVBANMYLSS) (dec_true Shared01.factVART6QC2PPLR) (dec_false Shared01.factUDBW52A4RULK) (dec_true Shared01.fact3L6H6WHKYNVI) (dec_true Shared01.fact4GINKCS6A5VH) (dec_false factSWEKIUFRWEIB) (dec_false Shared01.factZVOFDFZEMOSB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared01.factTZ7O3MZFXZ4G, realises14⟩
-- 01101100000000001100100: three-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨Shared01.factXMI3YSOQXRUE, Shared01.factQGQNNO6HWIOY, Shared01.factBNGXWQ3LWKLC, Shared01.factNKNKZXEBNDPL, Shared01.factZSUHCUGHHOXJ, Shared01.factMN55CKCDYSKJ, factCGF7BAGXVLHA, factBVXRRCZXS73U, factHRCB6UBJPR7Y, factCFHZLJ5QD7W6, Shared01.factDCKW7ERRPXLZ, Shared01.factTVSSW2OXBQ3Z, factA74IMV6JJNRR, Shared01.factRZW3WNP4MHD4, Shared01.factYLN5XRACHJLC, fact5WO2Q5AWDKVX, Shared01.factP56JYJ7SVDER, Shared01.factEEIFP45WU6IQ, Shared01.fact47AJEK7Q6DQ2, factAFQEMLM4CH46, Shared01.factD6L7LYNACWEL, Shared01.factCNDY5FFJIAC5, Shared01.factE3G6L5VJYG5K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  Core.mk_realises 1245238 (dec_false Shared01.factXMI3YSOQXRUE) (dec_true Shared01.factQGQNNO6HWIOY) (dec_true Shared01.factBNGXWQ3LWKLC) (dec_false Shared01.factNKNKZXEBNDPL) (dec_true Shared01.factZSUHCUGHHOXJ) (dec_true Shared01.factMN55CKCDYSKJ) (dec_false factCGF7BAGXVLHA) (dec_false factBVXRRCZXS73U) (dec_false factHRCB6UBJPR7Y) (dec_false factCFHZLJ5QD7W6) (dec_false Shared01.factDCKW7ERRPXLZ) (dec_false Shared01.factTVSSW2OXBQ3Z) (dec_false factA74IMV6JJNRR) (dec_false Shared01.factRZW3WNP4MHD4) (dec_false Shared01.factYLN5XRACHJLC) (dec_false fact5WO2Q5AWDKVX) (dec_true Shared01.factP56JYJ7SVDER) (dec_true Shared01.factEEIFP45WU6IQ) (dec_false Shared01.fact47AJEK7Q6DQ2) (dec_false factAFQEMLM4CH46) (dec_true Shared01.factD6L7LYNACWEL) (dec_false Shared01.factCNDY5FFJIAC5) (dec_false Shared01.factE3G6L5VJYG5K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245238 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, Shared01.factRLDFNOOPSIGS, realises33⟩
-- 01101100000010000001000: closed-extension(three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨factTNWVGQF7D4JL, factI6YIWHHCSB7F, factXQVHFO4XUCPI, fact5ZRO3X5GFNWU, factMKBXG4MKDYRO, fact6WP4EMXLBDEU, factQRQ3XK32BGYC, factEK44TQXONJO6, fact4TQAHJNXNE6Y, factI3DVT5O3VACQ, fact3XQDCNZLVNSP, factMM4SVB6O3C43, factMJY2GFELKCIS, factZWVBVIGLSSXT, factH6RXGNNVBU3W, factDVLD7IQ6SWJC, fact2R47ARGGOCC2, factJAIJFRTV3KM6, factOYYWME2OSQCA, factZF5FLXTJGZVM, factI5RJWRBEBAAB, factTQWNR6TECQ4V, factRUJ6F7QZIRX4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (528438 : Nat).testBit i.val) :=
  Core.mk_realises 528438 (dec_false factTNWVGQF7D4JL) (dec_true factI6YIWHHCSB7F) (dec_true factXQVHFO4XUCPI) (dec_false fact5ZRO3X5GFNWU) (dec_true factMKBXG4MKDYRO) (dec_true fact6WP4EMXLBDEU) (dec_false factQRQ3XK32BGYC) (dec_false factEK44TQXONJO6) (dec_false fact4TQAHJNXNE6Y) (dec_false factI3DVT5O3VACQ) (dec_false fact3XQDCNZLVNSP) (dec_false factMM4SVB6O3C43) (dec_true factMJY2GFELKCIS) (dec_false factZWVBVIGLSSXT) (dec_false factH6RXGNNVBU3W) (dec_false factDVLD7IQ6SWJC) (dec_false fact2R47ARGGOCC2) (dec_false factJAIJFRTV3KM6) (dec_false factOYYWME2OSQCA) (dec_true factZF5FLXTJGZVM) (dec_false factI5RJWRBEBAAB) (dec_false factTQWNR6TECQ4V) (dec_false factRUJ6F7QZIRX4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528438 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, factHAXU6FM3LF7Q, realises35⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨factB57HOVINYIEO, factZU7WIPLS4G2S, factM7CMSEECE7E5, factPK7RQCCJAFIQ, factFROG25VMUTNP, factGPCJQD7BK4XP, factFTHBFUOWRCFN, factMFDYU3LJ6NMJ, factMFTU36S6WN2F, factAU3UBKDCBL2K, factYRHNHVCF7MG5, factCCGBX7GPPMYA, factKVUHZAK5S3WU, factJ34XNDEZTDYO, factMMEJ2YRXGLOV, factJ2GOAVAFZBGV, factX65BABHNUSAI, factZCJ2R66BAZKU, factEALFXD5NEGMN, factZB3CNZBP7A7U, factLYHO6WW66X5W, factGCM5ISQDUGI5, factCGUAQASW7VPA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false factB57HOVINYIEO) (dec_false factZU7WIPLS4G2S) (dec_false factM7CMSEECE7E5) (dec_false factPK7RQCCJAFIQ) (dec_false factFROG25VMUTNP) (dec_false factGPCJQD7BK4XP) (dec_false factFTHBFUOWRCFN) (dec_false factMFDYU3LJ6NMJ) (dec_false factMFTU36S6WN2F) (dec_false factAU3UBKDCBL2K) (dec_true factYRHNHVCF7MG5) (dec_false factCCGBX7GPPMYA) (dec_false factKVUHZAK5S3WU) (dec_false factJ34XNDEZTDYO) (dec_false factMMEJ2YRXGLOV) (dec_false factJ2GOAVAFZBGV) (dec_true factX65BABHNUSAI) (dec_true factZCJ2R66BAZKU) (dec_false factEALFXD5NEGMN) (dec_false factZB3CNZBP7A7U) (dec_true factLYHO6WW66X5W) (dec_false factGCM5ISQDUGI5) (dec_false factCGUAQASW7VPA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, factWFS7G4UZ5YMI, realises58⟩
-- 00111111011100001011000: incidence-boolean
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) := ⟨factJU23IZ3A4ZDI, factJIBTA3Y6Z22W, factH6UQOROPTFQJ, factGWN5MG7UZHEI, factQ6VUAPSQM5AZ, factSIATPBE4VEHH, fact3RPUQTJPHT7R, factMWVR5ON7VTPP, factJ6L6F4A335Q3, factAKPBQFKOEFZP, factX43A2JXG7OQK, fact5ZT5TGIFHRLT, fact2SBGY5JQ6PXT, factLKOX46GHI6PV, factRCEHH6GIKHHU, factTLJOTITDONAM, factHESD7DUBQHRT, fact3GVOYA6OXYM3, factDZ6AJDJ4RVIA, factFRW5SSO6TDYJ, factNEPFJUT7QTQL, factYG3XKTOHPYY2, factPDTJWXUOQKB3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean) = (fun i ↦ (855804 : Nat).testBit i.val) :=
  Core.mk_realises 855804 (dec_false factJU23IZ3A4ZDI) (dec_false factJIBTA3Y6Z22W) (dec_true factH6UQOROPTFQJ) (dec_true factGWN5MG7UZHEI) (dec_true factQ6VUAPSQM5AZ) (dec_true factSIATPBE4VEHH) (dec_true fact3RPUQTJPHT7R) (dec_true factMWVR5ON7VTPP) (dec_false factJ6L6F4A335Q3) (dec_true factAKPBQFKOEFZP) (dec_true factX43A2JXG7OQK) (dec_true fact5ZT5TGIFHRLT) (dec_false fact2SBGY5JQ6PXT) (dec_false factLKOX46GHI6PV) (dec_false factRCEHH6GIKHHU) (dec_false factTLJOTITDONAM) (dec_true factHESD7DUBQHRT) (dec_false fact3GVOYA6OXYM3) (dec_true factDZ6AJDJ4RVIA) (dec_true factFRW5SSO6TDYJ) (dec_false factNEPFJUT7QTQL) (dec_false factYG3XKTOHPYY2) (dec_false factPDTJWXUOQKB3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean), inferInstance, factUKNPFGUVD57A, realises81⟩
-- 00000000000000101100000: product(closed-ordinal-c-plus, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) := ⟨factIFLMRLRE6JQD, factUDXXUXJXTBUA, fact5GY6FCRLHETE, factGL5PVJ3TLJS2, factQWACJMJRJNJI, factXKSAJ2YNFTG4, factJV4XYWRTMIMS, factFEEOVID6H7CX, factYZP6UIT72Y22, fact2SXHALDZLPO3, factO77O3OAC7FKU, factXO7KACQ6F4RQ, factXES3GBIKPBXC, factV7SUX4KN3OFS, factGWAMLHAUWVC4, fact7OALMJFHZYEX, factCZYMEMCPREXQ, fact3G2WF27VIMWY, fact3IJ3UCBDIOQA, fact7E5ML7GD3IZM, fact4HATKB56LDIQ, factWPAMLHK35OR3, factVK7WA4YWCGVN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (212992 : Nat).testBit i.val) :=
  Core.mk_realises 212992 (dec_false factIFLMRLRE6JQD) (dec_false factUDXXUXJXTBUA) (dec_false fact5GY6FCRLHETE) (dec_false factGL5PVJ3TLJS2) (dec_false factQWACJMJRJNJI) (dec_false factXKSAJ2YNFTG4) (dec_false factJV4XYWRTMIMS) (dec_false factFEEOVID6H7CX) (dec_false factYZP6UIT72Y22) (dec_false fact2SXHALDZLPO3) (dec_false factO77O3OAC7FKU) (dec_false factXO7KACQ6F4RQ) (dec_false factXES3GBIKPBXC) (dec_false factV7SUX4KN3OFS) (dec_true factGWAMLHAUWVC4) (dec_false fact7OALMJFHZYEX) (dec_true factCZYMEMCPREXQ) (dec_true fact3G2WF27VIMWY) (dec_false fact3IJ3UCBDIOQA) (dec_false fact7E5ML7GD3IZM) (dec_false fact4HATKB56LDIQ) (dec_false factWPAMLHK35OR3) (dec_false factVK7WA4YWCGVN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)), inferInstance, factBL6PAG5WCTWN, realises85⟩
-- 00000000001000001100000: product(appert-space, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) := ⟨factK2SP6RGHMIJC, factZ7IWHFFXX5OM, fact52JOFXTXSXLN, fact5QNVP4NK767F, fact3USHILSALJQM, factTWNW7DHVN6LQ, factS6KY27T4U5S7, factYB6IHAHZBNXE, fact3IUDGEJKIJGQ, factF6OVRHQMHYUH, factS6KOSIDKR4CQ, factABJVHSVSJRSV, factS7V262A3HADZ, factVUJO42AO5PRD, factVU4AXWTZHATV, fact52C3HNN3DUAF, factLK7JC3YSCKN5, factK74V7FYEK3ZR, factVAIIPHZIE7MN, fact3WMO4F5UMAUU, fact22M5FNB7Y42J, factGVCMRNMLOC47, fact2ZLD6VWITXOY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)) = (fun i ↦ (197632 : Nat).testBit i.val) :=
  Core.mk_realises 197632 (dec_false factK2SP6RGHMIJC) (dec_false factZ7IWHFFXX5OM) (dec_false fact52JOFXTXSXLN) (dec_false fact5QNVP4NK767F) (dec_false fact3USHILSALJQM) (dec_false factTWNW7DHVN6LQ) (dec_false factS6KY27T4U5S7) (dec_false factYB6IHAHZBNXE) (dec_false fact3IUDGEJKIJGQ) (dec_false factF6OVRHQMHYUH) (dec_true factS6KOSIDKR4CQ) (dec_false factABJVHSVSJRSV) (dec_false factS7V262A3HADZ) (dec_false factVUJO42AO5PRD) (dec_false factVU4AXWTZHATV) (dec_false fact52C3HNN3DUAF) (dec_true factLK7JC3YSCKN5) (dec_true factK74V7FYEK3ZR) (dec_false factVAIIPHZIE7MN) (dec_false fact3WMO4F5UMAUU) (dec_false fact22M5FNB7Y42J) (dec_false factGVCMRNMLOC47) (dec_false fact2ZLD6VWITXOY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)), inferInstance, factN5AF75QQZ6GD, realises94⟩
-- 00000000001000101100000: product(discrete-naturals-times-opc-discrete-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) := ⟨factGUCZTY2N3QZR, factT4SU44D7XCYE, factMEJUW77RK7KF, factL3QZEABOHJHG, factZESXIDB7MQYC, fact6N6HJAQRL6GM, fact5HKEATVEG4IR, factVNKFCGRLJWRA, factMXX53MIFASQQ, factHHODXJYTQKP7, factVCI7PU6R3RJK, fact6X434K5MIUT3, factXC4QUINQQVG3, factBAECIYFVBLO2, factN5KSEVUJ2BYI, factFNNI5Y5H4FWQ, factB2NSJH75WUSM, factIPV36AX4UWUP, fact2VZRMNZPLQS2, fact25OT3C5C4DNC, factLD7ZU3IYZQQZ, factBETCQJEYVKSQ, fact7FS6QTHPHNLK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (214016 : Nat).testBit i.val) :=
  Core.mk_realises 214016 (dec_false factGUCZTY2N3QZR) (dec_false factT4SU44D7XCYE) (dec_false factMEJUW77RK7KF) (dec_false factL3QZEABOHJHG) (dec_false factZESXIDB7MQYC) (dec_false fact6N6HJAQRL6GM) (dec_false fact5HKEATVEG4IR) (dec_false factVNKFCGRLJWRA) (dec_false factMXX53MIFASQQ) (dec_false factHHODXJYTQKP7) (dec_true factVCI7PU6R3RJK) (dec_false fact6X434K5MIUT3) (dec_false factXC4QUINQQVG3) (dec_false factBAECIYFVBLO2) (dec_true factN5KSEVUJ2BYI) (dec_false factFNNI5Y5H4FWQ) (dec_true factB2NSJH75WUSM) (dec_true factIPV36AX4UWUP) (dec_false fact2VZRMNZPLQS2) (dec_false fact25OT3C5C4DNC) (dec_false factLD7ZU3IYZQQZ) (dec_false factBETCQJEYVKSQ) (dec_false fact7FS6QTHPHNLK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214016 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)), inferInstance, fact75YP56VXPLL6, realises97⟩
-- 00000100000000101100100: sum(discrete-ordinal-limit-successors, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨factLXWMGJCQNL7G, factYAT3UN6TIIRX, fact5BEKPUSYUJWZ, factF2KYTFRIUYRD, factY3RRYHS5JPQC, fact3W47ZGTCEXF6, factLI67UUXLWA7Y, fact62HFQT2RQ5Z4, factHQ2OTVXO36HV, factYCTGCTPWJGNQ, factOYVZUZ4TSGAF, factLUFRT3Q3MN6D, factX22Q2PGRWT65, factBOJZNDRGLX4D, factEO7J7RCTBHAN, factE5O2KRJC7TK7, factRKMTA2QTA7OW, factVXUXLYU56YM3, factOFNNKGO3YVSH, factOMPW3ZSJ4LEZ, fact4AJ3WUHT7N7F, fact6WFWE7LXZTSM, factNPOFKLUBWL2A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  Core.mk_realises 1261600 (dec_false factLXWMGJCQNL7G) (dec_false factYAT3UN6TIIRX) (dec_false fact5BEKPUSYUJWZ) (dec_false factF2KYTFRIUYRD) (dec_false factY3RRYHS5JPQC) (dec_true fact3W47ZGTCEXF6) (dec_false factLI67UUXLWA7Y) (dec_false fact62HFQT2RQ5Z4) (dec_false factHQ2OTVXO36HV) (dec_false factYCTGCTPWJGNQ) (dec_false factOYVZUZ4TSGAF) (dec_false factLUFRT3Q3MN6D) (dec_false factX22Q2PGRWT65) (dec_false factBOJZNDRGLX4D) (dec_true factEO7J7RCTBHAN) (dec_false factE5O2KRJC7TK7) (dec_true factRKMTA2QTA7OW) (dec_true factVXUXLYU56YM3) (dec_false factOFNNKGO3YVSH) (dec_false factOMPW3ZSJ4LEZ) (dec_true fact4AJ3WUHT7N7F) (dec_false fact6WFWE7LXZTSM) (dec_false factNPOFKLUBWL2A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, factUG5IXGN7ZCO5, realises124⟩
-- 00000100001010001000000: sum(cofinite-naturals, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) := ⟨factQW3NCKXZNGLP, fact2B5VBV4SO3WX, factKC7HC7BRULLO, factO4FZB7FV663T, factX4O2DIC7ZK5M, factZMICHL2IVWZB, factEURE2GEF4UVO, factDZ7XUJ6EZXPR, fact5ORPWF4755XD, fact7RRXESEVIYXU, fact4UX4PEOH7JDA, factSW36DLKVNACT, factMDTODOEKAE66, fact2M4XGRJ37M2O, factDYY42QFTQPN2, fact4BHVUDXKIQKK, factP4WC7ZUORWPE, factK4WSL6E6DTMI, factA6P4NTD3AB22, factTDYK7H3QUBGN, factIG37WLPJSPSK, factQHQKMINB7AHW, factWXMO3AQ2MHHC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (70688 : Nat).testBit i.val) :=
  Core.mk_realises 70688 (dec_false factQW3NCKXZNGLP) (dec_false fact2B5VBV4SO3WX) (dec_false factKC7HC7BRULLO) (dec_false factO4FZB7FV663T) (dec_false factX4O2DIC7ZK5M) (dec_true factZMICHL2IVWZB) (dec_false factEURE2GEF4UVO) (dec_false factDZ7XUJ6EZXPR) (dec_false fact5ORPWF4755XD) (dec_false fact7RRXESEVIYXU) (dec_true fact4UX4PEOH7JDA) (dec_false factSW36DLKVNACT) (dec_true factMDTODOEKAE66) (dec_false fact2M4XGRJ37M2O) (dec_false factDYY42QFTQPN2) (dec_false fact4BHVUDXKIQKK) (dec_true factP4WC7ZUORWPE) (dec_false factK4WSL6E6DTMI) (dec_false factA6P4NTD3AB22) (dec_false factTDYK7H3QUBGN) (dec_false factIG37WLPJSPSK) (dec_false factQHQKMINB7AHW) (dec_false factWXMO3AQ2MHHC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70688 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)), inferInstance, factEBP3BP6N4P6B, realises145⟩
-- 00000100001010001100000: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(TopologyByExample.RigidSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert)) ∧ (T1Space TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(PreconnectedSpace TopologyByExample.Appert)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert)) ∧ (¬(DiscreteTopology TopologyByExample.Appert)) ∧ (¬(Finite TopologyByExample.Appert)) := ⟨Shared01.fact6DDNEMHDGYZA, Shared01.fact4OEOU4W4NZ2D, Shared01.fact6LD455ZSZOVS, Shared01.factLHGBICYDPY3P, Shared01.factMHN6LJAADC74, Shared01.fact4P7GVYFV67LX, fact5AKACR37TH4C, factHTA63EI5BQQG, factCLLSVH2C42A7, fact6VFXPS3BXCWR, Shared01.factNE5KQ7U6YY5E, Shared01.factGRELI2UT72IV, Shared01.factVEXXV2J75LLG, Shared01.factKGI2Y2U7SECL, Shared01.factEJQDWYBDXODJ, factBX4GWZZLXHZY, Shared01.fact3XCEXMARS2QN, Shared01.factG2RMWR4NNPVS, Shared01.factVQXT77SLGWHF, Shared01.factAFIY25CAOXW7, Shared01.factCTDW5GPJAD3V, Shared01.fact4PF3LVBWGSR7, Shared01.factX7BJWSTIBEYQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (201760 : Nat).testBit i.val) :=
  Core.mk_realises 201760 (dec_false Shared01.fact6DDNEMHDGYZA) (dec_false Shared01.fact4OEOU4W4NZ2D) (dec_false Shared01.fact6LD455ZSZOVS) (dec_false Shared01.factLHGBICYDPY3P) (dec_false Shared01.factMHN6LJAADC74) (dec_true Shared01.fact4P7GVYFV67LX) (dec_false fact5AKACR37TH4C) (dec_false factHTA63EI5BQQG) (dec_false factCLLSVH2C42A7) (dec_false fact6VFXPS3BXCWR) (dec_true Shared01.factNE5KQ7U6YY5E) (dec_false Shared01.factGRELI2UT72IV) (dec_true Shared01.factVEXXV2J75LLG) (dec_false Shared01.factKGI2Y2U7SECL) (dec_false Shared01.factEJQDWYBDXODJ) (dec_false factBX4GWZZLXHZY) (dec_true Shared01.fact3XCEXMARS2QN) (dec_true Shared01.factG2RMWR4NNPVS) (dec_false Shared01.factVQXT77SLGWHF) (dec_false Shared01.factAFIY25CAOXW7) (dec_false Shared01.factCTDW5GPJAD3V) (dec_false Shared01.fact4PF3LVBWGSR7) (dec_false Shared01.factX7BJWSTIBEYQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Appert), inferInstance, Shared01.factQ4JIYQXSO2LS, realises147⟩
-- 00000100001010101010000: sum(cofinite-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factKTF7LO5IC53H, factIIY66Z6C2KGK, factB6PGF7FMQKB3, fact3FBHGIXUAYUE, fact2WOWJWKJCEZ7, fact2UFTK7Q7NOQH, factEDIR5DLQMHOA, fact6BP5R2432E4G, fact7C67FFHGRKO4, factUG2EBF66OJKQ, factQWNDU3N6X6H4, factV73OMKQKPE7S, factUJHXNGDBTU32, factSEFRTYQFWVL4, factQCML3QDAPVBB, factQNOHARAAOLLV, factKINTBTRVG36C, factOTEVHYIQVVF6, factNNIWOWPXJKAU, fact7P7AZPLTT2ND, factNNPSA74VA23U, factSABZEAOQJ4O5, fact2FEM4RTJAIRP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (349216 : Nat).testBit i.val) :=
  Core.mk_realises 349216 (dec_false factKTF7LO5IC53H) (dec_false factIIY66Z6C2KGK) (dec_false factB6PGF7FMQKB3) (dec_false fact3FBHGIXUAYUE) (dec_false fact2WOWJWKJCEZ7) (dec_true fact2UFTK7Q7NOQH) (dec_false factEDIR5DLQMHOA) (dec_false fact6BP5R2432E4G) (dec_false fact7C67FFHGRKO4) (dec_false factUG2EBF66OJKQ) (dec_true factQWNDU3N6X6H4) (dec_false factV73OMKQKPE7S) (dec_true factUJHXNGDBTU32) (dec_false factSEFRTYQFWVL4) (dec_true factQCML3QDAPVBB) (dec_false factQNOHARAAOLLV) (dec_true factKINTBTRVG36C) (dec_false factOTEVHYIQVVF6) (dec_true factNNIWOWPXJKAU) (dec_false fact7P7AZPLTT2ND) (dec_false factNNPSA74VA23U) (dec_false factSABZEAOQJ4O5) (dec_false fact2FEM4RTJAIRP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (349216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, factQP2726VTHP6E, realises151⟩
-- 11111100000010101001000: rigid-cardinal-tree-dense-point-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness207 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (T1Space TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (¬(T2Space TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RigidTree.DenseExtension) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RigidTree.DenseExtension)) ∧ (¬(Finite TopologyByExample.Spaces.RigidTree.DenseExtension)) := ⟨factKDJEFCFQUPY6, factU4CC54EHK2IX, factBPCSRG4RPITQ, factY7WCUYEJCZSN, factJOJVBIMOPFBM, fact5X7RKDJDSHT6, factHO4QNRFAQBQJ, fact35S3X5C2C7YV, factES6ZSEWR7XYM, factPWUARFAYI5MV, factDQM3CZB5TTYY, factCGGYVTRGEW6R, factMBXIGFU4PN2G, fact27P3GOQVIQQ5, fact3OXPVJJ5NKD2, factZHMQL6G2R3QC, factT6RP3OLP2I43, factY543BED5PPT6, fact5PD3JQ6VYBSX, factE5DZXD4WQDMD, factIU46MLUAHHOJ, fact5DCRXG3UAB5N, factVRTTYBJF4J4T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises207 : Core.studyRow (TopologyByExample.Spaces.RigidTree.DenseExtension) = (fun i ↦ (610367 : Nat).testBit i.val) :=
  Core.mk_realises 610367 (dec_true factKDJEFCFQUPY6) (dec_true factU4CC54EHK2IX) (dec_true factBPCSRG4RPITQ) (dec_true factY7WCUYEJCZSN) (dec_true factJOJVBIMOPFBM) (dec_true fact5X7RKDJDSHT6) (dec_false factHO4QNRFAQBQJ) (dec_false fact35S3X5C2C7YV) (dec_false factES6ZSEWR7XYM) (dec_false factPWUARFAYI5MV) (dec_false factDQM3CZB5TTYY) (dec_false factCGGYVTRGEW6R) (dec_true factMBXIGFU4PN2G) (dec_false fact27P3GOQVIQQ5) (dec_true fact3OXPVJJ5NKD2) (dec_false factZHMQL6G2R3QC) (dec_true factT6RP3OLP2I43) (dec_false factY543BED5PPT6) (dec_false fact5PD3JQ6VYBSX) (dec_true factE5DZXD4WQDMD) (dec_false factIU46MLUAHHOJ) (dec_false fact5DCRXG3UAB5N) (dec_false factVRTTYBJF4J4T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow207 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (610367 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RigidTree.DenseExtension), inferInstance, factHD2TBQSJBQBQ, realises207⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
