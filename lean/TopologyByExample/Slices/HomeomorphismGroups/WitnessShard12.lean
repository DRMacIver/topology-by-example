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
public import TopologyByExample.Operators.CofiniteRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RefinementOrder
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SharpLayeredSpace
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
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
import TopologyByExample.Theorems.MediumCluster7MainClosures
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev spUN3QGJ3OFDTP := ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)
private noncomputable abbrev sp3BRNQK3H7JZV := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spMT3STRRSAZ5V := (Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev spKAE4D7RBERHD := (Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev spRO6KBJ5QRIB4 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
private noncomputable abbrev spKU5ASACE4XX6 := TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)
private noncomputable abbrev spJ5UJHEKMPDJN := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private noncomputable abbrev spJAFFWQPV66ZP := (TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)
private noncomputable abbrev spHB6JXYE6YZFZ := (Bool) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp3UKNA3SSGAEY := (Unit) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev spCFVRFCRZ6NFU := TopologyByExample.OpenExtension (ℝ)
private theorem factEPFONRIG252U : ¬(TopologyByExample.RigidSpace (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact35ERTFUR3A7U («conditional_rule.open-extension-rigid» (X := (ℝ)))
private theorem factQBG6DKM5Q4C5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDFQWE6BEEUNS («conditional_rule.open-extension-finite-homeo» (X := (ℝ)))
private theorem factAZTFLOTDWZL5 : ¬(TopologyByExample.CountableHomeomorphismGroup (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNBOD5V3M76RA («conditional_rule.open-extension-countable-homeo» (X := (ℝ)))
private theorem factDUFKIFH7EYMG : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factJ2ITZT25VVIK («conditional_rule.open-extension-abelian-homeo» (X := (ℝ)))
private theorem fact4D2ERDX35HUA : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factQWG33HFA5PGD («conditional_rule.open-extension-torsion-homeo» (X := (ℝ)))
private theorem factY5EARUQDQPKW : TopologyByExample.CompactOpenHomeoGroup (spCFVRFCRZ6NFU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factGRM6OWOKXTJR («conditional_rule.open-extension-compact-open-homeo-group» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h14 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h14
private theorem factLZ5NNPH3EAR7 : ¬(TopologyByExample.HomogeneousSpace (spCFVRFCRZ6NFU)) :=
  have _h15 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem factBBKABESZOMOO : T0Space (spCFVRFCRZ6NFU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factN6XS3NTYFNIT («conditional_rule.open-extension-t0» (X := (ℝ)))
private theorem factHW3P623445ZQ : ¬(T1Space (spCFVRFCRZ6NFU)) :=
  have _h21 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℝ)))
private theorem factNSTJJEX76MSA : ¬(TopologyByExample.BihomogeneousSpace (spCFVRFCRZ6NFU)) :=
  propLogicNXLAYIACK4BU _ _ _ factBBKABESZOMOO factHW3P623445ZQ (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spCFVRFCRZ6NFU)))
private theorem factHZQIJHDFUUOA : ¬(T2Space (spCFVRFCRZ6NFU)) :=
  have _h26 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℝ)))
private theorem factUDQTJVNBJUL3 : ParacompactSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (ℝ)))
private theorem factB53ZLEV7AX6S : ¬(PreirreducibleSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factUDQTJVNBJUL3 Shared01.factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (ℝ)))
private theorem factAGUZNKUEVLRL : ¬(PreirreducibleSpace (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ factB53ZLEV7AX6S («conditional_rule.open-extension-hyperconnected» (X := (ℝ)))
private theorem factFAY7Y4TR2Y3M : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCFVRFCRZ6NFU)) :=
  propLogicMOXRQAPASZVF _ _ _ factHZQIJHDFUUOA factAGUZNKUEVLRL (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spCFVRFCRZ6NFU)) (h2 := h2))
private theorem factQWN26ZUO3CV6 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCFVRFCRZ6NFU)) :=
  propLogicBTI3WTX5LYSO _ _ factLZ5NNPH3EAR7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spCFVRFCRZ6NFU)))
private theorem fact4MSJXUQB6REJ : TopologyByExample.FinitelyManyOrbitsSpace (spCFVRFCRZ6NFU) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYLQKHMK7F6J3 («conditional_rule.open-extension-finitely-many-orbits» (X := (ℝ)))
private theorem factA7UZRBDOS76C : ¬(TopologyByExample.OpenOrbitsSpace (spCFVRFCRZ6NFU)) :=
  have _h40 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (ℝ)))
private theorem factZRM73JGRNHBH : TopologyByExample.HomeomorphismFixedPointProperty (spCFVRFCRZ6NFU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (ℝ)))
private theorem factZFQUDKL6SIVS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spCFVRFCRZ6NFU)) :=
  propLogicBTI3WTX5LYSO _ _ factA7UZRBDOS76C (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spCFVRFCRZ6NFU)))
private theorem factYCIQSXHZHR55 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
private theorem factFRVLOAREIDGF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCFVRFCRZ6NFU)) :=
  have _h49 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicQA3ETDHLA3MO _ _ factYCIQSXHZHR55 («conditional_rule.open-extension-not-cdh» (X := (ℝ)))
private theorem factYQVL4MEO7RM5 : ¬(CompletelyRegularSpace (spCFVRFCRZ6NFU)) :=
  have _h53 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ)))
private theorem factNC3FWAIBFYZI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCFVRFCRZ6NFU)) :=
  propLogicHSOW4744KAQM _ _ factYQVL4MEO7RM5 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spCFVRFCRZ6NFU)))
private theorem factYPHYRD4F6QJT : CompactSpace (spCFVRFCRZ6NFU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (ℝ)))
private theorem factYFAVXPOYSDBT : PreconnectedSpace (spCFVRFCRZ6NFU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℝ)))
private theorem fact5Q637KEWZGGF : ¬(TopologicalSpace.MetrizableSpace (spCFVRFCRZ6NFU)) :=
  have _h61 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ)))
private theorem factS4B2XQKMYOVP : ¬(DiscreteTopology (spCFVRFCRZ6NFU)) :=
  have _h64 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (ℝ)))
private theorem factIGTJJU6ARHFE : ¬(Finite (spCFVRFCRZ6NFU)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factEHXG6KG7HX76 («conditional_rule.open-extension-finite» (X := (ℝ)))
private theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
private theorem factO372ZJQTQIPX : TopologyByExample.StronglyTwoHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
private theorem factLGWH33OBUU33 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℝ) :=
  propLogicHXGCY2TARWSJ _ _ _ factO372ZJQTQIPX Shared01.factEHXG6KG7HX76 (fun _ _ ↦ «conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := (ℝ)))
private theorem factA52MWCRK26XW : ¬(TopologyByExample.RigidSpace (spJ5UJHEKMPDJN)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem factYBXCVSGGNX3C : TopologyByExample.FiniteHomeomorphismGroup (spJ5UJHEKMPDJN) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem factS2LK4Y4S4NI3 : TopologyByExample.CountableHomeomorphismGroup (spJ5UJHEKMPDJN) :=
  propLogicOVQ5B3QYRHE2 _ _ factYBXCVSGGNX3C (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem fact6XUVVHDGOLYO : TopologyByExample.AbelianHomeomorphismGroup (spJ5UJHEKMPDJN) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem factHBJ2BZ4ODIIT : TopologyByExample.TorsionHomeomorphismGroup (spJ5UJHEKMPDJN) :=
  propLogic2ONNXVYZFURY _ _ factYBXCVSGGNX3C (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem factGJTOPBEUQFQ3 : TopologyByExample.CompactOpenHomeoGroup (spJ5UJHEKMPDJN) :=
  propLogicOVQ5B3QYRHE2 _ _ factYBXCVSGGNX3C (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (spJ5UJHEKMPDJN)))
private theorem factIWMNYTADLLJL : ¬(TopologyByExample.OpenOrbitsSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factPYZ32XOWES6J : ¬(TopologyByExample.HomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factIWMNYTADLLJL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem factGCBL722XNJJG : ¬(TopologyByExample.BihomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factPYZ32XOWES6J (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJ5UJHEKMPDJN)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h86 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h86
private theorem factBH5D3YQPOGRP : ¬(PreconnectedSpace (spJ5UJHEKMPDJN)) :=
  have _h87 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h88 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact7FJPP2K36AEV : ¬(TotallySeparatedSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factFVAUAJLKURS2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicYFONIEFLNX4A _ _ _ factBH5D3YQPOGRP fact7FJPP2K36AEV (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spJ5UJHEKMPDJN)) (h2 := h2))
private theorem factBPV4O3URHZ57 : ¬(DiscreteTopology (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4OGEP7QGSA3S : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicLWJE4IVQAAPA _ _ _ factBH5D3YQPOGRP factBPV4O3URHZ57 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spJ5UJHEKMPDJN)) (h2 := h2))
private theorem factKVMFWZFA7Y74 : ¬(Countable (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factOZWENQLBHZBL («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factICRA7MKHBGWZ : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJ5UJHEKMPDJN)) :=
  propLogicHXGCY2TARWSJ _ _ _ factS2LK4Y4S4NI3 factKVMFWZFA7Y74 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (spJ5UJHEKMPDJN)))
private theorem factSLBKGLD5EDAH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spJ5UJHEKMPDJN)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact4TMLSUKUCTBZ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factT6JGZTUUMEIZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared01.factOWKRUNYQG3RS factIWMNYTADLLJL (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem fact3662VDRNYEPO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factGCBL722XNJJG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJ5UJHEKMPDJN)))
private theorem factKFXTZGIDTIW2 : ¬(CompactSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factSKJR47IRVEWH : ¬(Finite (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factDT3LUYZLND3I («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factW3HRPORBYUDS : ¬(TopologyByExample.RigidSpace (sp3BRNQK3H7JZV)) :=
  propLogic65OWCPMFE6TS _ _ factA52MWCRK26XW («conditional_rule.closed-extension-rigid» (X := (spJ5UJHEKMPDJN)))
private theorem factJ36XJN3IIYYO : TopologyByExample.FiniteHomeomorphismGroup (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ factYBXCVSGGNX3C («conditional_rule.closed-extension-finite-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem factRKO6BWVT75VW : TopologyByExample.CountableHomeomorphismGroup (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ factS2LK4Y4S4NI3 («conditional_rule.closed-extension-countable-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem factOWLSEXYA3NRG : TopologyByExample.AbelianHomeomorphismGroup (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ fact6XUVVHDGOLYO («conditional_rule.closed-extension-abelian-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem fact77UWNDJJEJE4 : TopologyByExample.TorsionHomeomorphismGroup (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ factHBJ2BZ4ODIIT («conditional_rule.closed-extension-torsion-homeo» (X := (spJ5UJHEKMPDJN)))
private theorem factWAP54HNTT7PG : TopologyByExample.CompactOpenHomeoGroup (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ factGJTOPBEUQFQ3 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (spJ5UJHEKMPDJN)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUO7KT7644HP : Nonempty (spJ5UJHEKMPDJN) := by
  have h125 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h125
  have h124 : Nonempty (spJ5UJHEKMPDJN) := inferInstance
  exact h124
private theorem factO7YGHTTLXBMP : ¬(TopologyByExample.HomogeneousSpace (sp3BRNQK3H7JZV)) :=
  have _h126 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem factWPE7H2VJXKZ2 : T0Space (sp3BRNQK3H7JZV) :=
  propLogicKYWSBY647C7G _ _ Shared01.factDXUT3C42OQ6E («conditional_rule.closed-extension-t0» (X := (spJ5UJHEKMPDJN)))
private theorem factYV6VAALAU6WT : ¬(T1Space (sp3BRNQK3H7JZV)) :=
  have _h132 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spJ5UJHEKMPDJN)))
private theorem factIXDKCPBOJOY4 : ¬(TopologyByExample.BihomogeneousSpace (sp3BRNQK3H7JZV)) :=
  propLogicNXLAYIACK4BU _ _ _ factWPE7H2VJXKZ2 factYV6VAALAU6WT (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3BRNQK3H7JZV)))
private theorem factOVLAD24FJJTU : TopologyByExample.HasClosedPoint (spJ5UJHEKMPDJN) :=
  propLogicXF5Z6M3SUT5D _ _ Shared01.factR6PW77FFJNKC («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact7DPYHABGDBSO : TopologyByExample.HasClosedPoint (sp3BRNQK3H7JZV) :=
  propLogicOVQ5B3QYRHE2 _ _ factOVLAD24FJJTU (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (spJ5UJHEKMPDJN)))
private theorem factAOBBY5YQYHRG : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3BRNQK3H7JZV)) :=
  propLogicWXQKIVGF57I7 _ _ _ factYV6VAALAU6WT fact7DPYHABGDBSO (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (sp3BRNQK3H7JZV)) (h2 := h2))
private theorem factIEM7EKINPZ6T : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3BRNQK3H7JZV)) :=
  propLogicBTI3WTX5LYSO _ _ factO7YGHTTLXBMP (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3BRNQK3H7JZV)))
private theorem factR7TLJVAG2XZW : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3BRNQK3H7JZV)) :=
  propLogic65OWCPMFE6TS _ _ factICRA7MKHBGWZ («conditional_rule.closed-extension-finitely-many-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem factP25X6PJLVRRA : ¬(TopologyByExample.OpenOrbitsSpace (sp3BRNQK3H7JZV)) :=
  have _h146 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem factLTTJ6Q4UINER : TopologyByExample.HomeomorphismFixedPointProperty (sp3BRNQK3H7JZV) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (spJ5UJHEKMPDJN)))
private theorem fact2NMF4EHC5XIY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3BRNQK3H7JZV)) :=
  propLogicBTI3WTX5LYSO _ _ factP25X6PJLVRRA (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3BRNQK3H7JZV)))
private theorem factZNPVXV7O6EEQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3BRNQK3H7JZV)) :=
  have _h153 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (spJ5UJHEKMPDJN)))
private theorem factQFLYVSPVQRXW : ¬(T2Space (sp3BRNQK3H7JZV)) :=
  have _h157 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spJ5UJHEKMPDJN)))
private theorem factZ5MK4YFHIUA3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3BRNQK3H7JZV)) :=
  propLogicNXLAYIACK4BU _ _ _ factWPE7H2VJXKZ2 factQFLYVSPVQRXW (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp3BRNQK3H7JZV)))
private theorem fact4VNFBZVQSH73 : ¬(CompactSpace (sp3BRNQK3H7JZV)) :=
  propLogic65OWCPMFE6TS _ _ factKFXTZGIDTIW2 («conditional_rule.closed-extension-compact» (X := (spJ5UJHEKMPDJN)))
private theorem fact4MXQAHM52XPE : TopologyByExample.PathPreconnectedSpace (sp3BRNQK3H7JZV) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (spJ5UJHEKMPDJN)))
private theorem factD5Y3A67CM52S : PreconnectedSpace (sp3BRNQK3H7JZV) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4MXQAHM52XPE (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3BRNQK3H7JZV)))
private theorem factXX476J273UYQ : ¬(TopologicalSpace.MetrizableSpace (sp3BRNQK3H7JZV)) :=
  propLogicHSOW4744KAQM _ _ factQFLYVSPVQRXW (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3BRNQK3H7JZV)))
private theorem factJN4DAIVCSMAO : ¬(ZeroDimensionalSpace (sp3BRNQK3H7JZV)) :=
  have _h170 : Nonempty (spJ5UJHEKMPDJN) := conditionNUO7KT7644HP
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spJ5UJHEKMPDJN)))
private theorem fact7RJJ55BOQ5Q5 : ¬(DiscreteTopology (sp3BRNQK3H7JZV)) :=
  propLogicHSOW4744KAQM _ _ factJN4DAIVCSMAO (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp3BRNQK3H7JZV)))
private theorem factV2S3B7W7YCUF : ¬(Finite (sp3BRNQK3H7JZV)) :=
  propLogic65OWCPMFE6TS _ _ factSKJR47IRVEWH («conditional_rule.closed-extension-finite» (X := (spJ5UJHEKMPDJN)))
private theorem factGO33QBL52SBC : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPCZV5UHOKDFN : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h178 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h177 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factGO33QBL52SBC h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQZ6QLJ2E523Q : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h179 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h176 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) factPCZV5UHOKDFN h179
  exact h176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP3RETQHIO3HW : ¬(TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) := by
  have h180 : (((TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h175 : ¬(TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) factQZ6QLJ2E523Q h180
  exact h175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5EG3OBT2R42B : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) := by
  have h182 : (((TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h181 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factPCZV5UHOKDFN h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEQ4GZQQXV63F : ¬(TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) := by
  have h184 : (((TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-countable-homeomorphism-group» (X := X) : ((TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h183 : ¬(TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factGO33QBL52SBC h184
  exact h183
private theorem factXRUKH7IMIDAA : TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4) := TopologyByExample.Spaces.RealLayeredSpace.refined_abelian
private theorem fact5EZ67SFXUDXU : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV5U6DNR4DFU5 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h189 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h188 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact5EZ67SFXUDXU h189
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYOFHPSW7ODOQ : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h190 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h187 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV5U6DNR4DFU5 h190
  exact h187
private theorem factCU6LHEQOWAB3 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.t0Space
private theorem factC3H3XHHUVJP4 : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXZASI7VMGCRP : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h194 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-p-space» (X := X) : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h193 : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) factC3H3XHHUVJP4 h194
  exact h193
private theorem factH6PEC26FUJKB : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4WHRISJFV4YJ : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h196 : (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.anticompact-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h195 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH6PEC26FUJKB h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XLJLNNENMY6 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h197 : (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h192 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHXGCY2TARWSJ (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factXZASI7VMGCRP fact4WHRISJFV4YJ h197
  exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPAYGQYPVE5SX : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h198 : (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h191 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicPO62FX7M2V75 (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 fact6XLJLNNENMY6 h198
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQEVLZX5V6RIB : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h199 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h186 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic35ABAMOZBBM3 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factYOFHPSW7ODOQ factPAYGQYPVE5SX h199
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factURPBPDNP2HZL : ¬(TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) := by
  have h200 : (((TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h185 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factQEVLZX5V6RIB h200
  exact h185
private theorem factDL37HBPTE7DV : ¬(TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) := TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2VXHP23U2P37 : TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4) := by
  have h202 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4))
  have h201 : TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV5U6DNR4DFU5 h202
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH3VLRM6HJFE2 : ¬(TopologyByExample.BihomogeneousSpace (spRO6KBJ5QRIB4)) := by
  have h204 : (TopologyByExample.BihomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4))
  have h203 : ¬(TopologyByExample.BihomogeneousSpace (spRO6KBJ5QRIB4)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.BihomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) factXRUKH7IMIDAA factURPBPDNP2HZL h204
  exact h203
private theorem factX5IK4CUTER3W : TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4) := TopologyByExample.Spaces.RealLayeredSpace.refined_unique
private theorem factKWKUPX6CWBZY : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_hasCountableDispersionSet
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOOQUC7URSG7J : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h209 : (Countable TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X)
  have h208 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) factKWKUPX6CWBZY h209
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3IAXZEGLEQAL : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h210 : (Finite TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h207 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) factOOQUC7URSG7J h210
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCI35AHCQMXGC : ¬(Finite (spRO6KBJ5QRIB4)) := by
  have h211 : ((Finite (spRO6KBJ5QRIB4)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (spRO6KBJ5QRIB4)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h206 : ¬(Finite (spRO6KBJ5QRIB4)) := propLogic65OWCPMFE6TS (Finite (spRO6KBJ5QRIB4)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact3IAXZEGLEQAL h211
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKIAT6ZQOZWDD : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRO6KBJ5QRIB4)) := by
  have h212 : (TopologyByExample.StronglyTwoHomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) → (Finite (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spRO6KBJ5QRIB4))
  have h205 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRO6KBJ5QRIB4)) := propLogic4UB2S7LKD7V7 (Finite (spRO6KBJ5QRIB4)) (TopologyByExample.StronglyTwoHomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) factX5IK4CUTER3W factCI35AHCQMXGC h212
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRFUVA66ZVZ2L : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h215 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h214 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV5U6DNR4DFU5 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEQJSQX7IZ3E6 : TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4) := by
  have h216 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4))
  have h213 : TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factRFUVA66ZVZ2L h216
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWLHY7VVON2OA : TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4) := by
  have h218 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4))
  have h217 : TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4) := propLogicOVQ5B3QYRHE2 (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factYOFHPSW7ODOQ h218
  exact h217
private theorem factXNWBUXCX37EW : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_injectivelyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46XOMTHPK6I7 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h222 : (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-arc-connected» (X := X) : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h221 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) factXNWBUXCX37EW h222
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSQ4E6CP4MHI3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h223 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h220 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicNDFIW4KYMVYV (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact5EZ67SFXUDXU fact46XOMTHPK6I7 h223
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV7YZC7LX2KEL : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) := by
  have h224 : (((TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h219 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) factSQ4E6CP4MHI3 h224
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMXX3ABTFCMSU : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) := by
  have h226 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) → (Finite (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spRO6KBJ5QRIB4))
  have h225 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) := propLogic4UB2S7LKD7V7 (Finite (spRO6KBJ5QRIB4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) factX5IK4CUTER3W factCI35AHCQMXGC h226
  exact h225
private theorem factIQ6XSGTHOTTK : TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4) := TopologyByExample.Spaces.RealLayeredSpace.refined_separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH6POGKFXDCJ2 : ¬(DiscreteTopology (spRO6KBJ5QRIB4)) := by
  have h229 : (DiscreteTopology (spRO6KBJ5QRIB4)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : DiscreteTopology (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4))
  have h228 : ¬(DiscreteTopology (spRO6KBJ5QRIB4)) := propLogicBTI3WTX5LYSO (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) (DiscreteTopology (spRO6KBJ5QRIB4)) factDL37HBPTE7DV h229
  exact h228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPE3ZFS52RSWU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) := by
  have h230 : (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4) := h3
    exact («conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spRO6KBJ5QRIB4))
  have h227 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) := propLogicZYMMWGFEU2BH (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) (DiscreteTopology (spRO6KBJ5QRIB4)) (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) factIQ6XSGTHOTTK factX5IK4CUTER3W factH6POGKFXDCJ2 h230
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKYTNPPU4CIIL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRO6KBJ5QRIB4)) := by
  have h232 : (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spRO6KBJ5QRIB4)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4))
  have h231 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRO6KBJ5QRIB4)) := propLogicNDFIW4KYMVYV (TopologyByExample.AdmitsTopologicalGroupStructure (spRO6KBJ5QRIB4)) (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) (TopologyByExample.UniquelyHomogeneousSpace (spRO6KBJ5QRIB4)) factX5IK4CUTER3W factDL37HBPTE7DV h232
  exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIPKALUGTSHSR : T1Space (spRO6KBJ5QRIB4) := by
  have h234 : (((T1Space (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (spRO6KBJ5QRIB4))))
  have h233 : T1Space (spRO6KBJ5QRIB4) := propLogicQ2XXCAEDUIB6 (T1Space (spRO6KBJ5QRIB4)) h234
  exact h233
private theorem factS42VZSKQQJA2 : PreirreducibleSpace (spRO6KBJ5QRIB4) := TopologyByExample.Spaces.RealLayeredSpace.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factI5ZRWJEWZMCY : ¬(Subsingleton (spRO6KBJ5QRIB4)) := by
  have h237 : ((Subsingleton (spRO6KBJ5QRIB4)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (spRO6KBJ5QRIB4)) ↔ (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X))
  have h236 : ¬(Subsingleton (spRO6KBJ5QRIB4)) := propLogic65OWCPMFE6TS (Subsingleton (spRO6KBJ5QRIB4)) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) fact46XOMTHPK6I7 h237
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUKG3BKT4DAPN : ¬(T2Space (spRO6KBJ5QRIB4)) := by
  have h238 : (PreirreducibleSpace (spRO6KBJ5QRIB4)) → (T2Space (spRO6KBJ5QRIB4)) → (Subsingleton (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : PreirreducibleSpace (spRO6KBJ5QRIB4) := h1
    let : T2Space (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (spRO6KBJ5QRIB4))
  have h235 : ¬(T2Space (spRO6KBJ5QRIB4)) := propLogic35ABAMOZBBM3 (PreirreducibleSpace (spRO6KBJ5QRIB4)) (Subsingleton (spRO6KBJ5QRIB4)) (T2Space (spRO6KBJ5QRIB4)) factS42VZSKQQJA2 factI5ZRWJEWZMCY h238
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR6WCG22IBOBS : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h241 : (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h240 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2SQ2YRDKP7F7 (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 factYOFHPSW7ODOQ fact6XLJLNNENMY6 h241
  exact h240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBU77XBT6ZAME : ¬(CompactSpace (spRO6KBJ5QRIB4)) := by
  have h242 : ((CompactSpace (spRO6KBJ5QRIB4)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (spRO6KBJ5QRIB4)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h239 : ¬(CompactSpace (spRO6KBJ5QRIB4)) := propLogic65OWCPMFE6TS (CompactSpace (spRO6KBJ5QRIB4)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factR6WCG22IBOBS h242
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCMFCIMGCKAX7 : TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4) := by
  have h245 : (PreirreducibleSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : PreirreducibleSpace (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4))
  have h244 : TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spRO6KBJ5QRIB4)) (TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4)) factS42VZSKQQJA2 h245
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYREO4YSNR6W4 : PreconnectedSpace (spRO6KBJ5QRIB4) := by
  have h246 : (TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4)) → (PreconnectedSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spRO6KBJ5QRIB4))
  have h243 : PreconnectedSpace (spRO6KBJ5QRIB4) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spRO6KBJ5QRIB4)) (TopologyByExample.StronglyConnectedSpace (spRO6KBJ5QRIB4)) factCMFCIMGCKAX7 h246
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCYBKLYOXREBU : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h250 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h249 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic45JJHDLPM3R5 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 factC3H3XHHUVJP4 factOOQUC7URSG7J h250
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6JV3VSGK7W5B : ¬(SecondCountableTopology (spRO6KBJ5QRIB4)) := by
  have h251 : (((SecondCountableTopology (spRO6KBJ5QRIB4)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-second-countable» (X := X) : ((SecondCountableTopology (spRO6KBJ5QRIB4)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h248 : ¬(SecondCountableTopology (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (SecondCountableTopology (spRO6KBJ5QRIB4)) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) factCYBKLYOXREBU h251
  exact h248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5LPPVHAHYGKJ : ¬(TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) := by
  have h252 : (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (SecondCountableTopology (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4) := h1
    let : TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.separable-metrizable-implies-second-countable» (X := X) : SecondCountableTopology (spRO6KBJ5QRIB4))
  have h247 : ¬(TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) := propLogicT6Q6UI2ZKA6R (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) (SecondCountableTopology (spRO6KBJ5QRIB4)) (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) factIQ6XSGTHOTTK fact6JV3VSGK7W5B h252
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY7IBYUACLHMQ : T0Space (spRO6KBJ5QRIB4) := by
  have h254 : (T1Space (spRO6KBJ5QRIB4)) → (T0Space (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : T1Space (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spRO6KBJ5QRIB4))
  have h253 : T0Space (spRO6KBJ5QRIB4) := propLogicOVQ5B3QYRHE2 (T0Space (spRO6KBJ5QRIB4)) (T1Space (spRO6KBJ5QRIB4)) factIPKALUGTSHSR h254
  exact h253
private theorem factE6GN5GQETROK : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem factZNOTE4LXCTGK : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem factJCWRB6YLN6OK : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact3ROARTFCPHAG : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ factJCWRB6YLN6OK (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact5BMVRGC5PHBP : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ fact3ROARTFCPHAG (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factW7F6KJ5COXGW : ¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan) :=
  propLogicHXGCY2TARWSJ _ _ _ factZNOTE4LXCTGK fact5BMVRGC5PHBP (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact36KG2Q7N2DM2 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZNOTE4LXCTGK fact5BMVRGC5PHBP (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem factMF6EQCEUB3QW : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem factH2LNTTYFUR5P : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factMF6EQCEUB3QW (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact3IX6WUVIN7O3 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factH2LNTTYFUR5P (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem factBEOICNMQFU6I : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem factDXQ4UATKD57L : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogicDYFBLI66A5FD _ _ _ _ fact3IX6WUVIN7O3 factBEOICNMQFU6I fact5BMVRGC5PHBP (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem factHMLZTZY5GFCQ : R0Space TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact3IX6WUVIN7O3 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact3XCXCCKWKDTF : T0Space TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factBEOICNMQFU6I (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem factNVZP3ZB6GH7B : T1Space TopologyByExample.SequentialFan :=
  propLogicVXPYTCAQVOBL _ _ _ factHMLZTZY5GFCQ fact3XCXCCKWKDTF (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact47IR7QG62QEQ : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogicDYFBLI66A5FD _ _ _ _ factBEOICNMQFU6I factNVZP3ZB6GH7B fact5BMVRGC5PHBP (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem factCOKMJV5H5A2G : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ fact3IX6WUVIN7O3 factBEOICNMQFU6I fact5BMVRGC5PHBP (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact25UNDKMIT3NF : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem factAUKOIR2JRCIU : Countable TopologyByExample.SequentialFan := inferInstance
private theorem factFIX3RFSFMTHW : TopologyByExample.DoorSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-door» (X := (TopologyByExample.SequentialFan)))
private theorem fact3UGRX3NPBY7Z : TopologyByExample.WellFilteredSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factFIX3RFSFMTHW (fun _ ↦ «conditional_rule.door-implies-well-filtered» (X := (TopologyByExample.SequentialFan)))
private theorem factSYMHWZRBI6QK : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogicJ54KLJ3CLPXU _ _ _ _ factAUKOIR2JRCIU fact3UGRX3NPBY7Z factJCWRB6YLN6OK (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factOQMKYEVYOQZB : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogicHXGCY2TARWSJ _ _ _ fact3IX6WUVIN7O3 factSYMHWZRBI6QK (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact4O3MV4TLKDTE : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) :=
  propLogicOZGEHFF4T52M _ _ _ _ _ factBEOICNMQFU6I fact3IX6WUVIN7O3 fact25UNDKMIT3NF factOQMKYEVYOQZB (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem factXYJF4BDGUGK2 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic5WFBFOOQH3TN _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem factSME5R6CE5HDP : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBEOICNMQFU6I factXYJF4BDGUGK2 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem factOQ4FKOQNRQEQ : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ factSME5R6CE5HDP (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact32ELHLDECBU3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ factOQ4FKOQNRQEQ (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem factPMRWHPFDEEYJ : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ factSME5R6CE5HDP (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact4TV53RF4CK6U : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan) :=
  propLogic5WFBFOOQH3TN _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact3YSRCGJUGV6W : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factE6GN5GQETROK (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.SequentialFan)))
private theorem factG3EFD5L72JTY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ fact4TV53RF4CK6U (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem factENOL7VGJB4IE : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogicIILMPSK7RW6E _ _ _ factAUKOIR2JRCIU factXYJF4BDGUGK2 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact5ZXE4QPGBKIB : ¬(Subsingleton TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ factXYJF4BDGUGK2 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem factAJZH72V74TM5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan) :=
  propLogicPO62FX7M2V75 _ _ _ fact3YSRCGJUGV6W fact5ZXE4QPGBKIB (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.SequentialFan)))
private theorem factWBCLIFD4FE5X : T25Space TopologyByExample.SequentialFan :=
  propLogicIRMZMUXRMMDI _ _ _ fact3XCXCCKWKDTF fact3IX6WUVIN7O3 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem factUP4V4GCCRDL3 : T2Space TopologyByExample.SequentialFan :=
  propLogicOVQ5B3QYRHE2 _ _ factWBCLIFD4FE5X (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem factPPGAQVVLF7OB : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic2ONNXVYZFURY _ _ factAUKOIR2JRCIU (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem factW2IDBT7DEVDX : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogicILAKSUV5ZV37 _ _ _ fact3IX6WUVIN7O3 factPPGAQVVLF7OB (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem factPRNSELYFIYEP : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factW2IDBT7DEVDX factJCWRB6YLN6OK (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factUBBNF2VH2MDH : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ factPRNSELYFIYEP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem factJYGH6DN4V23E : ¬(IndiscreteTopology TopologyByExample.SequentialFan) :=
  propLogicHSOW4744KAQM _ _ fact3ROARTFCPHAG (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem factBX6STJX3STRD : ¬(PreconnectedSpace TopologyByExample.SequentialFan) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factMF6EQCEUB3QW factJYGH6DN4V23E (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SequentialFan)))
private theorem factOW4F2HDXQDGF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan) :=
  propLogicBTI3WTX5LYSO _ _ factJCWRB6YLN6OK (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY3BLLHPNBB7L : ¬(TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) := by
  have h334 : (((TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) → (TopologyByExample.RigidSpace Bool)) ∧ ((TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4))))
  have h333 : ¬(TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) Shared01.fact6TTNJ44ZKYAK h334
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSLZ6Y3BCAAOU : ¬(TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) := by
  have h336 : (((TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h335 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) := propLogicJTINVRQPEKBV (TopologyByExample.FiniteHomeomorphismGroup (spMT3STRRSAZ5V)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) fact5EG3OBT2R42B h336
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIMSMZNVW5HMG : ¬(TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) := by
  have h338 : (((TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CountableHomeomorphismGroup Bool)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h337 : ¬(TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) := propLogicJTINVRQPEKBV (TopologyByExample.CountableHomeomorphismGroup (spMT3STRRSAZ5V)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) factEQ4GZQQXV63F h338
  exact h337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factM43PABFQRNTO : ¬(TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) := by
  have h341 : (TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) → (DiscreteTopology (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4) := h1
    let : TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (spRO6KBJ5QRIB4))
  have h340 : ¬(TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) := propLogic7P4VMALEVM6E (DiscreteTopology (spRO6KBJ5QRIB4)) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) (TopologyByExample.HomogeneousSpace (spRO6KBJ5QRIB4)) fact2VXHP23U2P37 factH6POGKFXDCJ2 h341
  exact h340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h343 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h343
  have h342 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h343
    exact (inferInstance))
  exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYBTNCWRCXOCY : Nonempty (spRO6KBJ5QRIB4) := by
  have h345 : Nonempty (spRO6KBJ5QRIB4) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6CZQSY7SX7RH : TopologyByExample.AbelianHomeomorphismGroup (spMT3STRRSAZ5V) := by
  have h344 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h346 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h347 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spMT3STRRSAZ5V)))) := by
    clear * - h344 h346
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Bool := h344
    let : Nonempty (spRO6KBJ5QRIB4) := h346
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spMT3STRRSAZ5V))))
  have h339 : TopologyByExample.AbelianHomeomorphismGroup (spMT3STRRSAZ5V) := propLogicJGQTOUFGTFC2 (TopologyByExample.AbelianHomeomorphismGroup (spMT3STRRSAZ5V)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) Shared01.fact7MBE5QM3AHDX Shared01.fact63YOKCFWM37N factXRUKH7IMIDAA factM43PABFQRNTO h347
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPEZRBDBXAKFO : ¬(TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) := by
  have h349 : (((TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) → (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h348 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) := propLogicJTINVRQPEKBV (TopologyByExample.TorsionHomeomorphismGroup (spMT3STRRSAZ5V)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) factURPBPDNP2HZL h349
  exact h348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ3M4S5UKMEPJ : ¬(TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) := by
  have h351 : (((TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CompactOpenHomeoGroup Bool)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4))))
  have h350 : ¬(TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) := propLogicJTINVRQPEKBV (TopologyByExample.CompactOpenHomeoGroup (spMT3STRRSAZ5V)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) factDL37HBPTE7DV h351
  exact h350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67ETOYFJRRV7 : LocallyConnectedSpace (spRO6KBJ5QRIB4) := by
  have h355 : (PreirreducibleSpace (spRO6KBJ5QRIB4)) → (LocallyConnectedSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : PreirreducibleSpace (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (spRO6KBJ5QRIB4))
  have h354 : LocallyConnectedSpace (spRO6KBJ5QRIB4) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spRO6KBJ5QRIB4)) (LocallyConnectedSpace (spRO6KBJ5QRIB4)) factS42VZSKQQJA2 h355
  exact h354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT2422NW26X6Q : ¬(TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) := by
  have h356 : (LocallyConnectedSpace (spRO6KBJ5QRIB4)) → (TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : LocallyConnectedSpace (spRO6KBJ5QRIB4) := h1
    let : TotallyDisconnectedSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (spRO6KBJ5QRIB4))
  have h353 : ¬(TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) := propLogicHXGCY2TARWSJ (DiscreteTopology (spRO6KBJ5QRIB4)) (LocallyConnectedSpace (spRO6KBJ5QRIB4)) (TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) fact67ETOYFJRRV7 factH6POGKFXDCJ2 h356
  exact h353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZDNJ3XYGDOTD : ¬(TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h357 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h358 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h359 : (((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (LocallyCompactSpace (spRO6KBJ5QRIB4))) ∧ ((LocallyCompactSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (TotallyDisconnectedSpace (spRO6KBJ5QRIB4))) ∧ ((TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (TotallyDisconnectedSpace Bool))) := by
    clear * - h357 h358
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Bool := h357
    let : Nonempty (spRO6KBJ5QRIB4) := h358
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (LocallyCompactSpace (spRO6KBJ5QRIB4))) ∧ ((LocallyCompactSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (LocallyCompactSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (TotallyDisconnectedSpace (spRO6KBJ5QRIB4))) ∧ ((TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (TotallyDisconnectedSpace Bool)))
  have h352 : ¬(TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) := propLogicR6OFR34LWC3U (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) (LocallyCompactSpace Bool) (LocallyCompactSpace (spRO6KBJ5QRIB4)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) Shared01.factZ3ROQCLJ63DT factT2422NW26X6Q h359
  exact h352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNPJTD574C4FA : ¬(TopologyByExample.BihomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h361 : (TopologyByExample.BihomogeneousSpace (spMT3STRRSAZ5V)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) := by
    clear * -
    let X : Type _ := spMT3STRRSAZ5V
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spMT3STRRSAZ5V) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V))
  have h360 : ¬(TopologyByExample.BihomogeneousSpace (spMT3STRRSAZ5V)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spMT3STRRSAZ5V)) (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) factZDNJ3XYGDOTD h361
  exact h360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4HICGGKYHDPY : ¬(T2Space (spMT3STRRSAZ5V)) := by
  have h364 : ((T2Space (spMT3STRRSAZ5V)) ↔ (T2Space Bool) ∧ (T2Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spMT3STRRSAZ5V)) ↔ (T2Space Bool) ∧ (T2Space (spRO6KBJ5QRIB4)))
  have h363 : ¬(T2Space (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (T2Space (spMT3STRRSAZ5V)) (T2Space Bool) (T2Space (spRO6KBJ5QRIB4)) factUKG3BKT4DAPN h364
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5Q53U5BBHWPU : ¬(PreirreducibleSpace (spMT3STRRSAZ5V)) := by
  have h366 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h367 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h368 : (((PreirreducibleSpace (spMT3STRRSAZ5V)) → False)) := by
    clear * - h366 h367
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Bool := h366
    let : Nonempty (spRO6KBJ5QRIB4) := h367
    exact («conditional_rule.sum-not-hyperconnected» (X := X) (Y := Y) : ((PreirreducibleSpace (spMT3STRRSAZ5V)) → False))
  have h365 : ¬(PreirreducibleSpace (spMT3STRRSAZ5V)) := propLogicR6E4PL2BOPDS (PreirreducibleSpace (spMT3STRRSAZ5V)) h368
  exact h365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL5KNYOOTBK5Y : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h369 : (TopologyByExample.StronglyTwoHomogeneousSpace (spMT3STRRSAZ5V)) → (¬(T2Space (spMT3STRRSAZ5V))) → (PreirreducibleSpace (spMT3STRRSAZ5V)) := by
    clear * -
    let X : Type _ := spMT3STRRSAZ5V
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spMT3STRRSAZ5V) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spMT3STRRSAZ5V))
  have h362 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spMT3STRRSAZ5V)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spMT3STRRSAZ5V)) (TopologyByExample.StronglyTwoHomogeneousSpace (spMT3STRRSAZ5V)) (T2Space (spMT3STRRSAZ5V)) fact4HICGGKYHDPY fact5Q53U5BBHWPU h369
  exact h362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNYNABN4SS5RC : ¬(PreconnectedSpace (spMT3STRRSAZ5V)) := by
  have h372 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h373 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h374 : (((PreconnectedSpace (spMT3STRRSAZ5V)) → False)) := by
    clear * - h372 h373
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Bool := h372
    let : Nonempty (spRO6KBJ5QRIB4) := h373
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spMT3STRRSAZ5V)) → False))
  have h371 : ¬(PreconnectedSpace (spMT3STRRSAZ5V)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spMT3STRRSAZ5V)) h374
  exact h371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQK7TODU27MX4 : ¬(DiscreteTopology (spMT3STRRSAZ5V)) := by
  have h376 : ((DiscreteTopology (spMT3STRRSAZ5V)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spMT3STRRSAZ5V)) ↔ (DiscreteTopology Bool) ∧ (DiscreteTopology (spRO6KBJ5QRIB4)))
  have h375 : ¬(DiscreteTopology (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (DiscreteTopology (spMT3STRRSAZ5V)) (DiscreteTopology Bool) (DiscreteTopology (spRO6KBJ5QRIB4)) factH6POGKFXDCJ2 h376
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD7WCM4FWNTKQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h377 : (TopologyByExample.UniquelyHomogeneousSpace (spMT3STRRSAZ5V)) → (¬(PreconnectedSpace (spMT3STRRSAZ5V))) → (DiscreteTopology (spMT3STRRSAZ5V)) := by
    clear * -
    let X : Type _ := spMT3STRRSAZ5V
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spMT3STRRSAZ5V) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spMT3STRRSAZ5V))
  have h370 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spMT3STRRSAZ5V)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spMT3STRRSAZ5V)) (DiscreteTopology (spMT3STRRSAZ5V)) (TopologyByExample.UniquelyHomogeneousSpace (spMT3STRRSAZ5V)) factNYNABN4SS5RC factQK7TODU27MX4 h377
  exact h370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRVBR7RE2SDBQ : TopologyByExample.FinitelyManyOrbitsSpace (spMT3STRRSAZ5V) := by
  have h379 : (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.FinitelyManyOrbitsSpace (spMT3STRRSAZ5V)) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (spMT3STRRSAZ5V))
  have h378 : TopologyByExample.FinitelyManyOrbitsSpace (spMT3STRRSAZ5V) := propLogicNA4FZDH3CX7X (TopologyByExample.FinitelyManyOrbitsSpace (spMT3STRRSAZ5V)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) Shared01.factRP75FMURJGTY factEQJSQX7IZ3E6 h379
  exact h378
private theorem factSRZT5OKAQLYX : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
private theorem factG4IIN77EWU3S : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factSRZT5OKAQLYX (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSAK237E5LSAO : TopologyByExample.OpenOrbitsSpace (spMT3STRRSAZ5V) := by
  have h385 : ((TopologyByExample.OpenOrbitsSpace (spMT3STRRSAZ5V)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spMT3STRRSAZ5V)) ↔ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)))
  have h380 : TopologyByExample.OpenOrbitsSpace (spMT3STRRSAZ5V) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (spMT3STRRSAZ5V)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)) factG4IIN77EWU3S factWLHY7VVON2OA h385
  exact h380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLFTDOQ6YOIY5 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spMT3STRRSAZ5V)) := by
  have h387 : (((TopologyByExample.HomeomorphismFixedPointProperty (spMT3STRRSAZ5V)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (spMT3STRRSAZ5V)) → (TopologyByExample.HomeomorphismFixedPointProperty Bool) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4))))
  have h386 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spMT3STRRSAZ5V)) := propLogic6XSIBGJM5SVG (TopologyByExample.HomeomorphismFixedPointProperty (spMT3STRRSAZ5V)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (spRO6KBJ5QRIB4)) Shared01.fact3XDCPFZ2Y5CU factV7YZC7LX2KEL h387
  exact h386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZZ2SNME7WWO5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h389 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spMT3STRRSAZ5V)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spMT3STRRSAZ5V)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)))
  have h388 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (TopologyByExample.StronglyLocallyHomogeneousSpace (spMT3STRRSAZ5V)) (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) factMXX3ABTFCMSU h389
  exact h388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGY4MXK4HJAEH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) := by
  have h391 : (((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.RigidSpace (spMT3STRRSAZ5V))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (DiscreteTopology (spRO6KBJ5QRIB4))) ∧ ((TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Bool)) ∧ ((TopologicalSpace.SeparableSpace Bool) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4))) ∧ ((DiscreteTopology Bool) → (TopologyByExample.RigidSpace Bool) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.RigidSpace (spMT3STRRSAZ5V))) ∧ ((TopologyByExample.HasIsolatedPoint Bool) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (DiscreteTopology (spRO6KBJ5QRIB4))) ∧ ((TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) → (DiscreteTopology Bool)))
  have h390 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) := propLogic6A4MAT34OTS3 (TopologyByExample.CountableDenseHomogeneousSpace (spMT3STRRSAZ5V)) (TopologyByExample.CountableDenseHomogeneousSpace Bool) (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) (DiscreteTopology Bool) (DiscreteTopology (spRO6KBJ5QRIB4)) (TopologyByExample.HasIsolatedPoint Bool) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) (TopologyByExample.HomogeneousSpace (spMT3STRRSAZ5V)) (TopologyByExample.RigidSpace (spMT3STRRSAZ5V)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) (TopologicalSpace.SeparableSpace Bool) (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) Shared01.factHBQD4VHIGSBB factIQ6XSGTHOTTK Shared01.fact7MBE5QM3AHDX factM43PABFQRNTO factPE3ZFS52RSWU h391
  exact h390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2GMBVCU4FJD2 : ¬(TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) := by
  have h397 : (((TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.cofinite-refinement-coherent» (X := X) : ((TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h396 : ¬(TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) := propLogicFMFBO3QBI4TO (TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH6PEC26FUJKB h397
  exact h396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHTZHZ6ZV4XPG : ¬(RegularSpace (spRO6KBJ5QRIB4)) := by
  have h398 : (RegularSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : RegularSpace (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.regular-implies-coherent» (X := X) : TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4))
  have h395 : ¬(RegularSpace (spRO6KBJ5QRIB4)) := propLogicBTI3WTX5LYSO (TopologyByExample.CoherentSpace (spRO6KBJ5QRIB4)) (RegularSpace (spRO6KBJ5QRIB4)) fact2GMBVCU4FJD2 h398
  exact h395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHROMDL7OODZW : ¬(CompletelyRegularSpace (spRO6KBJ5QRIB4)) := by
  have h399 : (CompletelyRegularSpace (spRO6KBJ5QRIB4)) → (RegularSpace (spRO6KBJ5QRIB4)) := by
    clear * -
    let X : Type _ := spRO6KBJ5QRIB4
    intro h1
    let : CompletelyRegularSpace (spRO6KBJ5QRIB4) := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace (spRO6KBJ5QRIB4))
  have h394 : ¬(CompletelyRegularSpace (spRO6KBJ5QRIB4)) := propLogicHSOW4744KAQM (CompletelyRegularSpace (spRO6KBJ5QRIB4)) (RegularSpace (spRO6KBJ5QRIB4)) factHTZHZ6ZV4XPG h399
  exact h394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYUCAVSVZ7YS7 : ¬(CompletelyRegularSpace (spMT3STRRSAZ5V)) := by
  have h400 : ((CompletelyRegularSpace (spMT3STRRSAZ5V)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spMT3STRRSAZ5V)) ↔ (CompletelyRegularSpace Bool) ∧ (CompletelyRegularSpace (spRO6KBJ5QRIB4)))
  have h393 : ¬(CompletelyRegularSpace (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (CompletelyRegularSpace (spMT3STRRSAZ5V)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (spRO6KBJ5QRIB4)) factHROMDL7OODZW h400
  exact h393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIKNLPF5GZAWP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMT3STRRSAZ5V)) := by
  have h401 : (TopologyByExample.AdmitsTopologicalGroupStructure (spMT3STRRSAZ5V)) → (CompletelyRegularSpace (spMT3STRRSAZ5V)) := by
    clear * -
    let X : Type _ := spMT3STRRSAZ5V
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spMT3STRRSAZ5V) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spMT3STRRSAZ5V))
  have h392 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMT3STRRSAZ5V)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spMT3STRRSAZ5V)) (CompletelyRegularSpace (spMT3STRRSAZ5V)) factYUCAVSVZ7YS7 h401
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ756GURTTR5O : T1Space (spMT3STRRSAZ5V) := by
  have h403 : ((T1Space (spMT3STRRSAZ5V)) ↔ (T1Space Bool) ∧ (T1Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spMT3STRRSAZ5V)) ↔ (T1Space Bool) ∧ (T1Space (spRO6KBJ5QRIB4)))
  have h402 : T1Space (spMT3STRRSAZ5V) := propLogicEZ2KJRZJYXM4 (T1Space (spMT3STRRSAZ5V)) (T1Space Bool) (T1Space (spRO6KBJ5QRIB4)) Shared01.factIVLTXHFEXM4G factIPKALUGTSHSR h403
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factB4IDCMSL6M2Q : ¬(CompactSpace (spMT3STRRSAZ5V)) := by
  have h405 : ((CompactSpace (spMT3STRRSAZ5V)) ↔ (CompactSpace Bool) ∧ (CompactSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spMT3STRRSAZ5V)) ↔ (CompactSpace Bool) ∧ (CompactSpace (spRO6KBJ5QRIB4)))
  have h404 : ¬(CompactSpace (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (CompactSpace (spMT3STRRSAZ5V)) (CompactSpace Bool) (CompactSpace (spRO6KBJ5QRIB4)) factBU77XBT6ZAME h405
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHQFVAYERHQI6 : ¬(TopologicalSpace.MetrizableSpace (spMT3STRRSAZ5V)) := by
  have h407 : ((TopologicalSpace.MetrizableSpace (spMT3STRRSAZ5V)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spMT3STRRSAZ5V)) ↔ (TopologicalSpace.MetrizableSpace Bool) ∧ (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)))
  have h406 : ¬(TopologicalSpace.MetrizableSpace (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (TopologicalSpace.MetrizableSpace (spMT3STRRSAZ5V)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) fact5LPPVHAHYGKJ h407
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIUUQBSZVZOMN : ¬(Finite (spMT3STRRSAZ5V)) := by
  have h409 : ((Finite (spMT3STRRSAZ5V)) ↔ (Finite Bool) ∧ (Finite (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spMT3STRRSAZ5V)) ↔ (Finite Bool) ∧ (Finite (spRO6KBJ5QRIB4)))
  have h408 : ¬(Finite (spMT3STRRSAZ5V)) := propLogicFV2LFWBCLOWO (Finite (spMT3STRRSAZ5V)) (Finite Bool) (Finite (spRO6KBJ5QRIB4)) factCI35AHCQMXGC h409
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR5XWLK7LFVNB : T0Space (spMT3STRRSAZ5V) := by
  have h411 : ((T0Space (spMT3STRRSAZ5V)) ↔ (T0Space Bool) ∧ (T0Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Bool
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spMT3STRRSAZ5V)) ↔ (T0Space Bool) ∧ (T0Space (spRO6KBJ5QRIB4)))
  have h410 : T0Space (spMT3STRRSAZ5V) := propLogicEZ2KJRZJYXM4 (T0Space (spMT3STRRSAZ5V)) (T0Space Bool) (T0Space (spRO6KBJ5QRIB4)) Shared01.factKP2X2MM4NWXY factY7IBYUACLHMQ h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFKARGEX47VZO : ¬(TopologyByExample.RigidSpace (spKAE4D7RBERHD)) := by
  have h413 : (((TopologyByExample.RigidSpace (spKAE4D7RBERHD)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (spKAE4D7RBERHD)) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spKAE4D7RBERHD)) → (TopologyByExample.RigidSpace Unit)) ∧ ((TopologyByExample.RigidSpace (spKAE4D7RBERHD)) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4))))
  have h412 : ¬(TopologyByExample.RigidSpace (spKAE4D7RBERHD)) := propLogicYVBQRYXDBRBZ (TopologyByExample.RigidSpace (spKAE4D7RBERHD)) (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) (TopologyByExample.RigidSpace Unit) factP3RETQHIO3HW h413
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSW4YUEAHHTZ7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) := by
  have h415 : (((TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h414 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) := propLogicYVBQRYXDBRBZ (TopologyByExample.FiniteHomeomorphismGroup (spKAE4D7RBERHD)) (TopologyByExample.FiniteHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact5EG3OBT2R42B h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLN2W7KM42JSI : ¬(TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) := by
  have h417 : (((TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.CountableHomeomorphismGroup Unit)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h416 : ¬(TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) := propLogicYVBQRYXDBRBZ (TopologyByExample.CountableHomeomorphismGroup (spKAE4D7RBERHD)) (TopologyByExample.CountableHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.CountableHomeomorphismGroup Unit) factEQ4GZQQXV63F h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h419 : Nonempty Unit := inferInstance
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQCNL375KPNT7 : TopologyByExample.AbelianHomeomorphismGroup (spKAE4D7RBERHD) := by
  have h420 : Nonempty Unit := condition5OMHYXXV3FMG
  have h421 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h422 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spKAE4D7RBERHD)))) := by
    clear * - h420 h421
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Unit := h420
    let : Nonempty (spRO6KBJ5QRIB4) := h421
    exact («conditional_rule.sum-dn-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spKAE4D7RBERHD))))
  have h418 : TopologyByExample.AbelianHomeomorphismGroup (spKAE4D7RBERHD) := propLogicLO4KU3IO7IMS (TopologyByExample.AbelianHomeomorphismGroup (spKAE4D7RBERHD)) (TopologyByExample.AbelianHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) Shared01.fact56263QZYBQ4A Shared01.fact3I7WSCRIXY7S factXRUKH7IMIDAA factM43PABFQRNTO h422
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6NGMLQJFPAN6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) := by
  have h424 : (((TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) → (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4))))
  have h423 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) := propLogicYVBQRYXDBRBZ (TopologyByExample.TorsionHomeomorphismGroup (spKAE4D7RBERHD)) (TopologyByExample.TorsionHomeomorphismGroup (spRO6KBJ5QRIB4)) (TopologyByExample.TorsionHomeomorphismGroup Unit) factURPBPDNP2HZL h424
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSE3QTZWODFTF : ¬(TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) := by
  have h426 : (((TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) → (TopologyByExample.CompactOpenHomeoGroup Unit)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) → (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4))))
  have h425 : ¬(TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) := propLogicYVBQRYXDBRBZ (TopologyByExample.CompactOpenHomeoGroup (spKAE4D7RBERHD)) (TopologyByExample.CompactOpenHomeoGroup (spRO6KBJ5QRIB4)) (TopologyByExample.CompactOpenHomeoGroup Unit) factDL37HBPTE7DV h426
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EHFWNXO25BG : ¬(TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) := by
  have h428 : Nonempty Unit := condition5OMHYXXV3FMG
  have h429 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h430 : (((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (LocallyCompactSpace (spRO6KBJ5QRIB4))) ∧ ((LocallyCompactSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (TotallyDisconnectedSpace (spRO6KBJ5QRIB4))) ∧ ((TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (TotallyDisconnectedSpace Unit))) := by
    clear * - h428 h429
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Unit := h428
    let : Nonempty (spRO6KBJ5QRIB4) := h429
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (LocallyCompactSpace (spRO6KBJ5QRIB4))) ∧ ((LocallyCompactSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (LocallyCompactSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (TotallyDisconnectedSpace (spRO6KBJ5QRIB4))) ∧ ((TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (TotallyDisconnectedSpace Unit)))
  have h427 : ¬(TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) := propLogic7BHHHPH6HATM (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) (LocallyCompactSpace (spRO6KBJ5QRIB4)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (spRO6KBJ5QRIB4)) (TotallyDisconnectedSpace Unit) Shared01.fact6RO6MRN2JPXT factT2422NW26X6Q h430
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT27UHPIIAEWB : ¬(TopologyByExample.BihomogeneousSpace (spKAE4D7RBERHD)) := by
  have h432 : (TopologyByExample.BihomogeneousSpace (spKAE4D7RBERHD)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) := by
    clear * -
    let X : Type _ := spKAE4D7RBERHD
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spKAE4D7RBERHD) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD))
  have h431 : ¬(TopologyByExample.BihomogeneousSpace (spKAE4D7RBERHD)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spKAE4D7RBERHD)) (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) fact2EHFWNXO25BG h432
  exact h431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNCJ6LFJ57BFT : ¬(T2Space (spKAE4D7RBERHD)) := by
  have h435 : ((T2Space (spKAE4D7RBERHD)) ↔ (T2Space Unit) ∧ (T2Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spKAE4D7RBERHD)) ↔ (T2Space Unit) ∧ (T2Space (spRO6KBJ5QRIB4)))
  have h434 : ¬(T2Space (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (T2Space (spKAE4D7RBERHD)) (T2Space (spRO6KBJ5QRIB4)) (T2Space Unit) factUKG3BKT4DAPN h435
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNUZEQYPQHYST : ¬(PreirreducibleSpace (spKAE4D7RBERHD)) := by
  have h437 : Nonempty Unit := condition5OMHYXXV3FMG
  have h438 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h439 : (((PreirreducibleSpace (spKAE4D7RBERHD)) → False)) := by
    clear * - h437 h438
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Unit := h437
    let : Nonempty (spRO6KBJ5QRIB4) := h438
    exact («conditional_rule.sum-not-hyperconnected» (X := X) (Y := Y) : ((PreirreducibleSpace (spKAE4D7RBERHD)) → False))
  have h436 : ¬(PreirreducibleSpace (spKAE4D7RBERHD)) := propLogicR6E4PL2BOPDS (PreirreducibleSpace (spKAE4D7RBERHD)) h439
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPZNH3FR4PX5J : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKAE4D7RBERHD)) := by
  have h440 : (TopologyByExample.StronglyTwoHomogeneousSpace (spKAE4D7RBERHD)) → (¬(T2Space (spKAE4D7RBERHD))) → (PreirreducibleSpace (spKAE4D7RBERHD)) := by
    clear * -
    let X : Type _ := spKAE4D7RBERHD
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spKAE4D7RBERHD) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spKAE4D7RBERHD))
  have h433 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKAE4D7RBERHD)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spKAE4D7RBERHD)) (TopologyByExample.StronglyTwoHomogeneousSpace (spKAE4D7RBERHD)) (T2Space (spKAE4D7RBERHD)) factNCJ6LFJ57BFT factNUZEQYPQHYST h440
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQY5CKUB3LPYB : ¬(PreconnectedSpace (spKAE4D7RBERHD)) := by
  have h443 : Nonempty Unit := condition5OMHYXXV3FMG
  have h444 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h445 : (((PreconnectedSpace (spKAE4D7RBERHD)) → False)) := by
    clear * - h443 h444
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Unit := h443
    let : Nonempty (spRO6KBJ5QRIB4) := h444
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spKAE4D7RBERHD)) → False))
  have h442 : ¬(PreconnectedSpace (spKAE4D7RBERHD)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spKAE4D7RBERHD)) h445
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNDR7AIQJ3OUI : ¬(DiscreteTopology (spKAE4D7RBERHD)) := by
  have h447 : ((DiscreteTopology (spKAE4D7RBERHD)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spKAE4D7RBERHD)) ↔ (DiscreteTopology Unit) ∧ (DiscreteTopology (spRO6KBJ5QRIB4)))
  have h446 : ¬(DiscreteTopology (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (DiscreteTopology (spKAE4D7RBERHD)) (DiscreteTopology (spRO6KBJ5QRIB4)) (DiscreteTopology Unit) factH6POGKFXDCJ2 h447
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQCRWDHMRWPR3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spKAE4D7RBERHD)) := by
  have h448 : (TopologyByExample.UniquelyHomogeneousSpace (spKAE4D7RBERHD)) → (¬(PreconnectedSpace (spKAE4D7RBERHD))) → (DiscreteTopology (spKAE4D7RBERHD)) := by
    clear * -
    let X : Type _ := spKAE4D7RBERHD
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spKAE4D7RBERHD) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spKAE4D7RBERHD))
  have h441 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spKAE4D7RBERHD)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spKAE4D7RBERHD)) (DiscreteTopology (spKAE4D7RBERHD)) (TopologyByExample.UniquelyHomogeneousSpace (spKAE4D7RBERHD)) factQY5CKUB3LPYB factNDR7AIQJ3OUI h448
  exact h441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPQDN3W5HX6VB : TopologyByExample.FinitelyManyOrbitsSpace (spKAE4D7RBERHD) := by
  have h450 : (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.FinitelyManyOrbitsSpace (spKAE4D7RBERHD)) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (spKAE4D7RBERHD))
  have h449 : TopologyByExample.FinitelyManyOrbitsSpace (spKAE4D7RBERHD) := propLogicZ5QG5UVBVFQI (TopologyByExample.FinitelyManyOrbitsSpace (spKAE4D7RBERHD)) (TopologyByExample.FinitelyManyOrbitsSpace (spRO6KBJ5QRIB4)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) Shared01.factOLGLR5ZMB4EB factEQJSQX7IZ3E6 h450
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAPBUTB2SQ5Z4 : TopologyByExample.OpenOrbitsSpace (spKAE4D7RBERHD) := by
  have h452 : ((TopologyByExample.OpenOrbitsSpace (spKAE4D7RBERHD)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spKAE4D7RBERHD)) ↔ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)))
  have h451 : TopologyByExample.OpenOrbitsSpace (spKAE4D7RBERHD) := propLogicWZFWVUAVDWQS (TopologyByExample.OpenOrbitsSpace (spKAE4D7RBERHD)) (TopologyByExample.OpenOrbitsSpace (spRO6KBJ5QRIB4)) (TopologyByExample.OpenOrbitsSpace Unit) Shared01.factIQA5ETZ4WE6D factWLHY7VVON2OA h452
  exact h451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCRMBBFSXHLV3 : TopologyByExample.HomeomorphismFixedPointProperty (spKAE4D7RBERHD) := by
  have h454 : Nonempty Unit := condition5OMHYXXV3FMG
  have h455 : Nonempty (spRO6KBJ5QRIB4) := conditionYBTNCWRCXOCY
  have h456 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spKAE4D7RBERHD)))) := by
    clear * - h454 h455
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    let : Nonempty Unit := h454
    let : Nonempty (spRO6KBJ5QRIB4) := h455
    exact («conditional_rule.sum-dn-hfpp-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spKAE4D7RBERHD))))
  have h453 : TopologyByExample.HomeomorphismFixedPointProperty (spKAE4D7RBERHD) := propLogicGY2CZYN4FBJT (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) (TopologyByExample.HomeomorphismFixedPointProperty (spKAE4D7RBERHD)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN factM43PABFQRNTO h456
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EWTU3773PGL : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKAE4D7RBERHD)) := by
  have h458 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spKAE4D7RBERHD)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spKAE4D7RBERHD)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)))
  have h457 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (TopologyByExample.StronglyLocallyHomogeneousSpace (spKAE4D7RBERHD)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) factMXX3ABTFCMSU h458
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIO662HYTWY7B : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) := by
  have h460 : (((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.RigidSpace (spKAE4D7RBERHD))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (DiscreteTopology (spRO6KBJ5QRIB4))) ∧ ((TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-discrete-crowded-symmetry» (X := X) (Y := Y) : ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Unit)) ∧ ((TopologicalSpace.SeparableSpace Unit) → (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) → (DiscreteTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4))) ∧ ((DiscreteTopology Unit) → (TopologyByExample.RigidSpace Unit) → (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) → (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) ∨ (TopologyByExample.RigidSpace (spKAE4D7RBERHD))) ∧ ((TopologyByExample.HasIsolatedPoint Unit) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (DiscreteTopology (spRO6KBJ5QRIB4))) ∧ ((TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) → (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) → (DiscreteTopology Unit)))
  have h459 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) := propLogicFZEAF3T62IOK (TopologyByExample.CountableDenseHomogeneousSpace (spKAE4D7RBERHD)) (TopologyByExample.CountableDenseHomogeneousSpace (spRO6KBJ5QRIB4)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) (DiscreteTopology (spRO6KBJ5QRIB4)) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spRO6KBJ5QRIB4)) (TopologyByExample.HasIsolatedPoint Unit) (TopologyByExample.HomogeneousSpace (spKAE4D7RBERHD)) (TopologyByExample.RigidSpace (spKAE4D7RBERHD)) (TopologyByExample.RigidSpace (spRO6KBJ5QRIB4)) (TopologyByExample.RigidSpace Unit) (TopologicalSpace.SeparableSpace (spRO6KBJ5QRIB4)) (TopologicalSpace.SeparableSpace Unit) Shared01.factOJZBE3JPJAET factIQ6XSGTHOTTK Shared01.fact56263QZYBQ4A factM43PABFQRNTO factPE3ZFS52RSWU h460
  exact h459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7POQ2LS2B3BI : ¬(CompletelyRegularSpace (spKAE4D7RBERHD)) := by
  have h463 : ((CompletelyRegularSpace (spKAE4D7RBERHD)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spKAE4D7RBERHD)) ↔ (CompletelyRegularSpace Unit) ∧ (CompletelyRegularSpace (spRO6KBJ5QRIB4)))
  have h462 : ¬(CompletelyRegularSpace (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (CompletelyRegularSpace (spKAE4D7RBERHD)) (CompletelyRegularSpace (spRO6KBJ5QRIB4)) (CompletelyRegularSpace Unit) factHROMDL7OODZW h463
  exact h462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXOYNSV6UHIAW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKAE4D7RBERHD)) := by
  have h464 : (TopologyByExample.AdmitsTopologicalGroupStructure (spKAE4D7RBERHD)) → (CompletelyRegularSpace (spKAE4D7RBERHD)) := by
    clear * -
    let X : Type _ := spKAE4D7RBERHD
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spKAE4D7RBERHD) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spKAE4D7RBERHD))
  have h461 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKAE4D7RBERHD)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spKAE4D7RBERHD)) (CompletelyRegularSpace (spKAE4D7RBERHD)) fact7POQ2LS2B3BI h464
  exact h461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBOBYGG7BYVWY : T1Space (spKAE4D7RBERHD) := by
  have h466 : ((T1Space (spKAE4D7RBERHD)) ↔ (T1Space Unit) ∧ (T1Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spKAE4D7RBERHD)) ↔ (T1Space Unit) ∧ (T1Space (spRO6KBJ5QRIB4)))
  have h465 : T1Space (spKAE4D7RBERHD) := propLogicWZFWVUAVDWQS (T1Space (spKAE4D7RBERHD)) (T1Space (spRO6KBJ5QRIB4)) (T1Space Unit) Shared01.factGXCD5IOTW6PQ factIPKALUGTSHSR h466
  exact h465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD6HPTS5CKTLP : ¬(CompactSpace (spKAE4D7RBERHD)) := by
  have h468 : ((CompactSpace (spKAE4D7RBERHD)) ↔ (CompactSpace Unit) ∧ (CompactSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spKAE4D7RBERHD)) ↔ (CompactSpace Unit) ∧ (CompactSpace (spRO6KBJ5QRIB4)))
  have h467 : ¬(CompactSpace (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (CompactSpace (spKAE4D7RBERHD)) (CompactSpace (spRO6KBJ5QRIB4)) (CompactSpace Unit) factBU77XBT6ZAME h468
  exact h467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK2LW6PT3XIWU : ¬(TopologicalSpace.MetrizableSpace (spKAE4D7RBERHD)) := by
  have h470 : ((TopologicalSpace.MetrizableSpace (spKAE4D7RBERHD)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spKAE4D7RBERHD)) ↔ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)))
  have h469 : ¬(TopologicalSpace.MetrizableSpace (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (TopologicalSpace.MetrizableSpace (spKAE4D7RBERHD)) (TopologicalSpace.MetrizableSpace (spRO6KBJ5QRIB4)) (TopologicalSpace.MetrizableSpace Unit) fact5LPPVHAHYGKJ h470
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX4WBARWJD7VE : ¬(Finite (spKAE4D7RBERHD)) := by
  have h472 : ((Finite (spKAE4D7RBERHD)) ↔ (Finite Unit) ∧ (Finite (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spKAE4D7RBERHD)) ↔ (Finite Unit) ∧ (Finite (spRO6KBJ5QRIB4)))
  have h471 : ¬(Finite (spKAE4D7RBERHD)) := propLogicEORSNBC7IGRK (Finite (spKAE4D7RBERHD)) (Finite (spRO6KBJ5QRIB4)) (Finite Unit) factCI35AHCQMXGC h472
  exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEEZFECD66CSE : T0Space (spKAE4D7RBERHD) := by
  have h474 : ((T0Space (spKAE4D7RBERHD)) ↔ (T0Space Unit) ∧ (T0Space (spRO6KBJ5QRIB4))) := by
    clear * -
    let X : Type _ := Unit
    let Y : Type _ := spRO6KBJ5QRIB4
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spKAE4D7RBERHD)) ↔ (T0Space Unit) ∧ (T0Space (spRO6KBJ5QRIB4)))
  have h473 : T0Space (spKAE4D7RBERHD) := propLogicWZFWVUAVDWQS (T0Space (spKAE4D7RBERHD)) (T0Space (spRO6KBJ5QRIB4)) (T0Space Unit) Shared01.fact4D5NKS2MQEVE factY7IBYUACLHMQ h474
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5HZY52WZ43NQ : ¬(TopologyByExample.RigidSpace (spKU5ASACE4XX6)) := by
  have h476 : ((TopologyByExample.RigidSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h475 : ¬(TopologyByExample.RigidSpace (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spKU5ASACE4XX6)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact2ESYDIVR5OIA h476
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4NEBZPGF2K6A : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKU5ASACE4XX6)) := by
  have h478 : ((TopologyByExample.FiniteHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h477 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spKU5ASACE4XX6)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factNR2V3EE7O2ON h478
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSRGU5TQKEUSM : TopologyByExample.CountableHomeomorphismGroup (spKU5ASACE4XX6) := by
  have h480 : ((TopologyByExample.CountableHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h479 : TopologyByExample.CountableHomeomorphismGroup (spKU5ASACE4XX6) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spKU5ASACE4XX6)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factK6FTKESJBT67 h480
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVBFN5YEFLR23 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spKU5ASACE4XX6)) := by
  have h482 : ((TopologyByExample.AbelianHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h481 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.AbelianHomeomorphismGroup (spKU5ASACE4XX6)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact54MAI3LKEJGR h482
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGEFYKLWKP7G4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spKU5ASACE4XX6)) := by
  have h484 : ((TopologyByExample.TorsionHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h483 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spKU5ASACE4XX6)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.fact4STSRSDFCY5H h484
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR2BFR6QVEWVH : ¬(TopologyByExample.CompactOpenHomeoGroup (spKU5ASACE4XX6)) := by
  have h486 : ((TopologyByExample.CompactOpenHomeoGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spKU5ASACE4XX6)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h485 : ¬(TopologyByExample.CompactOpenHomeoGroup (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.CompactOpenHomeoGroup (spKU5ASACE4XX6)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factKJPFKHJNOJMN h486
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC3MBB5EWOL6M : TopologyByExample.HasClosedPoint (spKU5ASACE4XX6) := by
  have h489 : (((TopologyByExample.HasClosedPoint (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (spKU5ASACE4XX6))))
  have h488 : TopologyByExample.HasClosedPoint (spKU5ASACE4XX6) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HasClosedPoint (spKU5ASACE4XX6)) h489
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLCQAYYVNNNBN : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h493 : (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h492 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicPO62FX7M2V75 (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factAJINTHBP4JE7 Shared01.factOPMNS5YWHT5I h493
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXJJHVWANRHCM : ¬(TopologyByExample.DSpace (spKU5ASACE4XX6)) := by
  have h494 : ((TopologyByExample.DSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h491 : ¬(TopologyByExample.DSpace (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.DSpace (spKU5ASACE4XX6)) (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factLCQAYYVNNNBN h494
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAGY3FS5AHYTG : ¬(T1Space (spKU5ASACE4XX6)) := by
  have h495 : (T1Space (spKU5ASACE4XX6)) → (TopologyByExample.DSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1
    let : T1Space (spKU5ASACE4XX6) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (spKU5ASACE4XX6))
  have h490 : ¬(T1Space (spKU5ASACE4XX6)) := propLogicBTI3WTX5LYSO (TopologyByExample.DSpace (spKU5ASACE4XX6)) (T1Space (spKU5ASACE4XX6)) factXJJHVWANRHCM h495
  exact h490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU6KHVF342HMJ : ¬(TopologyByExample.HomogeneousSpace (spKU5ASACE4XX6)) := by
  have h496 : (TopologyByExample.HomogeneousSpace (spKU5ASACE4XX6)) → (TopologyByExample.HasClosedPoint (spKU5ASACE4XX6)) → (T1Space (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spKU5ASACE4XX6) := h1
    let : TopologyByExample.HasClosedPoint (spKU5ASACE4XX6) := h2
    exact («conditional_rule.homogeneous-has-closed-point-implies-t1» (X := X) : T1Space (spKU5ASACE4XX6))
  have h487 : ¬(TopologyByExample.HomogeneousSpace (spKU5ASACE4XX6)) := propLogicYBXLQPAK6EFF (TopologyByExample.HasClosedPoint (spKU5ASACE4XX6)) (TopologyByExample.HomogeneousSpace (spKU5ASACE4XX6)) (T1Space (spKU5ASACE4XX6)) factC3MBB5EWOL6M factAGY3FS5AHYTG h496
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWR4L2SZRIEJO : T0Space (spKU5ASACE4XX6) := by
  have h499 : ((T0Space (spKU5ASACE4XX6)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (spKU5ASACE4XX6)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h498 : T0Space (spKU5ASACE4XX6) := propLogicKYWSBY647C7G (T0Space (spKU5ASACE4XX6)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factMNYLECT6UHUE h499
  exact h498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLSEL4VCQ7J2W : ¬(TopologyByExample.BihomogeneousSpace (spKU5ASACE4XX6)) := by
  have h500 : (T0Space (spKU5ASACE4XX6)) → (TopologyByExample.BihomogeneousSpace (spKU5ASACE4XX6)) → (T1Space (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : T0Space (spKU5ASACE4XX6) := h1
    let : TopologyByExample.BihomogeneousSpace (spKU5ASACE4XX6) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (spKU5ASACE4XX6))
  have h497 : ¬(TopologyByExample.BihomogeneousSpace (spKU5ASACE4XX6)) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace (spKU5ASACE4XX6)) (T0Space (spKU5ASACE4XX6)) (T1Space (spKU5ASACE4XX6)) factWR4L2SZRIEJO factAGY3FS5AHYTG h500
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOP7TQUKOOSAG : ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h505 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h504 : ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X := propLogicOVQ5B3QYRHE2 (ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factJEVVHKOKX6MI h505
  exact h504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQI3OOYKR4LIB : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h508 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h507 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factJEVVHKOKX6MI h508
  exact h507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7NE6RZQUCRMN : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h509 : (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h506 : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic35ABAMOZBBM3 (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factQI3OOYKR4LIB Shared01.fact72N4Z2IDKFW4 h509
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD3PN2E5CIWFS : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h510 : (ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h503 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicZZGHTQPGM6GV (ExtremallyDisconnected TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ZeroDimensionalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factOP7TQUKOOSAG fact7NE6RZQUCRMN h510
  exact h503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWEBH36CB76GB : ¬(TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) := by
  have h511 : (((TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-semiregular-subspace» (X := X) : ((TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h502 : ¬(TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) := propLogicFMFBO3QBI4TO (TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factD3PN2E5CIWFS h511
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5SOVQHDW4KJO : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKU5ASACE4XX6)) := by
  have h512 : (TopologyByExample.StronglyTwoHomogeneousSpace (spKU5ASACE4XX6)) → (¬(T1Space (spKU5ASACE4XX6))) → (TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spKU5ASACE4XX6) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := X) (h2 := h2) : TopologyByExample.SemiregularSpace (spKU5ASACE4XX6))
  have h501 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKU5ASACE4XX6)) := propLogicMOXRQAPASZVF (TopologyByExample.SemiregularSpace (spKU5ASACE4XX6)) (TopologyByExample.StronglyTwoHomogeneousSpace (spKU5ASACE4XX6)) (T1Space (spKU5ASACE4XX6)) factAGY3FS5AHYTG factWEBH36CB76GB h512
  exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2VJCFN2WMGLQ : TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6) := by
  have h515 : (((TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6))))
  have h514 : TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6)) h515
  exact h514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHGPXJLJGSWZV : ¬(Finite (spKU5ASACE4XX6)) := by
  have h517 : ((Finite (spKU5ASACE4XX6)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (spKU5ASACE4XX6)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h516 : ¬(Finite (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (Finite (spKU5ASACE4XX6)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factDKQTO2OOPHGS h517
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMFA5VUSDLRZM : ¬(TopologyByExample.UniquelyHomogeneousSpace (spKU5ASACE4XX6)) := by
  have h518 : (TopologyByExample.UniquelyHomogeneousSpace (spKU5ASACE4XX6)) → (TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6)) → (Finite (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spKU5ASACE4XX6) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spKU5ASACE4XX6))
  have h513 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spKU5ASACE4XX6)) := propLogic4Y7JZ2XRXGXJ (Finite (spKU5ASACE4XX6)) (TopologyByExample.HomeomorphismFixedPointProperty (spKU5ASACE4XX6)) (TopologyByExample.UniquelyHomogeneousSpace (spKU5ASACE4XX6)) fact2VJCFN2WMGLQ factHGPXJLJGSWZV h518
  exact h513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQHSPDHH4QG7L : TopologyByExample.FinitelyManyOrbitsSpace (spKU5ASACE4XX6) := by
  have h520 : ((TopologyByExample.FinitelyManyOrbitsSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h519 : TopologyByExample.FinitelyManyOrbitsSpace (spKU5ASACE4XX6) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spKU5ASACE4XX6)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factXNK2ZA4GSW3G h520
  exact h519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOYFTLELSIKNF : CompactSpace (spKU5ASACE4XX6) := by
  have h523 : (((CompactSpace (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (spKU5ASACE4XX6))))
  have h522 : CompactSpace (spKU5ASACE4XX6) := propLogicQ2XXCAEDUIB6 (CompactSpace (spKU5ASACE4XX6)) h523
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOGY5GM5GWK3L : ¬(TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) := by
  have h524 : (CompactSpace (spKU5ASACE4XX6)) → (T0Space (spKU5ASACE4XX6)) → (TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) → (T1Space (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2 h3
    let : CompactSpace (spKU5ASACE4XX6) := h1
    let : T0Space (spKU5ASACE4XX6) := h2
    let : TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (spKU5ASACE4XX6))
  have h521 : ¬(TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) := propLogic2VY7WH4Z3PC5 (CompactSpace (spKU5ASACE4XX6)) (TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) (T0Space (spKU5ASACE4XX6)) (T1Space (spKU5ASACE4XX6)) factOYFTLELSIKNF factWR4L2SZRIEJO factAGY3FS5AHYTG h524
  exact h521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57ZX2S7NDOAE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKU5ASACE4XX6)) := by
  have h526 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spKU5ASACE4XX6)) → (TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spKU5ASACE4XX6) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6))
  have h525 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKU5ASACE4XX6)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spKU5ASACE4XX6)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spKU5ASACE4XX6)) factOGY5GM5GWK3L h526
  exact h525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA3A65W7TAM2B : Countable (spKU5ASACE4XX6) := by
  have h529 : ((Countable (spKU5ASACE4XX6)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (spKU5ASACE4XX6)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h528 : Countable (spKU5ASACE4XX6) := propLogicKYWSBY647C7G (Countable (spKU5ASACE4XX6)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ h529
  exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHMWEIBOVIMTW : ¬(TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) := by
  have h532 : ((TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h531 : ¬(TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factPLFX27NQDOY7 h532
  exact h531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJA7TQNH4R2FG : ¬(DiscreteTopology (spKU5ASACE4XX6)) := by
  have h533 : (DiscreteTopology (spKU5ASACE4XX6)) → (TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1
    let : DiscreteTopology (spKU5ASACE4XX6) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spKU5ASACE4XX6))
  have h530 : ¬(DiscreteTopology (spKU5ASACE4XX6)) := propLogicHSOW4744KAQM (DiscreteTopology (spKU5ASACE4XX6)) (TopologyByExample.ScatteredSpace (spKU5ASACE4XX6)) factHMWEIBOVIMTW h533
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOHYNAAAJZ2P5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKU5ASACE4XX6)) := by
  have h534 : (Countable (spKU5ASACE4XX6)) → (¬(DiscreteTopology (spKU5ASACE4XX6))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spKU5ASACE4XX6))) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : Countable (spKU5ASACE4XX6) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKU5ASACE4XX6)))
  have h527 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKU5ASACE4XX6)) := propLogicIILMPSK7RW6E (Countable (spKU5ASACE4XX6)) (TopologyByExample.CountableDenseHomogeneousSpace (spKU5ASACE4XX6)) (DiscreteTopology (spKU5ASACE4XX6)) factA3A65W7TAM2B factJA7TQNH4R2FG h534
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWFMBOAWVUI3O : TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6) := by
  have h538 : (((TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-pseudocompact» (X := X) : ((TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6))))
  have h537 : TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6)) h538
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSNECEQG2HZE3 : ¬(BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h541 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h540 : ¬(BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicLGPYBNRC33F7 (BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ Shared01.factAJINTHBP4JE7 Shared01.factW3YTDYUTIBJC h541
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTAA34LYIF5UT : ¬(BaireSpace (spKU5ASACE4XX6)) := by
  have h542 : ((BaireSpace (spKU5ASACE4XX6)) ↔ (BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-baire» (X := X) : (BaireSpace (spKU5ASACE4XX6)) ↔ (BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h539 : ¬(BaireSpace (spKU5ASACE4XX6)) := propLogic65OWCPMFE6TS (BaireSpace (spKU5ASACE4XX6)) (BaireSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factSNECEQG2HZE3 h542
  exact h539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW7JFUXGDWZFI : ¬(CompletelyRegularSpace (spKU5ASACE4XX6)) := by
  have h543 : (CompletelyRegularSpace (spKU5ASACE4XX6)) → (TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6)) → (BaireSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : CompletelyRegularSpace (spKU5ASACE4XX6) := h1
    let : TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6) := h2
    exact («conditional_rule.completely-regular-pseudocompact-implies-baire» (X := X) : BaireSpace (spKU5ASACE4XX6))
  have h536 : ¬(CompletelyRegularSpace (spKU5ASACE4XX6)) := propLogic4UB2S7LKD7V7 (BaireSpace (spKU5ASACE4XX6)) (CompletelyRegularSpace (spKU5ASACE4XX6)) (TopologyByExample.PseudocompactSpace (spKU5ASACE4XX6)) factWFMBOAWVUI3O factTAA34LYIF5UT h543
  exact h536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKRRHEWMWHQ6Y : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKU5ASACE4XX6)) := by
  have h544 : (TopologyByExample.AdmitsTopologicalGroupStructure (spKU5ASACE4XX6)) → (CompletelyRegularSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spKU5ASACE4XX6) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spKU5ASACE4XX6))
  have h535 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKU5ASACE4XX6)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spKU5ASACE4XX6)) (CompletelyRegularSpace (spKU5ASACE4XX6)) factW7JFUXGDWZFI h544
  exact h535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVOOKKSLCHPVW : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h548 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h547 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factSYIKKAXJGJJL h548
  exact h547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAMUXKABCNIWB : LocallyPathConnectedSpace (spKU5ASACE4XX6) := by
  have h549 : ((LocallyPathConnectedSpace (spKU5ASACE4XX6)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (spKU5ASACE4XX6)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h546 : LocallyPathConnectedSpace (spKU5ASACE4XX6) := propLogicKYWSBY647C7G (LocallyPathConnectedSpace (spKU5ASACE4XX6)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factVOOKKSLCHPVW h549
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLEOOC5EATWBC : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := by
  have h553 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum)
  have h552 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := propLogicOVQ5B3QYRHE2 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factZW3OZC3K4PKQ h553
  exact h552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDSRVTONE5RMV : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h554 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h551 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicCEAWPNL42FWE (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factLEOOC5EATWBC Shared01.factBZWODSYGUMSS h554
  exact h551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXA7ZOV7OTWBY : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) := by
  have h555 : (((TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.InjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6))) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.InjectivelyPathConnectedSpace (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.InjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6))) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.InjectivelyPathConnectedSpace (spKU5ASACE4XX6))))
  have h550 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) := propLogicDTGWMEEG6FMV (TopologyByExample.InjectivelyPathConnectedSpace (spKU5ASACE4XX6)) (TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) (TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factDSRVTONE5RMV h555
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4WGKARDQVDCT : ¬(T2Space (spKU5ASACE4XX6)) := by
  have h556 : (T2Space (spKU5ASACE4XX6)) → (LocallyPathConnectedSpace (spKU5ASACE4XX6)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1 h2
    let : T2Space (spKU5ASACE4XX6) := h1
    let : LocallyPathConnectedSpace (spKU5ASACE4XX6) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6))
  have h545 : ¬(T2Space (spKU5ASACE4XX6)) := propLogic4Y7JZ2XRXGXJ (TopologyByExample.LocallyInjectivelyPathConnectedSpace (spKU5ASACE4XX6)) (LocallyPathConnectedSpace (spKU5ASACE4XX6)) (T2Space (spKU5ASACE4XX6)) factAMUXKABCNIWB factXA7ZOV7OTWBY h556
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUPPYG36UNDR7 : PreconnectedSpace (spKU5ASACE4XX6) := by
  have h558 : (((PreconnectedSpace (spKU5ASACE4XX6)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (spKU5ASACE4XX6))))
  have h557 : PreconnectedSpace (spKU5ASACE4XX6) := propLogicQ2XXCAEDUIB6 (PreconnectedSpace (spKU5ASACE4XX6)) h558
  exact h557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX6HH4Y4HVBHE : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h563 : (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.noetherian-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h562 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factKJPFKHJNOJMN h563
  exact h562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIBCTQQGRLDWB : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h564 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hereditarily-paracompact-hyperconnected-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h561 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogicPO62FX7M2V75 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) Shared01.factJEVVHKOKX6MI factX6HH4Y4HVBHE h564
  exact h561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCVNK5VFAQCGV : ¬(TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) := by
  have h565 : (((TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hereditarily-paracompact-reflection» (X := X) : ((TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h560 : ¬(TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) := propLogicFMFBO3QBI4TO (TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) factIBCTQQGRLDWB h565
  exact h560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNYMBW2DI67SM : ¬(TopologicalSpace.MetrizableSpace (spKU5ASACE4XX6)) := by
  have h566 : (TopologicalSpace.MetrizableSpace (spKU5ASACE4XX6)) → (TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) := by
    clear * -
    let X : Type _ := spKU5ASACE4XX6
    intro h1
    let : TopologicalSpace.MetrizableSpace (spKU5ASACE4XX6) := h1
    exact («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6))
  have h559 : ¬(TopologicalSpace.MetrizableSpace (spKU5ASACE4XX6)) := propLogicBTI3WTX5LYSO (TopologyByExample.HereditarilyParacompactSpace (spKU5ASACE4XX6)) (TopologicalSpace.MetrizableSpace (spKU5ASACE4XX6)) factCVNK5VFAQCGV h566
  exact h559
private theorem factZQ776GKGQN43 : ¬(TopologyByExample.RigidSpace (spHB6JXYE6YZFZ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factSYT5VGWY3T3P : ¬(TopologyByExample.FiniteHomeomorphismGroup (spHB6JXYE6YZFZ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factNQLT7OLT2G5I («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factRA4F3WOSBKZM : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RightOrderIntegers) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factXWGZ7EMFAFH6 Shared01.fact2JODTALIJVRX (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRY3IVCQJFL3C : Nonempty TopologyByExample.RightOrderIntegers := by
  have h575 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h575
private theorem factZU6M2Z3LSNLE : TopologyByExample.CountableHomeomorphismGroup (spHB6JXYE6YZFZ) :=
  have _h574 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h576 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factY2JJ42KV6553 Shared01.fact2GQJWAZSM2EO factRA4F3WOSBKZM («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factA7LKOFGBL2MQ : TopologyByExample.AbelianHomeomorphismGroup (spHB6JXYE6YZFZ) :=
  have _h579 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h580 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.fact63YOKCFWM37N Shared01.factWWVGM5OLRIDM factRA4F3WOSBKZM («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact5OQPUOC5I6HX : ¬(TopologyByExample.TorsionHomeomorphismGroup (spHB6JXYE6YZFZ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factWMKASNDA4PTP («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factQ4ATY2F3TADC : ¬(TopologyByExample.CompactOpenHomeoGroup (spHB6JXYE6YZFZ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact3YIV6YFKUHWB («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionG6M5C522J4GN : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h588 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h588
private theorem factGVXONEPZOPUQ : ¬(TopologyByExample.HomogeneousSpace (spHB6JXYE6YZFZ)) :=
  have _h587 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h589 : Nontrivial TopologyByExample.RightOrderIntegers := conditionG6M5C522J4GN
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.factTEDZYHMKBGX3 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factTDVTYM4EOUZX : T0Space (spHB6JXYE6YZFZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKP2X2MM4NWXY Shared01.factB7GT73JWASWC («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factST2MOMIIYJXM : ¬(T1Space (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7VT7ZTXDM3YF («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factT7Q2UWEWCTMZ : ¬(TopologyByExample.BihomogeneousSpace (spHB6JXYE6YZFZ)) :=
  propLogicNXLAYIACK4BU _ _ _ factTDVTYM4EOUZX factST2MOMIIYJXM (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spHB6JXYE6YZFZ)))
private theorem factH5W5ZAKLPOU5 : ¬(TopologyByExample.SemiregularSpace (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVX3EP7A72DFW («conditional_rule.sum-semiregular» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factDLJGJVZZD2K6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spHB6JXYE6YZFZ)) :=
  propLogicMOXRQAPASZVF _ _ _ factST2MOMIIYJXM factH5W5ZAKLPOU5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spHB6JXYE6YZFZ)) (h2 := h2))
private theorem factVDXHJ6I6T3IM : ¬(PreconnectedSpace (spHB6JXYE6YZFZ)) :=
  have _h603 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h604 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factPYJWS3OWB4WX : ¬(DiscreteTopology (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2JODTALIJVRX («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact54YTAGER4CYE : ¬(TopologyByExample.UniquelyHomogeneousSpace (spHB6JXYE6YZFZ)) :=
  propLogicLWJE4IVQAAPA _ _ _ factVDXHJ6I6T3IM factPYJWS3OWB4WX (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spHB6JXYE6YZFZ)) (h2 := h2))
private theorem fact7TNZPFNVQQQ3 : TopologyByExample.FinitelyManyOrbitsSpace (spHB6JXYE6YZFZ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factRP75FMURJGTY Shared01.fact5SD6HVQIKWQQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factZHMR4JPIRT2A : TopologyByExample.OpenOrbitsSpace (spHB6JXYE6YZFZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factG4IIN77EWU3S Shared01.factTHT3GLHV6ZFE («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact5BRYPHUFDNLV : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHB6JXYE6YZFZ)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.fact3XDCPFZ2Y5CU Shared01.factAPPI3QHSIYZY («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factSAXF2ZI5SFDF : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVUAGT3M6NNW3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact6LDOI3IGSDYS : Countable TopologyByExample.RightOrderIntegers :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXWGZ7EMFAFH6 Shared01.fact2GQJWAZSM2EO (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RightOrderIntegers)))
private theorem factJV2OEHIHS34I : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHB6JXYE6YZFZ)) :=
  propLogic32KA62QMV477 _ _ _ _ _ _ _ Shared01.factXPUREMU64WBM Shared01.factWZ2BPUSJCDT2 fact6LDOI3IGSDYS Shared01.fact2JODTALIJVRX («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factXB3ATZV63EG7 : ¬(CompletelyRegularSpace (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCCYZ2FND2LAO («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factCWCFYUYI5MZX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHB6JXYE6YZFZ)) :=
  propLogicHSOW4744KAQM _ _ factXB3ATZV63EG7 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spHB6JXYE6YZFZ)))
private theorem factB6U62YTVG5LV : ¬(T2Space (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factL3NYZXRXNYJP («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factENXNFXJROWNE : ¬(CompactSpace (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHRAXUX5YIX7D («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factPUQTCBJAT5YV : ¬(TopologicalSpace.MetrizableSpace (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOD5M4U5DSVIS («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factJWQUE4RTGKS6 : ¬(Finite (spHB6JXYE6YZFZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO7FOLWBN6ENG («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factWJJ3AGQSZYK2 : ¬(TopologyByExample.RigidSpace (sp3UKNA3SSGAEY)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factIYWGLVPZGCOI («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factRI5XGOYY25WT : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3UKNA3SSGAEY)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factNQLT7OLT2G5I («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factZEYSB3QTI5FJ : TopologyByExample.CountableHomeomorphismGroup (sp3UKNA3SSGAEY) :=
  have _h638 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h639 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factKLZ5NKU754W7 Shared01.fact2GQJWAZSM2EO factRA4F3WOSBKZM («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factRU3GWNJVF2FD : TopologyByExample.AbelianHomeomorphismGroup (sp3UKNA3SSGAEY) :=
  have _h642 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h643 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact3I7WSCRIXY7S Shared01.factWWVGM5OLRIDM factRA4F3WOSBKZM («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact7LJHW5RLBG2S : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3UKNA3SSGAEY)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factWMKASNDA4PTP («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factI4CTIZ74ZNPH : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3UKNA3SSGAEY)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact3YIV6YFKUHWB («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factJLATUGH4DKL5 : ¬(TopologyByExample.HomogeneousSpace (sp3UKNA3SSGAEY)) :=
  have _h650 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h651 : Nontrivial TopologyByExample.RightOrderIntegers := conditionG6M5C522J4GN
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.factTEDZYHMKBGX3 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factA6NELMWR345U : T0Space (sp3UKNA3SSGAEY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.factB7GT73JWASWC («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factFE2QRAUX4YC7 : ¬(T1Space (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7VT7ZTXDM3YF («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factTOSWAI6VIEQA : ¬(TopologyByExample.BihomogeneousSpace (sp3UKNA3SSGAEY)) :=
  propLogicNXLAYIACK4BU _ _ _ factA6NELMWR345U factFE2QRAUX4YC7 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3UKNA3SSGAEY)))
private theorem factR6RQJTN2EW4U : ¬(TopologyByExample.SemiregularSpace (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVX3EP7A72DFW («conditional_rule.sum-semiregular» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factVUOFHS7BEFKT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3UKNA3SSGAEY)) :=
  propLogicMOXRQAPASZVF _ _ _ factFE2QRAUX4YC7 factR6RQJTN2EW4U (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (sp3UKNA3SSGAEY)) (h2 := h2))
private theorem fact5NS2UOR57NCF : ¬(PreconnectedSpace (sp3UKNA3SSGAEY)) :=
  have _h665 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h666 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factAARLYC6EBKPZ : ¬(DiscreteTopology (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2JODTALIJVRX («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factOPJVY2KQ3MPG : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3UKNA3SSGAEY)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact5NS2UOR57NCF factAARLYC6EBKPZ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3UKNA3SSGAEY)) (h2 := h2))
private theorem factF5FUVVMKLSCB : TopologyByExample.FinitelyManyOrbitsSpace (sp3UKNA3SSGAEY) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factOLGLR5ZMB4EB Shared01.fact5SD6HVQIKWQQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factU5Q5EV3VACID : TopologyByExample.OpenOrbitsSpace (sp3UKNA3SSGAEY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIQA5ETZ4WE6D Shared01.factTHT3GLHV6ZFE («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact6WAXJEO77Y42 : TopologyByExample.HomeomorphismFixedPointProperty (sp3UKNA3SSGAEY) :=
  have _h676 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h677 : Nonempty TopologyByExample.RightOrderIntegers := conditionRY3IVCQJFL3C
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN factRA4F3WOSBKZM («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factNKYCSY3NEXJ7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVUAGT3M6NNW3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact44WP4JH4IVFH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3UKNA3SSGAEY)) :=
  propLogicKNQCX7CQS3S3 _ _ _ _ _ _ _ Shared01.factOKPNDP4FG3A3 Shared01.factWZ2BPUSJCDT2 fact6LDOI3IGSDYS Shared01.fact2JODTALIJVRX («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factCGAIYMBYKTYH : ¬(CompletelyRegularSpace (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCCYZ2FND2LAO («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factEUGHOX67G3WZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3UKNA3SSGAEY)) :=
  propLogicHSOW4744KAQM _ _ factCGAIYMBYKTYH (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3UKNA3SSGAEY)))
private theorem fact6SBUK4MMM7UD : ¬(T2Space (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factL3NYZXRXNYJP («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact7LWNJW3NUTYZ : ¬(CompactSpace (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHRAXUX5YIX7D («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factGHRX4SI4KJDI : ¬(TopologicalSpace.MetrizableSpace (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOD5M4U5DSVIS («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem factSZ6AJHYGP5TS : ¬(Finite (sp3UKNA3SSGAEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO7FOLWBN6ENG («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVQYQH7X4AZPL : ¬(TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) := by
  have h696 : (((TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) → (TopologyByExample.RigidSpace Unit)))
  have h695 : ¬(TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (spJAFFWQPV66ZP)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RigidSpace Unit) Shared01.factHIYB4DB4QATG h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEYIG3FCT6DYE : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) := by
  have h698 : (((TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h697 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup (spJAFFWQPV66ZP)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.FiniteHomeomorphismGroup Unit) Shared01.factXCMQPJG3UOEC h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factO64AIXWR64BE : ¬(TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) := by
  have h700 : (((TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h699 : ¬(TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) := propLogicNACS6WE5I6RT (TopologyByExample.CountableHomeomorphismGroup (spJAFFWQPV66ZP)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CountableHomeomorphismGroup Unit) Shared01.fact6MRFNYI7H55C h700
  exact h699
private theorem factFTFBEVDDLF3C : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYXTIN3SHCX6C : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h702 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3FRF7STJSEAN : TopologyByExample.AbelianHomeomorphismGroup (spJAFFWQPV66ZP) := by
  have h703 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h704 : Nonempty Unit := condition5OMHYXXV3FMG
  have h705 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spJAFFWQPV66ZP)))) := by
    clear * - h703 h704
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h703
    let : Nonempty Unit := h704
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spJAFFWQPV66ZP))))
  have h701 : TopologyByExample.AbelianHomeomorphismGroup (spJAFFWQPV66ZP) := propLogicJGQTOUFGTFC2 (TopologyByExample.AbelianHomeomorphismGroup (spJAFFWQPV66ZP)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact56263QZYBQ4A Shared01.fact6BSCJ45W2TYO Shared01.fact3I7WSCRIXY7S factFTFBEVDDLF3C h705
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQAUAL6GXB6XA : TopologyByExample.TorsionHomeomorphismGroup (spJAFFWQPV66ZP) := by
  have h707 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h708 : Nonempty Unit := condition5OMHYXXV3FMG
  have h709 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spJAFFWQPV66ZP)))) := by
    clear * - h707 h708
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h707
    let : Nonempty Unit := h708
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spJAFFWQPV66ZP))))
  have h706 : TopologyByExample.TorsionHomeomorphismGroup (spJAFFWQPV66ZP) := propLogicGBWBT2LMWUJE (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup (spJAFFWQPV66ZP)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared01.fact56263QZYBQ4A Shared01.factHSPJ4BAL3LCY Shared01.factYWKN43VUY37S factFTFBEVDDLF3C h709
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ6OHKOFYGZDQ : TopologyByExample.CompactOpenHomeoGroup (spJAFFWQPV66ZP) := by
  have h711 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h712 : Nonempty Unit := condition5OMHYXXV3FMG
  have h713 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (spJAFFWQPV66ZP)))) := by
    clear * - h711 h712
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h711
    let : Nonempty Unit := h712
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (spJAFFWQPV66ZP))))
  have h710 : TopologyByExample.CompactOpenHomeoGroup (spJAFFWQPV66ZP) := propLogicJGQTOUFGTFC2 (TopologyByExample.CompactOpenHomeoGroup (spJAFFWQPV66ZP)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact56263QZYBQ4A Shared01.factDDOSPPBUBF6Q Shared01.fact6KX7BNVQRFFG factFTFBEVDDLF3C h713
  exact h710
private theorem factZTNC3IPY7U2E : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDTJJAJQSQG6O : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h716 : (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.totally-disconnected-implies-punctiform» (X := X) : TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h715 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicBTI3WTX5LYSO (TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factZTNC3IPY7U2E h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJYGDLL6S555U : ¬(TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h717 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h718 : Nonempty Unit := condition5OMHYXXV3FMG
  have h719 : (((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h717 h718
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h717
    let : Nonempty Unit := h718
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) → (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h714 : ¬(TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) := propLogicYKPW44Q5KJOU (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) (LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TotallyDisconnectedSpace Unit) factDTJJAJQSQG6O Shared01.fact6RO6MRN2JPXT h719
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY6C7A23U4QNE : ¬(TopologyByExample.BihomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h721 : (TopologyByExample.BihomogeneousSpace (spJAFFWQPV66ZP)) → (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) := by
    clear * -
    let X : Type _ := spJAFFWQPV66ZP
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spJAFFWQPV66ZP) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP))
  have h720 : ¬(TopologyByExample.BihomogeneousSpace (spJAFFWQPV66ZP)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spJAFFWQPV66ZP)) (TopologyByExample.HomogeneousSpace (spJAFFWQPV66ZP)) factJYGDLL6S555U h721
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factATTHVD7RBDS7 : ¬(T2Space (spJAFFWQPV66ZP)) := by
  have h724 : ((T2Space (spJAFFWQPV66ZP)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spJAFFWQPV66ZP)) ↔ (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T2Space Unit))
  have h723 : ¬(T2Space (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (T2Space (spJAFFWQPV66ZP)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space Unit) Shared01.factDASTZEBT2F6N h724
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHI7R737HSM2G : ¬(PreirreducibleSpace (spJAFFWQPV66ZP)) := by
  have h726 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h727 : Nonempty Unit := condition5OMHYXXV3FMG
  have h728 : (((PreirreducibleSpace (spJAFFWQPV66ZP)) → False)) := by
    clear * - h726 h727
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h726
    let : Nonempty Unit := h727
    exact («conditional_rule.sum-not-hyperconnected» (X := X) (Y := Y) : ((PreirreducibleSpace (spJAFFWQPV66ZP)) → False))
  have h725 : ¬(PreirreducibleSpace (spJAFFWQPV66ZP)) := propLogicR6E4PL2BOPDS (PreirreducibleSpace (spJAFFWQPV66ZP)) h728
  exact h725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZBE5ODERE56A : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h729 : (TopologyByExample.StronglyTwoHomogeneousSpace (spJAFFWQPV66ZP)) → (¬(T2Space (spJAFFWQPV66ZP))) → (PreirreducibleSpace (spJAFFWQPV66ZP)) := by
    clear * -
    let X : Type _ := spJAFFWQPV66ZP
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spJAFFWQPV66ZP) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spJAFFWQPV66ZP))
  have h722 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJAFFWQPV66ZP)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spJAFFWQPV66ZP)) (TopologyByExample.StronglyTwoHomogeneousSpace (spJAFFWQPV66ZP)) (T2Space (spJAFFWQPV66ZP)) factATTHVD7RBDS7 factHI7R737HSM2G h729
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPISF4TTSGTCW : ¬(PreconnectedSpace (spJAFFWQPV66ZP)) := by
  have h732 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h733 : Nonempty Unit := condition5OMHYXXV3FMG
  have h734 : (((PreconnectedSpace (spJAFFWQPV66ZP)) → False)) := by
    clear * - h732 h733
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h732
    let : Nonempty Unit := h733
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spJAFFWQPV66ZP)) → False))
  have h731 : ¬(PreconnectedSpace (spJAFFWQPV66ZP)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spJAFFWQPV66ZP)) h734
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYFTVL5E7EPRO : ¬(DiscreteTopology (spJAFFWQPV66ZP)) := by
  have h736 : ((DiscreteTopology (spJAFFWQPV66ZP)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spJAFFWQPV66ZP)) ↔ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (DiscreteTopology Unit))
  have h735 : ¬(DiscreteTopology (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (DiscreteTopology (spJAFFWQPV66ZP)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) Shared01.fact2P7R3HESZ2CF h736
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX65JCBWBT7PJ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h737 : (TopologyByExample.UniquelyHomogeneousSpace (spJAFFWQPV66ZP)) → (¬(PreconnectedSpace (spJAFFWQPV66ZP))) → (DiscreteTopology (spJAFFWQPV66ZP)) := by
    clear * -
    let X : Type _ := spJAFFWQPV66ZP
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spJAFFWQPV66ZP) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spJAFFWQPV66ZP))
  have h730 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJAFFWQPV66ZP)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spJAFFWQPV66ZP)) (DiscreteTopology (spJAFFWQPV66ZP)) (TopologyByExample.UniquelyHomogeneousSpace (spJAFFWQPV66ZP)) factPISF4TTSGTCW factYFTVL5E7EPRO h737
  exact h730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUFRWQQC6E6MY : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJAFFWQPV66ZP)) := by
  have h739 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h740 : Nonempty Unit := condition5OMHYXXV3FMG
  have h741 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spJAFFWQPV66ZP)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * - h739 h740
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h739
    let : Nonempty Unit := h740
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spJAFFWQPV66ZP)) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h738 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJAFFWQPV66ZP)) := propLogic2I2UEC7WLPYO (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (spJAFFWQPV66ZP)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.fact56263QZYBQ4A factFTFBEVDDLF3C Shared01.fact76YJLLETEPHO h741
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUDTJABSA3ABR : TopologyByExample.OpenOrbitsSpace (spJAFFWQPV66ZP) := by
  have h743 : ((TopologyByExample.OpenOrbitsSpace (spJAFFWQPV66ZP)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spJAFFWQPV66ZP)) ↔ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h742 : TopologyByExample.OpenOrbitsSpace (spJAFFWQPV66ZP) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (spJAFFWQPV66ZP)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.OpenOrbitsSpace Unit) Shared01.factNCYQ6VEC3MDJ Shared01.factIQA5ETZ4WE6D h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFCA3DPMYOC72 : TopologyByExample.HomeomorphismFixedPointProperty (spJAFFWQPV66ZP) := by
  have h745 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  have h746 : Nonempty Unit := condition5OMHYXXV3FMG
  have h747 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spJAFFWQPV66ZP)))) := by
    clear * - h745 h746
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h745
    let : Nonempty Unit := h746
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spJAFFWQPV66ZP))))
  have h744 : TopologyByExample.HomeomorphismFixedPointProperty (spJAFFWQPV66ZP) := propLogicGY2CZYN4FBJT (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.HomeomorphismFixedPointProperty (spJAFFWQPV66ZP)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN factFTFBEVDDLF3C h747
  exact h744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5OYF64ULJGKI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h749 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spJAFFWQPV66ZP)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spJAFFWQPV66ZP)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h748 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace (spJAFFWQPV66ZP)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) Shared01.factYZRSGHNWLKWM h749
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factER3WAQMPAXKT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) := by
  have h751 : (((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) → (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) → (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h750 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) := propLogicFKMO4B3AQ6YO (Countable TopologyByExample.Spaces.Incidence.Periodic.Y) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (spJAFFWQPV66ZP)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (DiscreteTopology Unit) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology Unit) Shared01.factLP4GSNQSHKC4 Shared01.factOKPNDP4FG3A3 Shared01.fact2MUBQA6TFYGG Shared01.fact2P7R3HESZ2CF h751
  exact h750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKBOQNOFNYBR4 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := by
  have h756 : (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.second-countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h755 : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := propLogicOVQ5B3QYRHE2 (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factLP4GSNQSHKC4 h756
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF5LFMAKHZSP4 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h758 : (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1
    let : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    exact («conditional_rule.realcompact-implies-hausdorff» (X := X) : T2Space TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h757 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicHSOW4744KAQM (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factDASTZEBT2F6N h758
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFWXM3QLJ6NIJ : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
  have h759 : (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) → (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    intro h1 h2 h3
    let : CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h1
    let : T0Space TopologyByExample.Spaces.Incidence.Periodic.Y := h2
    let : LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y := h3
    exact («conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := X) : TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y)
  have h754 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) := propLogicDJLSPIFNL3YJ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (LindelofSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologyByExample.RealcompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factD5Y2DS2KEIYQ factKBOQNOFNYBR4 factF5LFMAKHZSP4 h759
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWTWFA3MJ2HKG : ¬(CompletelyRegularSpace (spJAFFWQPV66ZP)) := by
  have h760 : ((CompletelyRegularSpace (spJAFFWQPV66ZP)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spJAFFWQPV66ZP)) ↔ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompletelyRegularSpace Unit))
  have h753 : ¬(CompletelyRegularSpace (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (CompletelyRegularSpace (spJAFFWQPV66ZP)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompletelyRegularSpace Unit) factFWXM3QLJ6NIJ h760
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHXTWDMJB2WVY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJAFFWQPV66ZP)) := by
  have h761 : (TopologyByExample.AdmitsTopologicalGroupStructure (spJAFFWQPV66ZP)) → (CompletelyRegularSpace (spJAFFWQPV66ZP)) := by
    clear * -
    let X : Type _ := spJAFFWQPV66ZP
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spJAFFWQPV66ZP) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spJAFFWQPV66ZP))
  have h752 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJAFFWQPV66ZP)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spJAFFWQPV66ZP)) (CompletelyRegularSpace (spJAFFWQPV66ZP)) factWTWFA3MJ2HKG h761
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR2DW6KHMEMQG : T1Space (spJAFFWQPV66ZP) := by
  have h763 : ((T1Space (spJAFFWQPV66ZP)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spJAFFWQPV66ZP)) ↔ (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T1Space Unit))
  have h762 : T1Space (spJAFFWQPV66ZP) := propLogicEZ2KJRZJYXM4 (T1Space (spJAFFWQPV66ZP)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T1Space Unit) Shared01.factMG2GZLBENSWA Shared01.factGXCD5IOTW6PQ h763
  exact h762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDBHHTDVPKNCU : ¬(CompactSpace (spJAFFWQPV66ZP)) := by
  have h765 : ((CompactSpace (spJAFFWQPV66ZP)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spJAFFWQPV66ZP)) ↔ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (CompactSpace Unit))
  have h764 : ¬(CompactSpace (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (CompactSpace (spJAFFWQPV66ZP)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (CompactSpace Unit) Shared01.factLTAGBHTKUEOV h765
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKI2YEXGTHPKT : ¬(TopologicalSpace.MetrizableSpace (spJAFFWQPV66ZP)) := by
  have h767 : ((TopologicalSpace.MetrizableSpace (spJAFFWQPV66ZP)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spJAFFWQPV66ZP)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h766 : ¬(TopologicalSpace.MetrizableSpace (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (TopologicalSpace.MetrizableSpace (spJAFFWQPV66ZP)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.Y) (TopologicalSpace.MetrizableSpace Unit) Shared01.factDKS7NG42Q6NL h767
  exact h766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCXCUPQ54ZNXW : ¬(Finite (spJAFFWQPV66ZP)) := by
  have h769 : ((Finite (spJAFFWQPV66ZP)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spJAFFWQPV66ZP)) ↔ (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (Finite Unit))
  have h768 : ¬(Finite (spJAFFWQPV66ZP)) := propLogic6X4LPGK4BAIJ (Finite (spJAFFWQPV66ZP)) (Finite TopologyByExample.Spaces.Incidence.Periodic.Y) (Finite Unit) Shared01.factBR3KXDTNNW6T h769
  exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK6WKNFK53AEJ : T0Space (spJAFFWQPV66ZP) := by
  have h771 : ((T0Space (spJAFFWQPV66ZP)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spJAFFWQPV66ZP)) ↔ (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) ∧ (T0Space Unit))
  have h770 : T0Space (spJAFFWQPV66ZP) := propLogicEZ2KJRZJYXM4 (T0Space (spJAFFWQPV66ZP)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.Y) (T0Space Unit) Shared01.factD5Y2DS2KEIYQ Shared01.fact4D5NKS2MQEVE h771
  exact h770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6F2DNH2TV7NA : ¬(TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) := by
  have h773 : (((TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.RigidSpace Unit)))
  have h772 : ¬(TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (spUN3QGJ3OFDTP)) (TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.RigidSpace Unit) Shared01.factI2KY4QA65TGZ h773
  exact h772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX4UV3E4O622I : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) := by
  have h775 : (((TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h774 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup (spUN3QGJ3OFDTP)) (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.FiniteHomeomorphismGroup Unit) Shared01.factJXPBMY2KWDQR h775
  exact h774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGT6BAREWS7I5 : ¬(TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) := by
  have h777 : (((TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h776 : ¬(TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) := propLogicNACS6WE5I6RT (TopologyByExample.CountableHomeomorphismGroup (spUN3QGJ3OFDTP)) (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.CountableHomeomorphismGroup Unit) Shared01.factZNP2IBMNBKNH h777
  exact h776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMWN5UJFW7M5Y : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) := by
  have h779 : (((TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h778 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) := propLogicNACS6WE5I6RT (TopologyByExample.AbelianHomeomorphismGroup (spUN3QGJ3OFDTP)) (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.AbelianHomeomorphismGroup Unit) Shared01.factL6KVHVO2EGHX h779
  exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQKDIIFNL63N5 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h784 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h783 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicBJIOELIN6UBV (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.factIIB4AQ7RBGO6 Shared01.factJEE7MVX2YQSP Shared01.factDQHAAO4KT5NT Shared01.factVOK4WW6H24IE h784
  exact h783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLXQUWJLVNCVX : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h785 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h782 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic7P4VMALEVM6E (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.factB7FJ26B5GT35 factQKDIIFNL63N5 h785
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDFW2OCUA7Z3I : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h786 : (((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y)))
  have h781 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogicJZ4QQWTL2QRT (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) factLXQUWJLVNCVX factFTFBEVDDLF3C h786
  exact h781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBHF7ZIELACHV : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h788 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := conditionYXTIN3SHCX6C
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y := h788
  have h787 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := inferInstance
  exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCAQUSZZKRWG7 : TopologyByExample.TorsionHomeomorphismGroup (spUN3QGJ3OFDTP) := by
  have h789 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h790 : Nonempty Unit := condition5OMHYXXV3FMG
  have h791 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spUN3QGJ3OFDTP)))) := by
    clear * - h789 h790
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h789
    let : Nonempty Unit := h790
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spUN3QGJ3OFDTP))))
  have h780 : TopologyByExample.TorsionHomeomorphismGroup (spUN3QGJ3OFDTP) := propLogicGBWBT2LMWUJE (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.TorsionHomeomorphismGroup (spUN3QGJ3OFDTP)) (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared01.fact56263QZYBQ4A Shared01.factWOTL4KAB2VOR Shared01.factYWKN43VUY37S factDFW2OCUA7Z3I h791
  exact h780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factO25GEB6SCVEA : TopologyByExample.CompactOpenHomeoGroup (spUN3QGJ3OFDTP) := by
  have h793 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h794 : Nonempty Unit := condition5OMHYXXV3FMG
  have h795 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.CompactOpenHomeoGroup (spUN3QGJ3OFDTP)))) := by
    clear * - h793 h794
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h793
    let : Nonempty Unit := h794
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.CompactOpenHomeoGroup (spUN3QGJ3OFDTP))))
  have h792 : TopologyByExample.CompactOpenHomeoGroup (spUN3QGJ3OFDTP) := propLogicJGQTOUFGTFC2 (TopologyByExample.CompactOpenHomeoGroup (spUN3QGJ3OFDTP)) (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) Shared01.fact56263QZYBQ4A Shared01.factIOF4YU4KCPCF Shared01.fact6KX7BNVQRFFG factDFW2OCUA7Z3I h795
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG2X5UGBQ7ESD : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h800 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h799 : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic2ONNXVYZFURY (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.factB7FJ26B5GT35 h800
  exact h799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGJVDK2EGACZR : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h801 : (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h798 : ¬(TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogicHXGCY2TARWSJ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (LocallyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) factG2X5UGBQ7ESD Shared01.factRHSTYAX2KI6Y h801
  exact h798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNAWVWQQBCPGA : ¬(TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := by
  have h802 : ((TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h797 : ¬(TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) := propLogic6X4LPGK4BAIJ (TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y) factGJVDK2EGACZR h802
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA776RCKQK754 : ¬(TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h803 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h804 : Nonempty Unit := condition5OMHYXXV3FMG
  have h805 : (((LocallyCompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (LocallyCompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))))) := by
    clear * - h803 h804
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h803
    let : Nonempty Unit := h804
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (LocallyCompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) → (TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))))
  have h796 : ¬(TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) := propLogicYKPW44Q5KJOU (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) (LocallyCompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TotallyDisconnectedSpace Unit) factNAWVWQQBCPGA Shared01.fact6RO6MRN2JPXT h805
  exact h796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLD7KG42QPWEU : ¬(TopologyByExample.BihomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h807 : (TopologyByExample.BihomogeneousSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) := by
    clear * -
    let X : Type _ := spUN3QGJ3OFDTP
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spUN3QGJ3OFDTP) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP))
  have h806 : ¬(TopologyByExample.BihomogeneousSpace (spUN3QGJ3OFDTP)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spUN3QGJ3OFDTP)) (TopologyByExample.HomogeneousSpace (spUN3QGJ3OFDTP)) factA776RCKQK754 h807
  exact h806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK4ZOIYAEXTX7 : ¬(T2Space (spUN3QGJ3OFDTP)) := by
  have h810 : ((T2Space (spUN3QGJ3OFDTP)) ↔ (T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spUN3QGJ3OFDTP)) ↔ (T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T2Space Unit))
  have h809 : ¬(T2Space (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (T2Space (spUN3QGJ3OFDTP)) (T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T2Space Unit) Shared01.factCJA3CNOSRGXH h810
  exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHQRTLPJRQRS5 : ¬(PreirreducibleSpace (spUN3QGJ3OFDTP)) := by
  have h812 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h813 : Nonempty Unit := condition5OMHYXXV3FMG
  have h814 : (((PreirreducibleSpace (spUN3QGJ3OFDTP)) → False)) := by
    clear * - h812 h813
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h812
    let : Nonempty Unit := h813
    exact («conditional_rule.sum-not-hyperconnected» (X := X) (Y := Y) : ((PreirreducibleSpace (spUN3QGJ3OFDTP)) → False))
  have h811 : ¬(PreirreducibleSpace (spUN3QGJ3OFDTP)) := propLogicR6E4PL2BOPDS (PreirreducibleSpace (spUN3QGJ3OFDTP)) h814
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBRPLOAORSJ7J : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h815 : (TopologyByExample.StronglyTwoHomogeneousSpace (spUN3QGJ3OFDTP)) → (¬(T2Space (spUN3QGJ3OFDTP))) → (PreirreducibleSpace (spUN3QGJ3OFDTP)) := by
    clear * -
    let X : Type _ := spUN3QGJ3OFDTP
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spUN3QGJ3OFDTP) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spUN3QGJ3OFDTP))
  have h808 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUN3QGJ3OFDTP)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spUN3QGJ3OFDTP)) (TopologyByExample.StronglyTwoHomogeneousSpace (spUN3QGJ3OFDTP)) (T2Space (spUN3QGJ3OFDTP)) factK4ZOIYAEXTX7 factHQRTLPJRQRS5 h815
  exact h808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIQKHNOPKCMDT : ¬(PreconnectedSpace (spUN3QGJ3OFDTP)) := by
  have h818 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h819 : Nonempty Unit := condition5OMHYXXV3FMG
  have h820 : (((PreconnectedSpace (spUN3QGJ3OFDTP)) → False)) := by
    clear * - h818 h819
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h818
    let : Nonempty Unit := h819
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spUN3QGJ3OFDTP)) → False))
  have h817 : ¬(PreconnectedSpace (spUN3QGJ3OFDTP)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spUN3QGJ3OFDTP)) h820
  exact h817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPVQVS7DMCOTA : ¬(DiscreteTopology (spUN3QGJ3OFDTP)) := by
  have h822 : ((DiscreteTopology (spUN3QGJ3OFDTP)) ↔ (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spUN3QGJ3OFDTP)) ↔ (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (DiscreteTopology Unit))
  have h821 : ¬(DiscreteTopology (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (DiscreteTopology (spUN3QGJ3OFDTP)) (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (DiscreteTopology Unit) Shared01.fact4LWH42LB5SQL h822
  exact h821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR2X33ARCDNCI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h823 : (TopologyByExample.UniquelyHomogeneousSpace (spUN3QGJ3OFDTP)) → (¬(PreconnectedSpace (spUN3QGJ3OFDTP))) → (DiscreteTopology (spUN3QGJ3OFDTP)) := by
    clear * -
    let X : Type _ := spUN3QGJ3OFDTP
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spUN3QGJ3OFDTP) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spUN3QGJ3OFDTP))
  have h816 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUN3QGJ3OFDTP)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spUN3QGJ3OFDTP)) (DiscreteTopology (spUN3QGJ3OFDTP)) (TopologyByExample.UniquelyHomogeneousSpace (spUN3QGJ3OFDTP)) factIQKHNOPKCMDT factPVQVS7DMCOTA h823
  exact h816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74S6LEZ7AAFP : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spUN3QGJ3OFDTP)) := by
  have h825 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h826 : Nonempty Unit := condition5OMHYXXV3FMG
  have h827 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))))) := by
    clear * - h825 h826
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h825
    let : Nonempty Unit := h826
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spUN3QGJ3OFDTP)) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))))
  have h824 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spUN3QGJ3OFDTP)) := propLogic2I2UEC7WLPYO (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (spUN3QGJ3OFDTP)) (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) Shared01.fact56263QZYBQ4A factDFW2OCUA7Z3I Shared01.factBUFAJEPDVRM6 h827
  exact h824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5TKGU52P6P64 : TopologyByExample.OpenOrbitsSpace (spUN3QGJ3OFDTP) := by
  have h829 : ((TopologyByExample.OpenOrbitsSpace (spUN3QGJ3OFDTP)) ↔ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spUN3QGJ3OFDTP)) ↔ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h828 : TopologyByExample.OpenOrbitsSpace (spUN3QGJ3OFDTP) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (spUN3QGJ3OFDTP)) (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.OpenOrbitsSpace Unit) Shared01.factNYEA4OZFVBWO Shared01.factIQA5ETZ4WE6D h829
  exact h828
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJNI6IX5BQKVF : TopologyByExample.HomeomorphismFixedPointProperty (spUN3QGJ3OFDTP) := by
  have h831 : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := conditionBHF7ZIELACHV
  have h832 : Nonempty Unit := condition5OMHYXXV3FMG
  have h833 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spUN3QGJ3OFDTP)))) := by
    clear * - h831 h832
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    let : Nonempty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := h831
    let : Nonempty Unit := h832
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spUN3QGJ3OFDTP))))
  have h830 : TopologyByExample.HomeomorphismFixedPointProperty (spUN3QGJ3OFDTP) := propLogicGY2CZYN4FBJT (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.HomeomorphismFixedPointProperty (spUN3QGJ3OFDTP)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN factDFW2OCUA7Z3I h833
  exact h830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEV33N2LOGPPI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h835 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spUN3QGJ3OFDTP)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spUN3QGJ3OFDTP)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h834 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace (spUN3QGJ3OFDTP)) (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) Shared01.factHVWHC4L2B3VL h835
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOTGC3WQDJFWV : SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
  have h838 : ((SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.Y
    exact («conditional_rule.sum-second-countable» (X := X) (Y := Y) : (SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ↔ (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y))
  have h837 : SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) := propLogicEZ2KJRZJYXM4 (SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y) Shared01.factPUWLMJJRPD5Q Shared01.factLP4GSNQSHKC4 h838
  exact h837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWRJGZBIH7H2C : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) := by
  have h839 : (((SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) → (Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) → (Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)))) ∧ ((SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h836 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) := propLogicFKMO4B3AQ6YO (Countable ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (spUN3QGJ3OFDTP)) (DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (DiscreteTopology Unit) (SecondCountableTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (SecondCountableTopology Unit) factOTGC3WQDJFWV Shared01.factOKPNDP4FG3A3 Shared01.factFUAMKTCQBH5E Shared01.fact4LWH42LB5SQL h839
  exact h836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7LBRX3EH2E3S : ¬(CompletelyRegularSpace (spUN3QGJ3OFDTP)) := by
  have h842 : ((CompletelyRegularSpace (spUN3QGJ3OFDTP)) ↔ (CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spUN3QGJ3OFDTP)) ↔ (CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (CompletelyRegularSpace Unit))
  have h841 : ¬(CompletelyRegularSpace (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (CompletelyRegularSpace (spUN3QGJ3OFDTP)) (CompletelyRegularSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (CompletelyRegularSpace Unit) Shared01.factMOUEHFW7UKLN h842
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7QYADWWYXGRI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUN3QGJ3OFDTP)) := by
  have h843 : (TopologyByExample.AdmitsTopologicalGroupStructure (spUN3QGJ3OFDTP)) → (CompletelyRegularSpace (spUN3QGJ3OFDTP)) := by
    clear * -
    let X : Type _ := spUN3QGJ3OFDTP
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spUN3QGJ3OFDTP) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spUN3QGJ3OFDTP))
  have h840 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUN3QGJ3OFDTP)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spUN3QGJ3OFDTP)) (CompletelyRegularSpace (spUN3QGJ3OFDTP)) fact7LBRX3EH2E3S h843
  exact h840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKIWY45ISMS7P : T1Space (spUN3QGJ3OFDTP) := by
  have h845 : ((T1Space (spUN3QGJ3OFDTP)) ↔ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spUN3QGJ3OFDTP)) ↔ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T1Space Unit))
  have h844 : T1Space (spUN3QGJ3OFDTP) := propLogicEZ2KJRZJYXM4 (T1Space (spUN3QGJ3OFDTP)) (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T1Space Unit) Shared01.factN3Q2TF2I57VD Shared01.factGXCD5IOTW6PQ h845
  exact h844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLOYYR7QL6AXI : ¬(CompactSpace (spUN3QGJ3OFDTP)) := by
  have h847 : ((CompactSpace (spUN3QGJ3OFDTP)) ↔ (CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spUN3QGJ3OFDTP)) ↔ (CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (CompactSpace Unit))
  have h846 : ¬(CompactSpace (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (CompactSpace (spUN3QGJ3OFDTP)) (CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (CompactSpace Unit) Shared01.factCFYFUCU4DNPT h847
  exact h846
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIELVTN6D5IML : ¬(TopologicalSpace.MetrizableSpace (spUN3QGJ3OFDTP)) := by
  have h849 : ((TopologicalSpace.MetrizableSpace (spUN3QGJ3OFDTP)) ↔ (TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spUN3QGJ3OFDTP)) ↔ (TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h848 : ¬(TopologicalSpace.MetrizableSpace (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (TopologicalSpace.MetrizableSpace (spUN3QGJ3OFDTP)) (TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (TopologicalSpace.MetrizableSpace Unit) Shared01.factV5T5XNXJ7KB3 h849
  exact h848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTV5NJZQF7QVO : ¬(Finite (spUN3QGJ3OFDTP)) := by
  have h851 : ((Finite (spUN3QGJ3OFDTP)) ↔ (Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spUN3QGJ3OFDTP)) ↔ (Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (Finite Unit))
  have h850 : ¬(Finite (spUN3QGJ3OFDTP)) := propLogic6X4LPGK4BAIJ (Finite (spUN3QGJ3OFDTP)) (Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (Finite Unit) Shared01.factNUV6Q7SECCAW h851
  exact h850
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHXD5BARBNAXR : T0Space (spUN3QGJ3OFDTP) := by
  have h853 : ((T0Space (spUN3QGJ3OFDTP)) ↔ (T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spUN3QGJ3OFDTP)) ↔ (T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) ∧ (T0Space Unit))
  have h852 : T0Space (spUN3QGJ3OFDTP) := propLogicEZ2KJRZJYXM4 (T0Space (spUN3QGJ3OFDTP)) (T0Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y))) (T0Space Unit) Shared01.factJHR5EOMBKP4S Shared01.fact4D5NKS2MQEVE h853
  exact h852
-- 00000100001010000011000: open-extension(real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ)))) := ⟨factEPFONRIG252U, factQBG6DKM5Q4C5, factAZTFLOTDWZL5, factDUFKIFH7EYMG, fact4D2ERDX35HUA, factY5EARUQDQPKW, factLZ5NNPH3EAR7, factNSTJJEX76MSA, factFAY7Y4TR2Y3M, factQWN26ZUO3CV6, fact4MSJXUQB6REJ, factA7UZRBDOS76C, factZRM73JGRNHBH, factZFQUDKL6SIVS, factFRVLOAREIDGF, factNC3FWAIBFYZI, factHW3P623445ZQ, factHZQIJHDFUUOA, factYPHYRD4F6QJT, factYFAVXPOYSDBT, fact5Q637KEWZGGF, factS4B2XQKMYOVP, factIGTJJU6ARHFE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.OpenExtension (ℝ)) = (fun i ↦ (791584 : Nat).testBit i.val) :=
  Core.mk_realises 791584 (dec_false factEPFONRIG252U) (dec_false factQBG6DKM5Q4C5) (dec_false factAZTFLOTDWZL5) (dec_false factDUFKIFH7EYMG) (dec_false fact4D2ERDX35HUA) (dec_true factY5EARUQDQPKW) (dec_false factLZ5NNPH3EAR7) (dec_false factNSTJJEX76MSA) (dec_false factFAY7Y4TR2Y3M) (dec_false factQWN26ZUO3CV6) (dec_true fact4MSJXUQB6REJ) (dec_false factA7UZRBDOS76C) (dec_true factZRM73JGRNHBH) (dec_false factZFQUDKL6SIVS) (dec_false factFRVLOAREIDGF) (dec_false factNC3FWAIBFYZI) (dec_false factHW3P623445ZQ) (dec_false factHZQIJHDFUUOA) (dec_true factYPHYRD4F6QJT) (dec_true factYFAVXPOYSDBT) (dec_false fact5Q637KEWZGGF) (dec_false factS4B2XQKMYOVP) (dec_false factIGTJJU6ARHFE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ)), inferInstance, factBBKABESZOMOO, realises12⟩
-- 00000111101101111101100: real-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.RigidSpace ℝ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℝ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℝ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℝ) ∧ (TopologyByExample.HomogeneousSpace ℝ) ∧ (TopologyByExample.BihomogeneousSpace ℝ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℝ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℝ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℝ) ∧ (TopologyByExample.OpenOrbitsSpace ℝ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℝ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℝ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℝ) ∧ (T1Space ℝ) ∧ (T2Space ℝ) ∧ (¬(CompactSpace ℝ)) ∧ (PreconnectedSpace ℝ) ∧ (TopologicalSpace.MetrizableSpace ℝ) ∧ (¬(DiscreteTopology ℝ)) ∧ (¬(Finite ℝ)) := ⟨Shared01.fact35ERTFUR3A7U, Shared01.factDFQWE6BEEUNS, Shared01.factNBOD5V3M76RA, Shared01.factJ2ITZT25VVIK, Shared01.factQWG33HFA5PGD, Shared01.factGRM6OWOKXTJR, fact2DAQQPSB2EQA, Shared01.factMZ2LXXFHRAEG, factO372ZJQTQIPX, factLGWH33OBUU33, Shared01.factYLQKHMK7F6J3, Shared01.fact7XPW3ZPNTAOP, Shared01.fact4ZITIS3LSJUD, Shared01.factIFUZKMYVQ2NW, Shared01.factQAHQQ64WXGSH, Shared01.factUYZNWAUJWACQ, Shared01.factX7E4JT5B7UY7, Shared01.factL2R2SRW6CPR6, Shared01.factORBRTPO755C3, Shared01.factGL3NJRTX2I7V, Shared01.factJBDAY6ADIMF2, Shared01.factYQUULD2MIZOO, Shared01.factEHXG6KG7HX76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (ℝ) = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  Core.mk_realises 1830368 (dec_false Shared01.fact35ERTFUR3A7U) (dec_false Shared01.factDFQWE6BEEUNS) (dec_false Shared01.factNBOD5V3M76RA) (dec_false Shared01.factJ2ITZT25VVIK) (dec_false Shared01.factQWG33HFA5PGD) (dec_true Shared01.factGRM6OWOKXTJR) (dec_true fact2DAQQPSB2EQA) (dec_true Shared01.factMZ2LXXFHRAEG) (dec_true factO372ZJQTQIPX) (dec_false factLGWH33OBUU33) (dec_true Shared01.factYLQKHMK7F6J3) (dec_true Shared01.fact7XPW3ZPNTAOP) (dec_false Shared01.fact4ZITIS3LSJUD) (dec_true Shared01.factIFUZKMYVQ2NW) (dec_true Shared01.factQAHQQ64WXGSH) (dec_true Shared01.factUYZNWAUJWACQ) (dec_true Shared01.factX7E4JT5B7UY7) (dec_true Shared01.factL2R2SRW6CPR6) (dec_false Shared01.factORBRTPO755C3) (dec_true Shared01.factGL3NJRTX2I7V) (dec_true Shared01.factJBDAY6ADIMF2) (dec_false Shared01.factYQUULD2MIZOO) (dec_false Shared01.factEHXG6KG7HX76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1830368 : Nat).testBit i.val) :=
  ⟨(ℝ), inferInstance, Shared01.factN6XS3NTYFNIT, realises27⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨factA52MWCRK26XW, factYBXCVSGGNX3C, factS2LK4Y4S4NI3, fact6XUVVHDGOLYO, factHBJ2BZ4ODIIT, factGJTOPBEUQFQ3, factPYZ32XOWES6J, factGCBL722XNJJG, factFVAUAJLKURS2, fact4OGEP7QGSA3S, factICRA7MKHBGWZ, factIWMNYTADLLJL, factSLBKGLD5EDAH, fact4TMLSUKUCTBZ, factT6JGZTUUMEIZ, fact3662VDRNYEPO, Shared01.factRXJG7ITGY3Z3, Shared01.factXCERUTNV736S, factKFXTZGIDTIW2, factBH5D3YQPOGRP, Shared01.factXBQ2HBAFCZAO, factBPV4O3URHZ57, factSKJR47IRVEWH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false factA52MWCRK26XW) (dec_true factYBXCVSGGNX3C) (dec_true factS2LK4Y4S4NI3) (dec_true fact6XUVVHDGOLYO) (dec_true factHBJ2BZ4ODIIT) (dec_true factGJTOPBEUQFQ3) (dec_false factPYZ32XOWES6J) (dec_false factGCBL722XNJJG) (dec_false factFVAUAJLKURS2) (dec_false fact4OGEP7QGSA3S) (dec_false factICRA7MKHBGWZ) (dec_false factIWMNYTADLLJL) (dec_false factSLBKGLD5EDAH) (dec_false fact4TMLSUKUCTBZ) (dec_false factT6JGZTUUMEIZ) (dec_false fact3662VDRNYEPO) (dec_true Shared01.factRXJG7ITGY3Z3) (dec_true Shared01.factXCERUTNV736S) (dec_false factKFXTZGIDTIW2) (dec_false factBH5D3YQPOGRP) (dec_true Shared01.factXBQ2HBAFCZAO) (dec_false factBPV4O3URHZ57) (dec_false factSKJR47IRVEWH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared01.factDXUT3C42OQ6E, realises40⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨factW3HRPORBYUDS, factJ36XJN3IIYYO, factRKO6BWVT75VW, factOWLSEXYA3NRG, fact77UWNDJJEJE4, factWAP54HNTT7PG, factO7YGHTTLXBMP, factIXDKCPBOJOY4, factAOBBY5YQYHRG, factIEM7EKINPZ6T, factR7TLJVAG2XZW, factP25X6PJLVRRA, factLTTJ6Q4UINER, fact2NMF4EHC5XIY, factZNPVXV7O6EEQ, factZ5MK4YFHIUA3, factYV6VAALAU6WT, factQFLYVSPVQRXW, fact4VNFBZVQSH73, factD5Y3A67CM52S, factXX476J273UYQ, fact7RJJ55BOQ5Q5, factV2S3B7W7YCUF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false factW3HRPORBYUDS) (dec_true factJ36XJN3IIYYO) (dec_true factRKO6BWVT75VW) (dec_true factOWLSEXYA3NRG) (dec_true fact77UWNDJJEJE4) (dec_true factWAP54HNTT7PG) (dec_false factO7YGHTTLXBMP) (dec_false factIXDKCPBOJOY4) (dec_false factAOBBY5YQYHRG) (dec_false factIEM7EKINPZ6T) (dec_false factR7TLJVAG2XZW) (dec_false factP25X6PJLVRRA) (dec_true factLTTJ6Q4UINER) (dec_false fact2NMF4EHC5XIY) (dec_false factZNPVXV7O6EEQ) (dec_false factZ5MK4YFHIUA3) (dec_false factYV6VAALAU6WT) (dec_false factQFLYVSPVQRXW) (dec_false fact4VNFBZVQSH73) (dec_true factD5Y3A67CM52S) (dec_false factXX476J273UYQ) (dec_false fact7RJJ55BOQ5Q5) (dec_false factV2S3B7W7YCUF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, factWPE7H2VJXKZ2, realises42⟩
-- 00010010011100001001000: refined-real-layers
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) := ⟨factP3RETQHIO3HW, fact5EG3OBT2R42B, factEQ4GZQQXV63F, factXRUKH7IMIDAA, factURPBPDNP2HZL, factDL37HBPTE7DV, fact2VXHP23U2P37, factH3VLRM6HJFE2, factKIAT6ZQOZWDD, factX5IK4CUTER3W, factEQJSQX7IZ3E6, factWLHY7VVON2OA, factV7YZC7LX2KEL, factMXX3ABTFCMSU, factPE3ZFS52RSWU, factKYTNPPU4CIIL, factIPKALUGTSHSR, factUKG3BKT4DAPN, factBU77XBT6ZAME, factYREO4YSNR6W4, fact5LPPVHAHYGKJ, factH6POGKFXDCJ2, factCI35AHCQMXGC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (593480 : Nat).testBit i.val) :=
  Core.mk_realises 593480 (dec_false factP3RETQHIO3HW) (dec_false fact5EG3OBT2R42B) (dec_false factEQ4GZQQXV63F) (dec_true factXRUKH7IMIDAA) (dec_false factURPBPDNP2HZL) (dec_false factDL37HBPTE7DV) (dec_true fact2VXHP23U2P37) (dec_false factH3VLRM6HJFE2) (dec_false factKIAT6ZQOZWDD) (dec_true factX5IK4CUTER3W) (dec_true factEQJSQX7IZ3E6) (dec_true factWLHY7VVON2OA) (dec_false factV7YZC7LX2KEL) (dec_false factMXX3ABTFCMSU) (dec_false factPE3ZFS52RSWU) (dec_false factKYTNPPU4CIIL) (dec_true factIPKALUGTSHSR) (dec_false factUKG3BKT4DAPN) (dec_false factBU77XBT6ZAME) (dec_true factYREO4YSNR6W4) (dec_false fact5LPPVHAHYGKJ) (dec_false factH6POGKFXDCJ2) (dec_false factCI35AHCQMXGC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, factY7IBYUACLHMQ, realises77⟩
-- 00000000001010001100000: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan)) ∧ (T1Space TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(PreconnectedSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan)) ∧ (¬(DiscreteTopology TopologyByExample.SequentialFan)) ∧ (¬(Finite TopologyByExample.SequentialFan)) := ⟨factW7F6KJ5COXGW, fact36KG2Q7N2DM2, factDXQ4UATKD57L, fact47IR7QG62QEQ, factCOKMJV5H5A2G, fact4O3MV4TLKDTE, factSME5R6CE5HDP, factOQ4FKOQNRQEQ, fact32ELHLDECBU3, factPMRWHPFDEEYJ, factZNOTE4LXCTGK, fact4TV53RF4CK6U, fact3YSRCGJUGV6W, factG3EFD5L72JTY, factENOL7VGJB4IE, factAJZH72V74TM5, factNVZP3ZB6GH7B, factUP4V4GCCRDL3, factUBBNF2VH2MDH, factBX6STJX3STRD, factOW4F2HDXQDGF, factXYJF4BDGUGK2, fact5BMVRGC5PHBP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (201728 : Nat).testBit i.val) :=
  Core.mk_realises 201728 (dec_false factW7F6KJ5COXGW) (dec_false fact36KG2Q7N2DM2) (dec_false factDXQ4UATKD57L) (dec_false fact47IR7QG62QEQ) (dec_false factCOKMJV5H5A2G) (dec_false fact4O3MV4TLKDTE) (dec_false factSME5R6CE5HDP) (dec_false factOQ4FKOQNRQEQ) (dec_false fact32ELHLDECBU3) (dec_false factPMRWHPFDEEYJ) (dec_true factZNOTE4LXCTGK) (dec_false fact4TV53RF4CK6U) (dec_true fact3YSRCGJUGV6W) (dec_false factG3EFD5L72JTY) (dec_false factENOL7VGJB4IE) (dec_false factAJZH72V74TM5) (dec_true factNVZP3ZB6GH7B) (dec_true factUP4V4GCCRDL3) (dec_false factUBBNF2VH2MDH) (dec_false factBX6STJX3STRD) (dec_false factOW4F2HDXQDGF) (dec_false factXYJF4BDGUGK2) (dec_false fact5BMVRGC5PHBP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SequentialFan), inferInstance, fact3XCXCCKWKDTF, realises102⟩
-- 00010000001100001000000: sum(finite-discrete, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨factY3BLLHPNBB7L, factSLZ6Y3BCAAOU, factIMSMZNVW5HMG, fact6CZQSY7SX7RH, factPEZRBDBXAKFO, factZ3M4S5UKMEPJ, factZDNJ3XYGDOTD, factNPJTD574C4FA, factL5KNYOOTBK5Y, factD7WCM4FWNTKQ, factRVBR7RE2SDBQ, factSAK237E5LSAO, factLFTDOQ6YOIY5, factZZ2SNME7WWO5, factGY4MXK4HJAEH, factIKNLPF5GZAWP, factQ756GURTTR5O, fact4HICGGKYHDPY, factB4IDCMSL6M2Q, factNYNABN4SS5RC, factHQFVAYERHQI6, factQK7TODU27MX4, factIUUQBSZVZOMN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (68616 : Nat).testBit i.val) :=
  Core.mk_realises 68616 (dec_false factY3BLLHPNBB7L) (dec_false factSLZ6Y3BCAAOU) (dec_false factIMSMZNVW5HMG) (dec_true fact6CZQSY7SX7RH) (dec_false factPEZRBDBXAKFO) (dec_false factZ3M4S5UKMEPJ) (dec_false factZDNJ3XYGDOTD) (dec_false factNPJTD574C4FA) (dec_false factL5KNYOOTBK5Y) (dec_false factD7WCM4FWNTKQ) (dec_true factRVBR7RE2SDBQ) (dec_true factSAK237E5LSAO) (dec_false factLFTDOQ6YOIY5) (dec_false factZZ2SNME7WWO5) (dec_false factGY4MXK4HJAEH) (dec_false factIKNLPF5GZAWP) (dec_true factQ756GURTTR5O) (dec_false fact4HICGGKYHDPY) (dec_false factB4IDCMSL6M2Q) (dec_false factNYNABN4SS5RC) (dec_false factHQFVAYERHQI6) (dec_false factQK7TODU27MX4) (dec_false factIUUQBSZVZOMN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68616 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, factR5XWLK7LFVNB, realises164⟩
-- 00010000001110001000000: sum(one-point-space, refined-real-layers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨factFKARGEX47VZO, factSW4YUEAHHTZ7, factLN2W7KM42JSI, factQCNL375KPNT7, fact6NGMLQJFPAN6, factSE3QTZWODFTF, fact2EHFWNXO25BG, factT27UHPIIAEWB, factPZNH3FR4PX5J, factQCRWDHMRWPR3, factPQDN3W5HX6VB, factAPBUTB2SQ5Z4, factCRMBBFSXHLV3, fact2EWTU3773PGL, factIO662HYTWY7B, factXOYNSV6UHIAW, factBOBYGG7BYVWY, factNCJ6LFJ57BFT, factD6HPTS5CKTLP, factQY5CKUB3LPYB, factK2LW6PT3XIWU, factNDR7AIQJ3OUI, factX4WBARWJD7VE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (72712 : Nat).testBit i.val) :=
  Core.mk_realises 72712 (dec_false factFKARGEX47VZO) (dec_false factSW4YUEAHHTZ7) (dec_false factLN2W7KM42JSI) (dec_true factQCNL375KPNT7) (dec_false fact6NGMLQJFPAN6) (dec_false factSE3QTZWODFTF) (dec_false fact2EHFWNXO25BG) (dec_false factT27UHPIIAEWB) (dec_false factPZNH3FR4PX5J) (dec_false factQCRWDHMRWPR3) (dec_true factPQDN3W5HX6VB) (dec_true factAPBUTB2SQ5Z4) (dec_true factCRMBBFSXHLV3) (dec_false fact2EWTU3773PGL) (dec_false factIO662HYTWY7B) (dec_false factXOYNSV6UHIAW) (dec_true factBOBYGG7BYVWY) (dec_false factNCJ6LFJ57BFT) (dec_false factD6HPTS5CKTLP) (dec_false factQY5CKUB3LPYB) (dec_false factK2LW6PT3XIWU) (dec_false factNDR7AIQJ3OUI) (dec_false factX4WBARWJD7VE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72712 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, factEEZFECD66CSE, realises165⟩
-- 00100000001010000011000: open-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact5HZY52WZ43NQ, fact4NEBZPGF2K6A, factSRGU5TQKEUSM, factVBFN5YEFLR23, factGEFYKLWKP7G4, factR2BFR6QVEWVH, factU6KHVF342HMJ, factLSEL4VCQ7J2W, fact5SOVQHDW4KJO, factMFA5VUSDLRZM, factQHSPDHH4QG7L, factOGY5GM5GWK3L, fact2VJCFN2WMGLQ, fact57ZX2S7NDOAE, factOHYNAAAJZ2P5, factKRRHEWMWHQ6Y, factAGY3FS5AHYTG, fact4WGKARDQVDCT, factOYFTLELSIKNF, factUPPYG36UNDR7, factNYMBW2DI67SM, factJA7TQNH4R2FG, factHGPXJLJGSWZV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (791556 : Nat).testBit i.val) :=
  Core.mk_realises 791556 (dec_false fact5HZY52WZ43NQ) (dec_false fact4NEBZPGF2K6A) (dec_true factSRGU5TQKEUSM) (dec_false factVBFN5YEFLR23) (dec_false factGEFYKLWKP7G4) (dec_false factR2BFR6QVEWVH) (dec_false factU6KHVF342HMJ) (dec_false factLSEL4VCQ7J2W) (dec_false fact5SOVQHDW4KJO) (dec_false factMFA5VUSDLRZM) (dec_true factQHSPDHH4QG7L) (dec_false factOGY5GM5GWK3L) (dec_true fact2VJCFN2WMGLQ) (dec_false fact57ZX2S7NDOAE) (dec_false factOHYNAAAJZ2P5) (dec_false factKRRHEWMWHQ6Y) (dec_false factAGY3FS5AHYTG) (dec_false fact4WGKARDQVDCT) (dec_true factOYFTLELSIKNF) (dec_true factUPPYG36UNDR7) (dec_false factNYMBW2DI67SM) (dec_false factJA7TQNH4R2FG) (dec_false factHGPXJLJGSWZV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791556 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, factWR4L2SZRIEJO, realises167⟩
-- 00110000001100000000000: sum(finite-discrete, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨factZQ776GKGQN43, factSYT5VGWY3T3P, factZU6M2Z3LSNLE, factA7LKOFGBL2MQ, fact5OQPUOC5I6HX, factQ4ATY2F3TADC, factGVXONEPZOPUQ, factT7Q2UWEWCTMZ, factDLJGJVZZD2K6, fact54YTAGER4CYE, fact7TNZPFNVQQQ3, factZHMR4JPIRT2A, fact5BRYPHUFDNLV, factSAXF2ZI5SFDF, factJV2OEHIHS34I, factCWCFYUYI5MZX, factST2MOMIIYJXM, factB6U62YTVG5LV, factENXNFXJROWNE, factVDXHJ6I6T3IM, factPUQTCBJAT5YV, factPYJWS3OWB4WX, factJWQUE4RTGKS6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (3084 : Nat).testBit i.val) :=
  Core.mk_realises 3084 (dec_false factZQ776GKGQN43) (dec_false factSYT5VGWY3T3P) (dec_true factZU6M2Z3LSNLE) (dec_true factA7LKOFGBL2MQ) (dec_false fact5OQPUOC5I6HX) (dec_false factQ4ATY2F3TADC) (dec_false factGVXONEPZOPUQ) (dec_false factT7Q2UWEWCTMZ) (dec_false factDLJGJVZZD2K6) (dec_false fact54YTAGER4CYE) (dec_true fact7TNZPFNVQQQ3) (dec_true factZHMR4JPIRT2A) (dec_false fact5BRYPHUFDNLV) (dec_false factSAXF2ZI5SFDF) (dec_false factJV2OEHIHS34I) (dec_false factCWCFYUYI5MZX) (dec_false factST2MOMIIYJXM) (dec_false factB6U62YTVG5LV) (dec_false factENXNFXJROWNE) (dec_false factVDXHJ6I6T3IM) (dec_false factPUQTCBJAT5YV) (dec_false factPYJWS3OWB4WX) (dec_false factJWQUE4RTGKS6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3084 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, factTDVTYM4EOUZX, realises170⟩
-- 00110000001110000000000: sum(one-point-space, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨factWJJ3AGQSZYK2, factRI5XGOYY25WT, factZEYSB3QTI5FJ, factRU3GWNJVF2FD, fact7LJHW5RLBG2S, factI4CTIZ74ZNPH, factJLATUGH4DKL5, factTOSWAI6VIEQA, factVUOFHS7BEFKT, factOPJVY2KQ3MPG, factF5FUVVMKLSCB, factU5Q5EV3VACID, fact6WAXJEO77Y42, factNKYCSY3NEXJ7, fact44WP4JH4IVFH, factEUGHOX67G3WZ, factFE2QRAUX4YC7, fact6SBUK4MMM7UD, fact7LWNJW3NUTYZ, fact5NS2UOR57NCF, factGHRX4SI4KJDI, factAARLYC6EBKPZ, factSZ6AJHYGP5TS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (7180 : Nat).testBit i.val) :=
  Core.mk_realises 7180 (dec_false factWJJ3AGQSZYK2) (dec_false factRI5XGOYY25WT) (dec_true factZEYSB3QTI5FJ) (dec_true factRU3GWNJVF2FD) (dec_false fact7LJHW5RLBG2S) (dec_false factI4CTIZ74ZNPH) (dec_false factJLATUGH4DKL5) (dec_false factTOSWAI6VIEQA) (dec_false factVUOFHS7BEFKT) (dec_false factOPJVY2KQ3MPG) (dec_true factF5FUVVMKLSCB) (dec_true factU5Q5EV3VACID) (dec_true fact6WAXJEO77Y42) (dec_false factNKYCSY3NEXJ7) (dec_false fact44WP4JH4IVFH) (dec_false factEUGHOX67G3WZ) (dec_false factFE2QRAUX4YC7) (dec_false fact6SBUK4MMM7UD) (dec_false fact7LWNJW3NUTYZ) (dec_false fact5NS2UOR57NCF) (dec_false factGHRX4SI4KJDI) (dec_false factAARLYC6EBKPZ) (dec_false factSZ6AJHYGP5TS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7180 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, factA6NELMWR345U, realises172⟩
-- 00011100000110001000000: sum(periodic-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness195 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)))) := ⟨factVQYQH7X4AZPL, factEYIG3FCT6DYE, factO64AIXWR64BE, fact3FRF7STJSEAN, factQAUAL6GXB6XA, factJ6OHKOFYGZDQ, factJYGDLL6S555U, factY6C7A23U4QNE, factZBE5ODERE56A, factX65JCBWBT7PJ, factUFRWQQC6E6MY, factUDTJABSA3ABR, factFCA3DPMYOC72, fact5OYF64ULJGKI, factER3WAQMPAXKT, factHXTWDMJB2WVY, factR2DW6KHMEMQG, factATTHVD7RBDS7, factDBHHTDVPKNCU, factPISF4TTSGTCW, factKI2YEXGTHPKT, factYFTVL5E7EPRO, factCXCUPQ54ZNXW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises195 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)) = (fun i ↦ (71736 : Nat).testBit i.val) :=
  Core.mk_realises 71736 (dec_false factVQYQH7X4AZPL) (dec_false factEYIG3FCT6DYE) (dec_false factO64AIXWR64BE) (dec_true fact3FRF7STJSEAN) (dec_true factQAUAL6GXB6XA) (dec_true factJ6OHKOFYGZDQ) (dec_false factJYGDLL6S555U) (dec_false factY6C7A23U4QNE) (dec_false factZBE5ODERE56A) (dec_false factX65JCBWBT7PJ) (dec_false factUFRWQQC6E6MY) (dec_true factUDTJABSA3ABR) (dec_true factFCA3DPMYOC72) (dec_false fact5OYF64ULJGKI) (dec_false factER3WAQMPAXKT) (dec_false factHXTWDMJB2WVY) (dec_true factR2DW6KHMEMQG) (dec_false factATTHVD7RBDS7) (dec_false factDBHHTDVPKNCU) (dec_false factPISF4TTSGTCW) (dec_false factKI2YEXGTHPKT) (dec_false factYFTVL5E7EPRO) (dec_false factCXCUPQ54ZNXW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow195 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.Y) ⊕ (Unit)), inferInstance, factK6WKNFK53AEJ, realises195⟩
-- 00001100000110001000000: sum(sum(incidence-nonabelian-torsion, periodic-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)))) := ⟨fact6F2DNH2TV7NA, factX4UV3E4O622I, factGT6BAREWS7I5, factMWN5UJFW7M5Y, factCAQUSZZKRWG7, factO25GEB6SCVEA, factA776RCKQK754, factLD7KG42QPWEU, factBRPLOAORSJ7J, factR2X33ARCDNCI, fact74S6LEZ7AAFP, fact5TKGU52P6P64, factJNI6IX5BQKVF, factEV33N2LOGPPI, factWRJGZBIH7H2C, fact7QYADWWYXGRI, factKIWY45ISMS7P, factK4ZOIYAEXTX7, factLOYYR7QL6AXI, factIQKHNOPKCMDT, factIELVTN6D5IML, factPVQVS7DMCOTA, factTV5NJZQF7QVO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)) = (fun i ↦ (71728 : Nat).testBit i.val) :=
  Core.mk_realises 71728 (dec_false fact6F2DNH2TV7NA) (dec_false factX4UV3E4O622I) (dec_false factGT6BAREWS7I5) (dec_false factMWN5UJFW7M5Y) (dec_true factCAQUSZZKRWG7) (dec_true factO25GEB6SCVEA) (dec_false factA776RCKQK754) (dec_false factLD7KG42QPWEU) (dec_false factBRPLOAORSJ7J) (dec_false factR2X33ARCDNCI) (dec_false fact74S6LEZ7AAFP) (dec_true fact5TKGU52P6P64) (dec_true factJNI6IX5BQKVF) (dec_false factEV33N2LOGPPI) (dec_false factWRJGZBIH7H2C) (dec_false fact7QYADWWYXGRI) (dec_true factKIWY45ISMS7P) (dec_false factK4ZOIYAEXTX7) (dec_false factLOYYR7QL6AXI) (dec_false factIQKHNOPKCMDT) (dec_false factIELVTN6D5IML) (dec_false factPVQVS7DMCOTA) (dec_false factTV5NJZQF7QVO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (71728 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.Y)) ⊕ (Unit)), inferInstance, factHXD5BARBNAXR, realises197⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
