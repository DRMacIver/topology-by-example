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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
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
import TopologyByExample.Theorems.CountableEndomorphisms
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.RightRayArcs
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev spQZPLWXHQKTLQ := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)
private noncomputable abbrev spRRY4JR36GU53 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
private noncomputable abbrev spZEP7KCKH2YIN := (ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev spCCOQD5YYAAXT := (TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev spVFOSUQNWFWAY := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev spE23CAHFGCKBK := (ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)
private noncomputable abbrev spOJQUFQ3NA2RD := (TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)
private noncomputable abbrev sp6GCGYAF24G2Q := (ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev spKHCUWTWUZWH6 := (ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev spCH3LZNG5AKUJ := (ℕ) ⊕ (Topology.WithUpper ℝ)
private theorem factUJKY4OZEPLXV : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact6DV7FONNJZY2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factUJKY4OZEPLXV (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem factSN3AO72HQYF4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogicA4B4UX3NDY6X _ _ _ _ Shared00.factWPCRQSQVQBHS Shared00.factSLEYVMJ2QO3M Shared00.factAN5B66UYSJOE (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem factK3C63LLBMPL3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem factOTYWL22BHNAX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factUJKY4OZEPLXV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact6LIPYSCUECZU : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem factKANM4FJRJSLD : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ fact6LIPYSCUECZU (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factGGSE5TACYWXR : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKANM4FJRJSLD (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factKVOTFIS4NV56 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7XQUQPUZ5OHZ : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ factKVOTFIS4NV56 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSBNMP5TC67B6 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.fact54C2NL2RTFHL fact7XQUQPUZ5OHZ (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact25PYDDEOPDWQ : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factGM427PHMRZVR fact6LIPYSCUECZU (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXHH6ZZ6CGNTQ : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factXLRFNUYB2Q6F Shared00.factH734G6Z2BWRW (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factBLUI27WXTB4Q : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem factNYP6UA476ECZ : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factQJ4LHUIIIZC5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factRGHT45DNGD56 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7XQUQPUZ5OHZ (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4LHO3GYUNDPH : ¬(TopologyByExample.RigidSpace (Prop × Prop)) := TopologyByExample.HomeoGroups.sierpinskiSquare_not_rigid
private theorem factJS3EFGA6ACBU : Finite (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factSTSGGNFX7QDY Shared00.factSTSGGNFX7QDY (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (Prop)) (Y := (Prop)))
private theorem factMU2KIJTFHLUE : TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop) :=
  propLogic2ONNXVYZFURY _ _ factJS3EFGA6ACBU (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop × Prop)))
private theorem factH3NKF7CMZGJS : TopologyByExample.CountableEndomorphisms (Prop × Prop) :=
  propLogicOVQ5B3QYRHE2 _ _ factJS3EFGA6ACBU (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Prop × Prop)))
private theorem factX57RLB3BFPZ6 : TopologyByExample.CountableHomeomorphismGroup (Prop × Prop) :=
  propLogic2ONNXVYZFURY _ _ factH3NKF7CMZGJS (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Prop × Prop)))
private theorem factPDP6A3X5ZZZA : TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_abelian
private theorem fact7CMW4ECZN466 : TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop) :=
  propLogic2ONNXVYZFURY _ _ factMU2KIJTFHLUE (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop × Prop)))
private theorem factUXZ3OGH42OQZ : TopologyByExample.ScatteredSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factVPTWNRAD73TK Shared00.factVPTWNRAD73TK (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (Prop)) (Y := (Prop)))
private theorem factS5L5HLQW4F3H : TopologyByExample.AnticompactSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Prop)))
private theorem factQPPWLYHAYRUT : TopologyByExample.AnticompactSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ factS5L5HLQW4F3H factS5L5HLQW4F3H (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (Prop)) (Y := (Prop)))
private theorem factEPSOMALN4J2H : TopologyByExample.CompactOpenHomeoGroup (Prop × Prop) :=
  propLogicILAKSUV5ZV37 _ _ _ factUXZ3OGH42OQZ factQPPWLYHAYRUT (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (Prop × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFDZYILKKAJAM : Nonempty Prop := by
  have h43 : Nonempty Prop := inferInstance
  exact h43
private theorem factQ5UIP3FU3Y5S : ¬(DiscreteTopology (Prop × Prop)) :=
  have _h44 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicAHLBXSEGHYIE _ _ Shared00.factPMOIWSQCAUFM («conditional_rule.product-discrete-first-factor» (X := (Prop)) (Y := (Prop)))
private theorem factV3LMYCZ6RW7K : ¬(TopologyByExample.HomogeneousSpace (Prop × Prop)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factUXZ3OGH42OQZ factQ5UIP3FU3Y5S (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop × Prop)))
private theorem factKB2BXWIHZDSQ : T0Space (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factZ2JRGUGOX6HL Shared00.factZ2JRGUGOX6HL (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Prop)) (Y := (Prop)))
private theorem factFUAZ64WVIAOY : ¬(T1Space (Prop × Prop)) :=
  have _h51 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h52 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicZ3UQKDYSAYKN _ _ Shared00.factFZUQTQTVCIBE («conditional_rule.product-t1» (X := (Prop)) (Y := (Prop)))
private theorem factMYBSUBYM2YRC : ¬(TopologyByExample.BihomogeneousSpace (Prop × Prop)) :=
  propLogicNXLAYIACK4BU _ _ _ factKB2BXWIHZDSQ factFUAZ64WVIAOY (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop × Prop)))
private theorem factPRAEMPT7VHA3 : ¬(TopologyByExample.SemiregularSpace (Prop × Prop)) :=
  have _h57 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h58 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact3USSQS7RYY4G («conditional_rule.product-semiregular» (X := (Prop)) (Y := (Prop)))
private theorem factRNQ52IPART3F : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop)) :=
  propLogicMOXRQAPASZVF _ _ _ factFUAZ64WVIAOY factPRAEMPT7VHA3 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (Prop × Prop)) (h2 := h2))
private theorem factGHZSQFOPRBKV : TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop) := TopologyByExample.HomeoGroups.sierpinskiSquare_hfpp
private theorem factE2GRSM2Y67EJ : ¬(Subsingleton (Prop × Prop)) :=
  propLogicBTI3WTX5LYSO _ _ fact4LHO3GYUNDPH (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (Prop × Prop)))
private theorem factLLFXC6AREY3G : ¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop)) :=
  propLogicCEAWPNL42FWE _ _ _ factGHZSQFOPRBKV factE2GRSM2Y67EJ (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (Prop × Prop)))
private theorem factFVMSAEL6PB6T : TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factFQAMJXDNJTQR Shared00.factFQAMJXDNJTQR (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Prop)) (Y := (Prop)))
private theorem factWMJAD45C6PLS : ¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop)) :=
  propLogic7P4VMALEVM6E _ _ _ factUXZ3OGH42OQZ factQ5UIP3FU3Y5S (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (Prop × Prop)))
private theorem fact6HTXY2B5IV3U : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop)) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factPDP6A3X5ZZZA factKB2BXWIHZDSQ factQ5UIP3FU3Y5S (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Prop × Prop)))
private theorem factQ2JKRUVEIETH : TopologicalSpace.SeparableSpace Prop :=
  propLogic2ONNXVYZFURY _ _ Shared00.factS64JOFEAZBFQ (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
private theorem fact7O4IVQHKEXYO : TopologicalSpace.SeparableSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ factQ2JKRUVEIETH factQ2JKRUVEIETH (fun _ _ ↦ «conditional_rule.product-separable» (X := (Prop)) (Y := (Prop)))
private theorem factR7YN5JQQH7ZC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7O4IVQHKEXYO factFUAZ64WVIAOY (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t1» (X := (Prop × Prop)))
private theorem fact4HI4TAT46QLA : ¬(CompletelyRegularSpace (Prop × Prop)) :=
  have _h79 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h80 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicZ3UQKDYSAYKN _ _ Shared00.factKEIV222I7HGC («conditional_rule.product-completely-regular» (X := (Prop)) (Y := (Prop)))
private theorem factNYXFFJSCU235 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop)) :=
  propLogicHSOW4744KAQM _ _ fact4HI4TAT46QLA (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Prop × Prop)))
private theorem factYB4NCYOSKXJL : ¬(T2Space (Prop × Prop)) :=
  have _h84 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h85 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicZ3UQKDYSAYKN _ _ Shared00.factHTMDBATKG7RS («conditional_rule.product-t2» (X := (Prop)) (Y := (Prop)))
private theorem fact6AF4BPH3CJJG : CompactSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factUZIQASVHBG4V Shared00.factUZIQASVHBG4V (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Prop)) (Y := (Prop)))
private theorem factGB6L3WGA2TOI : PreconnectedSpace (Prop × Prop) :=
  propLogic42THJ6MRAORO _ _ Shared00.factV2SEGZ6QNXF5 Shared00.factV2SEGZ6QNXF5 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Prop)) (Y := (Prop)))
private theorem factNCEOKTCHXLOE : ¬(TopologicalSpace.MetrizableSpace (Prop × Prop)) :=
  have _h92 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h93 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact6YMMFVBHY2VP («conditional_rule.product-metrizable» (X := (Prop)) (Y := (Prop)))
private theorem factADNZ7YCCPCTG : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factK3FZUPELK5WB Shared00.factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factFW7WZSAX5BQJ : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factADNZ7YCCPCTG (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem factNEF2QYFFMDJV : ¬(TopologyByExample.RigidSpace (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factFW7WZSAX5BQJ («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem factBNY563YKYHFB : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factK3FZUPELK5WB Shared00.factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factSBWN3ET2K5ID : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factBNY563YKYHFB (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem factP7ELTUA6CKNI : ¬(TopologyByExample.FiniteHomeomorphismGroup (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factSBWN3ET2K5ID («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem factM7BWMJHNFYJ6 : ¬(TopologyByExample.CountableHomeomorphismGroup (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factBNY563YKYHFB («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem factDNHU7VV3EVJQ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factADNZ7YCCPCTG («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem factRZBJ27BYNA4O : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared00.factK3FZUPELK5WB Shared00.factZE45X2SKL3TN (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factU5FCHNORROP7 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factRZBJ27BYNA4O («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem factNUGIKKZZQ6LR : TopologyByExample.CompactOpenHomeoGroup (spVFOSUQNWFWAY) :=
  propLogicQM2ZADIZB74N _ _ Shared00.factK3FZUPELK5WB («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4YJZZN433PMG : Nonempty (WithDiscreteTopology ℝ) := by
  have h119 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h119
  have h120 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h120
  have h118 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h119
    let h_infinite := h120
    exact (inferInstance))
  exact h118
private theorem factAKWQWTGQRIKR : ¬(TopologyByExample.HomogeneousSpace (spVFOSUQNWFWAY)) :=
  have _h121 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem factBYDICPQYCESL : T0Space (spVFOSUQNWFWAY) :=
  propLogicKYWSBY647C7G _ _ Shared00.factFXLCPT3ASATC («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem factJCBMSIQQSESH : ¬(T1Space (spVFOSUQNWFWAY)) :=
  have _h127 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem factPD7DHCSFRMNU : ¬(TopologyByExample.BihomogeneousSpace (spVFOSUQNWFWAY)) :=
  propLogicNXLAYIACK4BU _ _ _ factBYDICPQYCESL factJCBMSIQQSESH (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spVFOSUQNWFWAY)))
private theorem factMTEV2NPFMS7Y : ¬(T2Space (spVFOSUQNWFWAY)) :=
  have _h132 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem factC53DL376JVQJ : ¬(PreirreducibleSpace (WithDiscreteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.fact7DOPPSE2MYTN (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
private theorem factTFBGWY5AX4MF : ¬(PreirreducibleSpace (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ factC53DL376JVQJ («conditional_rule.open-extension-hyperconnected» (X := (WithDiscreteTopology ℝ)))
private theorem factTFGKDINE3T3K : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spVFOSUQNWFWAY)) :=
  propLogicMOXRQAPASZVF _ _ _ factMTEV2NPFMS7Y factTFBGWY5AX4MF (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spVFOSUQNWFWAY)) (h2 := h2))
private theorem fact6T7J34TK6RVR : ¬(TopologyByExample.UniquelyHomogeneousSpace (spVFOSUQNWFWAY)) :=
  propLogicBTI3WTX5LYSO _ _ factAKWQWTGQRIKR (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spVFOSUQNWFWAY)))
private theorem factKLZW6O4PU7VU : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factQIQAPTNGZWDQ (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem factQI3VRZ4L3RPA : TopologyByExample.FinitelyManyOrbitsSpace (spVFOSUQNWFWAY) :=
  propLogicKYWSBY647C7G _ _ factKLZW6O4PU7VU («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem factOXCIANVW35AG : ¬(TopologyByExample.OpenOrbitsSpace (spVFOSUQNWFWAY)) :=
  have _h146 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem factL5YDUZEFRRTR : TopologyByExample.HomeomorphismFixedPointProperty (spVFOSUQNWFWAY) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem factOYDAAHDIEW5T : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spVFOSUQNWFWAY)) :=
  propLogicBTI3WTX5LYSO _ _ factOXCIANVW35AG (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spVFOSUQNWFWAY)))
private theorem factKBDLPVINM3FV : ¬(TopologicalSpace.SeparableSpace (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factSJPH7UI5OZJL («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem factMJQNT6BE3LJD : TopologyByExample.CountableDenseHomogeneousSpace (spVFOSUQNWFWAY) :=
  propLogicCMPIRBUYC3IY _ _ factKBDLPVINM3FV (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spVFOSUQNWFWAY)) (h1 := h1))
private theorem factVARCFVSVXNGQ : ¬(CompletelyRegularSpace (spVFOSUQNWFWAY)) :=
  have _h158 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem factFJ2LLWLVRFWN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVFOSUQNWFWAY)) :=
  propLogicHSOW4744KAQM _ _ factVARCFVSVXNGQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spVFOSUQNWFWAY)))
private theorem fact2GUV4WJWTMWF : CompactSpace (spVFOSUQNWFWAY) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact6HUSWS46PCT7 : PreconnectedSpace (spVFOSUQNWFWAY) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact2L6K4PGKRG2N : ¬(TopologicalSpace.MetrizableSpace (spVFOSUQNWFWAY)) :=
  have _h166 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem factVXFR3FQDSBQP : ¬(DiscreteTopology (spVFOSUQNWFWAY)) :=
  have _h169 : Nonempty (WithDiscreteTopology ℝ) := condition4YJZZN433PMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem factZHKBGPBQ3VIG : ¬(Finite (spVFOSUQNWFWAY)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factZE45X2SKL3TN («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
private theorem factBFENL3YY5RXG : ¬(TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) :=
  have h175 : ∃ a b : TopologyByExample.Spaces.Incidence.mixed.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.mixed_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nonabelian := h175
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3D4GT36EEZGF : ¬(TopologyByExample.RigidSpace (spRRY4JR36GU53)) := by
  have h176 : (TopologyByExample.RigidSpace (spRRY4JR36GU53)) → (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.RigidSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53))
  have h173 : ¬(TopologyByExample.RigidSpace (spRRY4JR36GU53)) := propLogicBTI3WTX5LYSO (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) (TopologyByExample.RigidSpace (spRRY4JR36GU53)) factBFENL3YY5RXG h176
  exact h173
private theorem factSJMHM3N3N5GX : ¬(TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53)) :=
  have h179 : ∃ g : TopologyByExample.Spaces.Incidence.mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.mixed_order
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    let h_nontorsion := h179
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725EEJPA7ZW2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)) := by
  have h180 : (TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)) → (TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53))
  have h177 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)) := propLogicHSOW4744KAQM (TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)) (TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53)) factSJMHM3N3N5GX h180
  exact h177
private theorem factXI4WUBXNT5N3 : Countable (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
private theorem factJXX5IXFOD3GO : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXWPMM3CPUDWR : TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53) := by
  have h184 : (Countable (spRRY4JR36GU53)) → (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : Countable (spRRY4JR36GU53) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53))
  have h181 : TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53) := propLogicB6XQEAJICZUX (Countable (spRRY4JR36GU53)) (TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factXI4WUBXNT5N3 factJXX5IXFOD3GO h184
  exact h181
private theorem factOP7LBFQME7RW : TopologyByExample.CompactOpenHomeoGroup (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTVRVMHA3TKTS : TopologyByExample.HomogeneousSpace (spRRY4JR36GU53) := by
  have h187 : (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spRRY4JR36GU53))
  have h186 : TopologyByExample.HomogeneousSpace (spRRY4JR36GU53) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO h187
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAHN5FYFQAIT4 : ¬(TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) := by
  have h189 : (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53))
  have h188 : ¬(TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) := propLogic7P4VMALEVM6E (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) (TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO factBFENL3YY5RXG h189
  exact h188
private theorem factRPB54HE2HADK : ¬(Finite (spRRY4JR36GU53)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4AMIOPHQDKLG : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRRY4JR36GU53)) := by
  have h192 : (TopologyByExample.StronglyTwoHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (Finite (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spRRY4JR36GU53))
  have h190 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spRRY4JR36GU53)) := propLogic4UB2S7LKD7V7 (Finite (spRRY4JR36GU53)) (TopologyByExample.StronglyTwoHomogeneousSpace (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO factRPB54HE2HADK h192
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLPWOVHKMGLRL : TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53) := by
  have h194 : (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.HomogeneousSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53))
  have h193 : TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53)) (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) factTVRVMHA3TKTS h194
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBMUJGXSKBCA2 : TopologyByExample.OpenOrbitsSpace (spRRY4JR36GU53) := by
  have h196 : (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.OpenOrbitsSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.HomogeneousSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spRRY4JR36GU53))
  have h195 : TopologyByExample.OpenOrbitsSpace (spRRY4JR36GU53) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (spRRY4JR36GU53)) (TopologyByExample.OpenOrbitsSpace (spRRY4JR36GU53)) factTVRVMHA3TKTS h196
  exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2GZ7FJEEQFR2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRRY4JR36GU53)) := by
  have h198 : (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.HomeomorphismFixedPointProperty (spRRY4JR36GU53)) → (Finite (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spRRY4JR36GU53) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spRRY4JR36GU53))
  have h197 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spRRY4JR36GU53)) := propLogic7P4VMALEVM6E (Finite (spRRY4JR36GU53)) (TopologyByExample.HomeomorphismFixedPointProperty (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO factRPB54HE2HADK h198
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6TUUL5237EMU : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRRY4JR36GU53)) := by
  have h200 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (Finite (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spRRY4JR36GU53))
  have h199 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spRRY4JR36GU53)) := propLogic4UB2S7LKD7V7 (Finite (spRRY4JR36GU53)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO factRPB54HE2HADK h200
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMHQO2MEXHNAB : ¬(DiscreteTopology (spRRY4JR36GU53)) := by
  have h203 : (DiscreteTopology (spRRY4JR36GU53)) → (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : DiscreteTopology (spRRY4JR36GU53) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53))
  have h202 : ¬(DiscreteTopology (spRRY4JR36GU53)) := propLogic4UB2S7LKD7V7 (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) (DiscreteTopology (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factJXX5IXFOD3GO factBFENL3YY5RXG h203
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCD3PPTVZ5VYT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRRY4JR36GU53)) := by
  have h204 : (Countable (spRRY4JR36GU53)) → (¬(DiscreteTopology (spRRY4JR36GU53))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : Countable (spRRY4JR36GU53) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRRY4JR36GU53)))
  have h201 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRRY4JR36GU53)) := propLogicIILMPSK7RW6E (Countable (spRRY4JR36GU53)) (TopologyByExample.CountableDenseHomogeneousSpace (spRRY4JR36GU53)) (DiscreteTopology (spRRY4JR36GU53)) factXI4WUBXNT5N3 factMHQO2MEXHNAB h204
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGAXDTEHWO5KO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRRY4JR36GU53)) := by
  have h206 : (TopologyByExample.AdmitsTopologicalGroupStructure (spRRY4JR36GU53)) → (TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spRRY4JR36GU53) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53))
  have h205 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRRY4JR36GU53)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spRRY4JR36GU53)) (TopologyByExample.BihomogeneousSpace (spRRY4JR36GU53)) factAHN5FYFQAIT4 h206
  exact h205
private theorem factDFQVQAIMQICG : T1Space (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (inferInstance))
private theorem factWKMPCPLXRAGI : TopologicalSpace.NoetherianSpace (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFPAJXNGJD7PI : ¬(TopologyByExample.KCSpace (spRRY4JR36GU53)) := by
  have h211 : (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) → (TopologyByExample.KCSpace (spRRY4JR36GU53)) → (Finite (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.KCSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (spRRY4JR36GU53))
  have h209 : ¬(TopologyByExample.KCSpace (spRRY4JR36GU53)) := propLogic7P4VMALEVM6E (Finite (spRRY4JR36GU53)) (TopologyByExample.KCSpace (spRRY4JR36GU53)) (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) factWKMPCPLXRAGI factRPB54HE2HADK h211
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7MJFRPTL7E3H : ¬(T2Space (spRRY4JR36GU53)) := by
  have h212 : (T2Space (spRRY4JR36GU53)) → (TopologyByExample.KCSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : T2Space (spRRY4JR36GU53) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (spRRY4JR36GU53))
  have h208 : ¬(T2Space (spRRY4JR36GU53)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (spRRY4JR36GU53)) (T2Space (spRRY4JR36GU53)) factFPAJXNGJD7PI h212
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYC27PFKBDUF7 : CompactSpace (spRRY4JR36GU53) := by
  have h214 : (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) → (CompactSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologicalSpace.NoetherianSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (spRRY4JR36GU53))
  have h213 : CompactSpace (spRRY4JR36GU53) := propLogicOVQ5B3QYRHE2 (CompactSpace (spRRY4JR36GU53)) (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) factWKMPCPLXRAGI h214
  exact h213
private theorem factIA44PIQPUFMB : PreirreducibleSpace (spRRY4JR36GU53) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCU6JYAHKVC4Y : TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53) := by
  have h218 : (PreirreducibleSpace (spRRY4JR36GU53)) → (TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : PreirreducibleSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53))
  have h216 : TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spRRY4JR36GU53)) (TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53)) factIA44PIQPUFMB h218
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factENMC5RSALD26 : PreconnectedSpace (spRRY4JR36GU53) := by
  have h219 : (TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53)) → (PreconnectedSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spRRY4JR36GU53))
  have h215 : PreconnectedSpace (spRRY4JR36GU53) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spRRY4JR36GU53)) (TopologyByExample.StronglyConnectedSpace (spRRY4JR36GU53)) factCU6JYAHKVC4Y h219
  exact h215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQJWWZACJDUM3 : ¬(TopologicalSpace.MetrizableSpace (spRRY4JR36GU53)) := by
  have h221 : (CompactSpace (spRRY4JR36GU53)) → (TopologicalSpace.MetrizableSpace (spRRY4JR36GU53)) → (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) → (DiscreteTopology (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2 h3
    let : CompactSpace (spRRY4JR36GU53) := h1
    let : TopologicalSpace.MetrizableSpace (spRRY4JR36GU53) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spRRY4JR36GU53))
  have h220 : ¬(TopologicalSpace.MetrizableSpace (spRRY4JR36GU53)) := propLogicIKPKEEQQCJIO (CompactSpace (spRRY4JR36GU53)) (DiscreteTopology (spRRY4JR36GU53)) (TopologicalSpace.MetrizableSpace (spRRY4JR36GU53)) (TopologyByExample.UniquelyHomogeneousSpace (spRRY4JR36GU53)) factYC27PFKBDUF7 factJXX5IXFOD3GO factMHQO2MEXHNAB h221
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY66MEQPQURNI : T0Space (spRRY4JR36GU53) := by
  have h223 : (T1Space (spRRY4JR36GU53)) → (T0Space (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : T1Space (spRRY4JR36GU53) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spRRY4JR36GU53))
  have h222 : T0Space (spRRY4JR36GU53) := propLogicOVQ5B3QYRHE2 (T0Space (spRRY4JR36GU53)) (T1Space (spRRY4JR36GU53)) factDFQVQAIMQICG h223
  exact h222
private theorem factNR2TBYIU46FH : ¬(TopologyByExample.RigidSpace (spCH3LZNG5AKUJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factOB6ZQUJ5EEZB : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCH3LZNG5AKUJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factYFREEXN62OPO : ¬(TopologyByExample.CountableHomeomorphismGroup (spCH3LZNG5AKUJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact5RT3AHAABLIL : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCH3LZNG5AKUJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factZ4JBNY5BTOV2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCH3LZNG5AKUJ)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factGFDUNNAL3BEF : ¬(TopologyByExample.CompactOpenHomeoGroup (spCH3LZNG5AKUJ)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factV3E7NIRLOOMK («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h238 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h238
  have h237 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h238
    exact (inferInstance))
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ6VQUHOIVMWA : Nonempty (Topology.WithUpper ℝ) := by
  have h241 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h241
  have h242 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h241
    exact (inferInstance))
  let : Nonempty ℝ := h242
  have h240 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h241
    let h_nonempty := h242
    exact (inferInstance))
  exact h240
private theorem factVXV7X4ICK5S7 : ¬(TopologyByExample.HomogeneousSpace (spCH3LZNG5AKUJ)) :=
  have _h239 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h243 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factWVVGFL5PXPVO («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact7CESBSRT5KA3 : T0Space (spCH3LZNG5AKUJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.factSLEYVMJ2QO3M («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factSJPVGGILOFCW : ¬(T1Space (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCLEP74RWPPUK («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact7XD5OQRQTMJD : ¬(TopologyByExample.BihomogeneousSpace (spCH3LZNG5AKUJ)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7CESBSRT5KA3 factSJPVGGILOFCW (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spCH3LZNG5AKUJ)))
private theorem factMXABUOY47FWZ : ¬(TopologyByExample.SemiregularSpace (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLHO6BLOULP4D («conditional_rule.sum-semiregular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact6QZJ73MW57ZL : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCH3LZNG5AKUJ)) :=
  propLogicMOXRQAPASZVF _ _ _ factSJPVGGILOFCW factMXABUOY47FWZ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spCH3LZNG5AKUJ)) (h2 := h2))
private theorem factP3N5LJHPTNX3 : ¬(PreconnectedSpace (spCH3LZNG5AKUJ)) :=
  have _h257 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h258 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact2ZG3P2M5GPEV : ¬(DiscreteTopology (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAN5B66UYSJOE («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact5WCZOMXPXR7O : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCH3LZNG5AKUJ)) :=
  propLogicLWJE4IVQAAPA _ _ _ factP3N5LJHPTNX3 fact2ZG3P2M5GPEV (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCH3LZNG5AKUJ)) (h2 := h2))
private theorem factT7PRWMVKIR75 : TopologyByExample.FinitelyManyOrbitsSpace (spCH3LZNG5AKUJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factMBKX3KC6WEL3 Shared00.factEEEWST2QQGFR (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factWQH5VHXSS44B : TopologyByExample.OpenOrbitsSpace (spCH3LZNG5AKUJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNAWIMDTG2VVS Shared00.factU6CM7IEVFVL6 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factTAPUEUJ56V7P : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spCH3LZNG5AKUJ)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factGFKFR5NLJZ3A factK3C63LLBMPL3 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factBASN5TS3B7Z5 : TopologyByExample.StronglyLocallyHomogeneousSpace (spCH3LZNG5AKUJ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6HY7KDKBXEKP Shared00.factWPCRQSQVQBHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact3BBZWOXHUOPH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCH3LZNG5AKUJ)) :=
  propLogicFZEAF3T62IOK _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factXDOWYRJJGPNE Shared00.factRSWT63ZE73VV Shared00.factMTAAV7QTESTO Shared00.factIWY5P3HZGW6S («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factNCU7PGSBM726 : ¬(CompletelyRegularSpace (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEVIIXEJVXUS7 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factILRH6KJQBAZW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCH3LZNG5AKUJ)) :=
  propLogicHSOW4744KAQM _ _ factNCU7PGSBM726 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spCH3LZNG5AKUJ)))
private theorem factQAYHXFEVHIE5 : ¬(T2Space (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGIUPSOBXGW37 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factRUUC4BGIKZZJ : ¬(CompactSpace (spCH3LZNG5AKUJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact5KVXAT7N2XX4 : ¬(TopologicalSpace.MetrizableSpace (spCH3LZNG5AKUJ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOGFL34PCBGGL («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factWE7Q4PWKVLWQ : ¬(Finite (spCH3LZNG5AKUJ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem factLKSMF44O2GUB : ¬(TopologyByExample.RigidSpace (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factGBKUHZUUY6UY : ¬(TopologyByExample.FiniteHomeomorphismGroup (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factSETJ36SJZ5NB : ¬(TopologyByExample.CountableHomeomorphismGroup (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factQU5C56P4TN5N : ¬(TopologyByExample.AbelianHomeomorphismGroup (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factM4GNCF7I3ZBN : ¬(TopologyByExample.TorsionHomeomorphismGroup (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factTLBXYUCTH37H : ¬(TopologyByExample.CompactOpenHomeoGroup (spE23CAHFGCKBK)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factF3EMZ2NMHBE2 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
private theorem factBNFBXZVYWOIA : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factF3EMZ2NMHBE2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem factT6KJ2YA7HFGH : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factBNFBXZVYWOIA (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLMFMKNSDCFTR : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h302 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h302
private theorem factNG3ZD6D2JKBZ : ¬(TopologyByExample.HomogeneousSpace (spE23CAHFGCKBK)) :=
  have _h303 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h304 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factCW4TX75IATJ4 factT6KJ2YA7HFGH («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact7JCYZSXAICQF : T0Space (spE23CAHFGCKBK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFBQU5KX725OI Shared00.factSLEYVMJ2QO3M («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factANNDPBQAEZMX : ¬(T1Space (spE23CAHFGCKBK)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCLEP74RWPPUK («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factESDCDCBVXQBE : ¬(TopologyByExample.BihomogeneousSpace (spE23CAHFGCKBK)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7JCYZSXAICQF factANNDPBQAEZMX (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spE23CAHFGCKBK)))
private theorem factSTAYLMIPM3JN : ¬(TopologyByExample.SemiregularSpace (spE23CAHFGCKBK)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLHO6BLOULP4D («conditional_rule.sum-semiregular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factGJ5DGZXCJ2UB : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spE23CAHFGCKBK)) :=
  propLogicMOXRQAPASZVF _ _ _ factANNDPBQAEZMX factSTAYLMIPM3JN (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spE23CAHFGCKBK)) (h2 := h2))
private theorem factGTKOIOKUTFXJ : ¬(PreconnectedSpace (spE23CAHFGCKBK)) :=
  have _h318 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h319 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact6C6PEHL6ODAF : ¬(DiscreteTopology (spE23CAHFGCKBK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factTZSLGD5DQYSD : ¬(TopologyByExample.UniquelyHomogeneousSpace (spE23CAHFGCKBK)) :=
  propLogicLWJE4IVQAAPA _ _ _ factGTKOIOKUTFXJ fact6C6PEHL6ODAF (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spE23CAHFGCKBK)) (h2 := h2))
private theorem factFD3JEXADS6FS : TopologyByExample.FinitelyManyOrbitsSpace (spE23CAHFGCKBK) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I Shared00.factEEEWST2QQGFR (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factMHD6ESV7TSZ3 : TopologyByExample.OpenOrbitsSpace (spE23CAHFGCKBK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDY2QQQKSG7ZQ Shared00.factU6CM7IEVFVL6 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factOTOAXMJCNZ7S : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spE23CAHFGCKBK)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factDO7UM62I33SA factK3C63LLBMPL3 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factZQOMFOONRQ5I : TopologyByExample.StronglyLocallyHomogeneousSpace (spE23CAHFGCKBK) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDTZJAAOB7JCX Shared00.factWPCRQSQVQBHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact5N3UEHKYXO3P : ¬(TopologicalSpace.SeparableSpace (spE23CAHFGCKBK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFIKQ2BBQSTRE («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factIBYISFSUHL2C : TopologyByExample.CountableDenseHomogeneousSpace (spE23CAHFGCKBK) :=
  propLogicCMPIRBUYC3IY _ _ fact5N3UEHKYXO3P (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spE23CAHFGCKBK)) (h1 := h1))
private theorem factOHTFFZSXTTKC : ¬(CompletelyRegularSpace (spE23CAHFGCKBK)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEVIIXEJVXUS7 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factZVDLTSCYQEDS : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spE23CAHFGCKBK)) :=
  propLogicHSOW4744KAQM _ _ factOHTFFZSXTTKC (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spE23CAHFGCKBK)))
private theorem factOPZQ532WFXIU : ¬(T2Space (spE23CAHFGCKBK)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGIUPSOBXGW37 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factQ6BEUEAZJ6CV : ¬(CompactSpace (spE23CAHFGCKBK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact6IWCNS7RAN4N : ¬(TopologicalSpace.MetrizableSpace (spE23CAHFGCKBK)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOGFL34PCBGGL («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact4K7P7CHJTELX : ¬(Finite (spE23CAHFGCKBK)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem factJ3DNF2AQ3SYN : ¬(TopologyByExample.RigidSpace (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factVGNYRQGGYF7V : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factOMRKSAAATUDL : ¬(TopologyByExample.CountableHomeomorphismGroup (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factNWSWJZKMM5O6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factRO6IDF4FHUBA : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factBNMXMNMMPLSP : ¬(TopologyByExample.CompactOpenHomeoGroup (spZEP7KCKH2YIN)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34TI6M2XTMHS : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h363 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h363
  have h362 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h363
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h362
private theorem factA2TORZ7NUX5H : ¬(TopologyByExample.HomogeneousSpace (spZEP7KCKH2YIN)) :=
  have _h361 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h364 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition34TI6M2XTMHS
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factCW4TX75IATJ4 Shared00.factQGMJTNJGMRI2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact4MAVUEDYK6IF : ¬(TopologyByExample.BihomogeneousSpace (spZEP7KCKH2YIN)) :=
  propLogicHSOW4744KAQM _ _ factA2TORZ7NUX5H (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZEP7KCKH2YIN)))
private theorem fact6PDKYC6ZF4BB : ¬(T2Space (spZEP7KCKH2YIN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5UOXRVU5EYUJ («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factLO4XKCC7SK7P : ¬(PreirreducibleSpace (spZEP7KCKH2YIN)) :=
  have _h372 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h373 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factFVRICMKV26YT : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZEP7KCKH2YIN)) :=
  propLogicMOXRQAPASZVF _ _ _ fact6PDKYC6ZF4BB factLO4XKCC7SK7P (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spZEP7KCKH2YIN)) (h2 := h2))
private theorem factJDQ3ZEZIZTES : ¬(PreconnectedSpace (spZEP7KCKH2YIN)) :=
  have _h378 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h379 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition34TI6M2XTMHS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factUSJG2U4P67WO : ¬(DiscreteTopology (spZEP7KCKH2YIN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factXTBJXXROUJGJ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZEP7KCKH2YIN)) :=
  propLogicLWJE4IVQAAPA _ _ _ factJDQ3ZEZIZTES factUSJG2U4P67WO (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZEP7KCKH2YIN)) (h2 := h2))
private theorem factKHNEJ7PQNYNT : TopologyByExample.FinitelyManyOrbitsSpace (spZEP7KCKH2YIN) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I Shared00.factM4ZBDAXZEQQY (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factIMSYVBXXI2Q4 : TopologyByExample.OpenOrbitsSpace (spZEP7KCKH2YIN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDY2QQQKSG7ZQ Shared00.fact5L7VLO3FQXPZ («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact3CMWGCQHLT7R : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZEP7KCKH2YIN)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factDO7UM62I33SA Shared00.factKLRCSTY7PWCG («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact2DNOJRRH73I6 : TopologyByExample.StronglyLocallyHomogeneousSpace (spZEP7KCKH2YIN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDTZJAAOB7JCX Shared00.factW7LCEOYD2LWT («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factTYPDHYPQ6AA3 : TopologyByExample.CountableDenseHomogeneousSpace (spZEP7KCKH2YIN) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRVFYDAIE7BQS Shared00.factCQWQVR4B5RDS (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact5BCPGENOON35 : ¬(CompletelyRegularSpace (spZEP7KCKH2YIN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGJXCDHAL7ER6 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factYPVZXZTX63SB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZEP7KCKH2YIN)) :=
  propLogicHSOW4744KAQM _ _ fact5BCPGENOON35 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spZEP7KCKH2YIN)))
private theorem factMCCVXXKFB5JU : T1Space (spZEP7KCKH2YIN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZRHZEX2EPO5S Shared00.factSLNXFEIEW5TO («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factJGX23FNXDCHP : ¬(CompactSpace (spZEP7KCKH2YIN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factBGL3BFVKSWHH : ¬(TopologicalSpace.MetrizableSpace (spZEP7KCKH2YIN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factRLBLHAQRHPYU («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factV6BLYTRCQZIZ : ¬(Finite (spZEP7KCKH2YIN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factS3GGVZCWJEEK : T0Space (spZEP7KCKH2YIN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFBQU5KX725OI Shared00.factIW6MV2RDQ7H2 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43SDTSVMKY3F : ¬(TopologyByExample.RigidSpace (spQZPLWXHQKTLQ)) := by
  have h409 : ((TopologyByExample.RigidSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.RigidSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.RigidSpace (spRRY4JR36GU53)))
  have h408 : ¬(TopologyByExample.RigidSpace (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spQZPLWXHQKTLQ)) (TopologyByExample.RigidSpace (spRRY4JR36GU53)) fact3D4GT36EEZGF h409
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPDPYWUV6FQVS : ¬(TopologyByExample.FiniteHomeomorphismGroup (spQZPLWXHQKTLQ)) := by
  have h411 : ((TopologyByExample.FiniteHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)))
  have h410 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spQZPLWXHQKTLQ)) (TopologyByExample.FiniteHomeomorphismGroup (spRRY4JR36GU53)) fact725EEJPA7ZW2 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG6IL537SAF2T : TopologyByExample.CountableHomeomorphismGroup (spQZPLWXHQKTLQ) := by
  have h413 : ((TopologyByExample.CountableHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53)))
  have h412 : TopologyByExample.CountableHomeomorphismGroup (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spQZPLWXHQKTLQ)) (TopologyByExample.CountableHomeomorphismGroup (spRRY4JR36GU53)) factXWPMM3CPUDWR h413
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32AFJC757DU4 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spQZPLWXHQKTLQ)) := by
  have h415 : ((TopologyByExample.AbelianHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)))
  have h414 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.AbelianHomeomorphismGroup (spQZPLWXHQKTLQ)) (TopologyByExample.AbelianHomeomorphismGroup (spRRY4JR36GU53)) factBFENL3YY5RXG h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWQVWT555ZRIA : ¬(TopologyByExample.TorsionHomeomorphismGroup (spQZPLWXHQKTLQ)) := by
  have h417 : ((TopologyByExample.TorsionHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53)))
  have h416 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spQZPLWXHQKTLQ)) (TopologyByExample.TorsionHomeomorphismGroup (spRRY4JR36GU53)) factSJMHM3N3N5GX h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVWP7FEZ43CXJ : TopologyByExample.CompactOpenHomeoGroup (spQZPLWXHQKTLQ) := by
  have h419 : ((TopologyByExample.CompactOpenHomeoGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spRRY4JR36GU53)))
  have h418 : TopologyByExample.CompactOpenHomeoGroup (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (TopologyByExample.CompactOpenHomeoGroup (spQZPLWXHQKTLQ)) (TopologyByExample.CompactOpenHomeoGroup (spRRY4JR36GU53)) factOP7LBFQME7RW h419
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVSZG4QM4ODSR : Countable (spQZPLWXHQKTLQ) := by
  have h423 : ((Countable (spQZPLWXHQKTLQ)) ↔ (Countable (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spQZPLWXHQKTLQ)) ↔ (Countable (spRRY4JR36GU53)))
  have h422 : Countable (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (Countable (spQZPLWXHQKTLQ)) (Countable (spRRY4JR36GU53)) factXI4WUBXNT5N3 h423
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIFUA7YKB6BBX : BaireSpace (spQZPLWXHQKTLQ) := by
  have h425 : (((BaireSpace (spQZPLWXHQKTLQ)))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (spQZPLWXHQKTLQ))))
  have h424 : BaireSpace (spQZPLWXHQKTLQ) := propLogicQ2XXCAEDUIB6 (BaireSpace (spQZPLWXHQKTLQ)) h425
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTHHZGRXKAFDN : ¬(AlexandrovDiscrete (spRRY4JR36GU53)) := by
  have h428 : (AlexandrovDiscrete (spRRY4JR36GU53)) → (T1Space (spRRY4JR36GU53)) → (DiscreteTopology (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : AlexandrovDiscrete (spRRY4JR36GU53) := h1
    let : T1Space (spRRY4JR36GU53) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (spRRY4JR36GU53))
  have h427 : ¬(AlexandrovDiscrete (spRRY4JR36GU53)) := propLogicT6Q6UI2ZKA6R (AlexandrovDiscrete (spRRY4JR36GU53)) (DiscreteTopology (spRRY4JR36GU53)) (T1Space (spRRY4JR36GU53)) factDFQVQAIMQICG factMHQO2MEXHNAB h428
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAKRRUYV4FE75 : ¬(AlexandrovDiscrete (spQZPLWXHQKTLQ)) := by
  have h429 : (((AlexandrovDiscrete (spQZPLWXHQKTLQ)) → (AlexandrovDiscrete (spRRY4JR36GU53)))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (spQZPLWXHQKTLQ)) → (AlexandrovDiscrete (spRRY4JR36GU53))))
  have h426 : ¬(AlexandrovDiscrete (spQZPLWXHQKTLQ)) := propLogicFMFBO3QBI4TO (AlexandrovDiscrete (spQZPLWXHQKTLQ)) (AlexandrovDiscrete (spRRY4JR36GU53)) factTHHZGRXKAFDN h429
  exact h426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL3LOG2TXPQEL : ¬(TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) := by
  have h430 : (Countable (spQZPLWXHQKTLQ)) → (BaireSpace (spQZPLWXHQKTLQ)) → (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) → (AlexandrovDiscrete (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2 h3
    let : Countable (spQZPLWXHQKTLQ) := h1
    let : BaireSpace (spQZPLWXHQKTLQ) := h2
    let : TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (spQZPLWXHQKTLQ))
  have h421 : ¬(TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) := propLogicIJYWD4CHIYP5 (AlexandrovDiscrete (spQZPLWXHQKTLQ)) (BaireSpace (spQZPLWXHQKTLQ)) (Countable (spQZPLWXHQKTLQ)) (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) factVSZG4QM4ODSR factIFUA7YKB6BBX factAKRRUYV4FE75 h430
  exact h421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2RD2Y22JQTJW : ¬(TopologyByExample.HomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h431 : (TopologyByExample.HomogeneousSpace (spQZPLWXHQKTLQ)) → (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : TopologyByExample.HomogeneousSpace (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ))
  have h420 : ¬(TopologyByExample.HomogeneousSpace (spQZPLWXHQKTLQ)) := propLogicHSOW4744KAQM (TopologyByExample.HomogeneousSpace (spQZPLWXHQKTLQ)) (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) factL3LOG2TXPQEL h431
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPX4EATZUZXC6 : T0Space (spQZPLWXHQKTLQ) := by
  have h434 : ((T0Space (spQZPLWXHQKTLQ)) ↔ (T0Space (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spQZPLWXHQKTLQ)) ↔ (T0Space (spRRY4JR36GU53)))
  have h433 : T0Space (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (T0Space (spQZPLWXHQKTLQ)) (T0Space (spRRY4JR36GU53)) factY66MEQPQURNI h434
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6G33GJOS5MXZ : TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ) := by
  have h437 : ((TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ)) ↔ (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ)) ↔ (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)))
  have h436 : TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ)) (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) factWKMPCPLXRAGI h437
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBL3DUEBTKMWD : ¬(Finite (spQZPLWXHQKTLQ)) := by
  have h439 : ((Finite (spQZPLWXHQKTLQ)) ↔ (Finite (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spQZPLWXHQKTLQ)) ↔ (Finite (spRRY4JR36GU53)))
  have h438 : ¬(Finite (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (Finite (spQZPLWXHQKTLQ)) (Finite (spRRY4JR36GU53)) factRPB54HE2HADK h439
  exact h438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKKV6TXNBOGZL : ¬(T1Space (spQZPLWXHQKTLQ)) := by
  have h440 : (Countable (spQZPLWXHQKTLQ)) → (T1Space (spQZPLWXHQKTLQ)) → (TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ)) → (BaireSpace (spQZPLWXHQKTLQ)) → (Finite (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2 h3 h4
    let : Countable (spQZPLWXHQKTLQ) := h1
    let : T1Space (spQZPLWXHQKTLQ) := h2
    let : TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ) := h3
    let : BaireSpace (spQZPLWXHQKTLQ) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (spQZPLWXHQKTLQ))
  have h435 : ¬(T1Space (spQZPLWXHQKTLQ)) := propLogicTFW7ZBK2U43U (BaireSpace (spQZPLWXHQKTLQ)) (Countable (spQZPLWXHQKTLQ)) (Finite (spQZPLWXHQKTLQ)) (TopologicalSpace.NoetherianSpace (spQZPLWXHQKTLQ)) (T1Space (spQZPLWXHQKTLQ)) factVSZG4QM4ODSR fact6G33GJOS5MXZ factIFUA7YKB6BBX factBL3DUEBTKMWD h440
  exact h435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWF4VFQH6I6VH : ¬(TopologyByExample.BihomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h441 : (T0Space (spQZPLWXHQKTLQ)) → (TopologyByExample.BihomogeneousSpace (spQZPLWXHQKTLQ)) → (T1Space (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2
    let : T0Space (spQZPLWXHQKTLQ) := h1
    let : TopologyByExample.BihomogeneousSpace (spQZPLWXHQKTLQ) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (spQZPLWXHQKTLQ))
  have h432 : ¬(TopologyByExample.BihomogeneousSpace (spQZPLWXHQKTLQ)) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace (spQZPLWXHQKTLQ)) (T0Space (spQZPLWXHQKTLQ)) (T1Space (spQZPLWXHQKTLQ)) factPX4EATZUZXC6 factKKV6TXNBOGZL h441
  exact h432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCFXRLNEVYXBF : TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53) := by
  have h448 : (Countable (spRRY4JR36GU53)) → (T1Space (spRRY4JR36GU53)) → (TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : Countable (spRRY4JR36GU53) := h1
    let : T1Space (spRRY4JR36GU53) := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53))
  have h447 : TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53) := propLogicVXPYTCAQVOBL (Countable (spRRY4JR36GU53)) (T1Space (spRRY4JR36GU53)) (TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53)) factXI4WUBXNT5N3 factDFQVQAIMQICG h448
  exact h447
private theorem factAKEYJYH52JE6 : ¬(TopologyByExample.BiconnectedSpace (spRRY4JR36GU53)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.mixed
    exact (TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHCR52ZE3REK5 : ¬(Subsingleton (spRRY4JR36GU53)) := by
  have h451 : (Subsingleton (spRRY4JR36GU53)) → (TopologyByExample.BiconnectedSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : Subsingleton (spRRY4JR36GU53) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (spRRY4JR36GU53))
  have h449 : ¬(Subsingleton (spRRY4JR36GU53)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (spRRY4JR36GU53)) (Subsingleton (spRRY4JR36GU53)) factAKEYJYH52JE6 h451
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDMAENQP6KX4H : ¬(TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) := by
  have h452 : (TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53)) → (TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) → (Subsingleton (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (spRRY4JR36GU53))
  have h446 : ¬(TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) := propLogicNDFIW4KYMVYV (TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) (Subsingleton (spRRY4JR36GU53)) (TopologyByExample.TotallyPathDisconnectedSpace (spRRY4JR36GU53)) factCFXRLNEVYXBF factHCR52ZE3REK5 h452
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYFT7ZDX7WUVE : ¬(TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)) := by
  have h453 : (TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)) → (TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1
    let : TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53) := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53))
  have h445 : ¬(TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)) := propLogicBTI3WTX5LYSO (TopologyByExample.PathPreconnectedSpace (spRRY4JR36GU53)) (TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)) factDMAENQP6KX4H h453
  exact h445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQX7NAYKFDHQC : ¬(TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) := by
  have h454 : ((TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-ultraconnected» (X := X) : (TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)))
  have h444 : ¬(TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) (TopologyByExample.UltraconnectedSpace (spRRY4JR36GU53)) factYFT7ZDX7WUVE h454
  exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ5CANPV72YLS : ¬(IndiscreteTopology (spQZPLWXHQKTLQ)) := by
  have h455 : (IndiscreteTopology (spQZPLWXHQKTLQ)) → (TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : IndiscreteTopology (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ))
  have h443 : ¬(IndiscreteTopology (spQZPLWXHQKTLQ)) := propLogicHSOW4744KAQM (IndiscreteTopology (spQZPLWXHQKTLQ)) (TopologyByExample.UltraconnectedSpace (spQZPLWXHQKTLQ)) factQX7NAYKFDHQC h455
  exact h443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNU6RPQR2EAVX : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h456 : (TopologyByExample.StronglyTwoHomogeneousSpace (spQZPLWXHQKTLQ)) → (¬(T1Space (spQZPLWXHQKTLQ))) → (IndiscreteTopology (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := X) (h2 := h2) : IndiscreteTopology (spQZPLWXHQKTLQ))
  have h442 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQZPLWXHQKTLQ)) := propLogicMOXRQAPASZVF (IndiscreteTopology (spQZPLWXHQKTLQ)) (TopologyByExample.StronglyTwoHomogeneousSpace (spQZPLWXHQKTLQ)) (T1Space (spQZPLWXHQKTLQ)) factKKV6TXNBOGZL factZ5CANPV72YLS h456
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGYUL4M4U5E2Z : TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ) := by
  have h459 : (((TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ)))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ))))
  have h458 : TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ)) h459
  exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBEVVHVM23Q7B : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h460 : (TopologyByExample.UniquelyHomogeneousSpace (spQZPLWXHQKTLQ)) → (TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ)) → (Finite (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spQZPLWXHQKTLQ) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spQZPLWXHQKTLQ))
  have h457 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQZPLWXHQKTLQ)) := propLogic4Y7JZ2XRXGXJ (Finite (spQZPLWXHQKTLQ)) (TopologyByExample.HomeomorphismFixedPointProperty (spQZPLWXHQKTLQ)) (TopologyByExample.UniquelyHomogeneousSpace (spQZPLWXHQKTLQ)) factGYUL4M4U5E2Z factBL3DUEBTKMWD h460
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDPFGKFL3MJV2 : TopologyByExample.FinitelyManyOrbitsSpace (spQZPLWXHQKTLQ) := by
  have h462 : ((TopologyByExample.FinitelyManyOrbitsSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53)))
  have h461 : TopologyByExample.FinitelyManyOrbitsSpace (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spQZPLWXHQKTLQ)) (TopologyByExample.FinitelyManyOrbitsSpace (spRRY4JR36GU53)) factLPWOVHKMGLRL h462
  exact h461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOQSJGCE4DHHE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h464 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spQZPLWXHQKTLQ)) → (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ))
  have h463 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spQZPLWXHQKTLQ)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spQZPLWXHQKTLQ)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spQZPLWXHQKTLQ)) factL3LOG2TXPQEL h464
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK2PWWSV56Z7H : TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ) := by
  have h467 : (((TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ)))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ))))
  have h466 : TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ) := propLogicQ2XXCAEDUIB6 (TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ)) h467
  exact h466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOFHWWC7CIPP3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQZPLWXHQKTLQ)) := by
  have h468 : (TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ)) → (TopologyByExample.CountableDenseHomogeneousSpace (spQZPLWXHQKTLQ)) → (T1Space (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2
    let : TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (spQZPLWXHQKTLQ) := h2
    exact («conditional_rule.separable-cdh-implies-t1» (X := X) : T1Space (spQZPLWXHQKTLQ))
  have h465 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQZPLWXHQKTLQ)) := propLogicNXLAYIACK4BU (TopologyByExample.CountableDenseHomogeneousSpace (spQZPLWXHQKTLQ)) (TopologicalSpace.SeparableSpace (spQZPLWXHQKTLQ)) (T1Space (spQZPLWXHQKTLQ)) factK2PWWSV56Z7H factKKV6TXNBOGZL h468
  exact h465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factL4EBZ6PK4TLR : CompactSpace (spQZPLWXHQKTLQ) := by
  have h472 : ((CompactSpace (spQZPLWXHQKTLQ)) ↔ (CompactSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spQZPLWXHQKTLQ)) ↔ (CompactSpace (spRRY4JR36GU53)))
  have h471 : CompactSpace (spQZPLWXHQKTLQ) := propLogicKYWSBY647C7G (CompactSpace (spQZPLWXHQKTLQ)) (CompactSpace (spRRY4JR36GU53)) factYC27PFKBDUF7 h472
  exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV7K7YC7PCYNF : ¬(TopologyByExample.ScatteredSpace (spRRY4JR36GU53)) := by
  have h475 : (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) → (TopologyByExample.ScatteredSpace (spRRY4JR36GU53)) → (Finite (spRRY4JR36GU53)) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spRRY4JR36GU53) := h1
    let : TopologyByExample.ScatteredSpace (spRRY4JR36GU53) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (spRRY4JR36GU53))
  have h474 : ¬(TopologyByExample.ScatteredSpace (spRRY4JR36GU53)) := propLogicHXGCY2TARWSJ (Finite (spRRY4JR36GU53)) (TopologicalSpace.NoetherianSpace (spRRY4JR36GU53)) (TopologyByExample.ScatteredSpace (spRRY4JR36GU53)) factWKMPCPLXRAGI factRPB54HE2HADK h475
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR533ZHHYVDZC : ¬(TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) := by
  have h476 : ((TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.ScatteredSpace (spRRY4JR36GU53))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) ↔ (TopologyByExample.ScatteredSpace (spRRY4JR36GU53)))
  have h473 : ¬(TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) (TopologyByExample.ScatteredSpace (spRRY4JR36GU53)) factV7K7YC7PCYNF h476
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKFWCY6AVVY6H : ¬(T2Space (spQZPLWXHQKTLQ)) := by
  have h477 : (CompactSpace (spQZPLWXHQKTLQ)) → (T2Space (spQZPLWXHQKTLQ)) → (Countable (spQZPLWXHQKTLQ)) → (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2 h3
    let : CompactSpace (spQZPLWXHQKTLQ) := h1
    let : T2Space (spQZPLWXHQKTLQ) := h2
    let : Countable (spQZPLWXHQKTLQ) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ))
  have h470 : ¬(T2Space (spQZPLWXHQKTLQ)) := propLogicHCJW77YT22FH (CompactSpace (spQZPLWXHQKTLQ)) (Countable (spQZPLWXHQKTLQ)) (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) (T2Space (spQZPLWXHQKTLQ)) factL4EBZ6PK4TLR factVSZG4QM4ODSR factR533ZHHYVDZC h477
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCXJFDASZSX4S : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQZPLWXHQKTLQ)) := by
  have h478 : (T0Space (spQZPLWXHQKTLQ)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spQZPLWXHQKTLQ)) → (T2Space (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1 h2
    let : T0Space (spQZPLWXHQKTLQ) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spQZPLWXHQKTLQ) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spQZPLWXHQKTLQ))
  have h469 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQZPLWXHQKTLQ)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spQZPLWXHQKTLQ)) (T0Space (spQZPLWXHQKTLQ)) (T2Space (spQZPLWXHQKTLQ)) factPX4EATZUZXC6 factKFWCY6AVVY6H h478
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTWA4673JHMOV : TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ) := by
  have h481 : (((TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ)))) := by
    clear * -
    let X : Type _ := spRRY4JR36GU53
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ))))
  have h480 : TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ)) h481
  exact h480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factULHCBAYCBGDU : PreconnectedSpace (spQZPLWXHQKTLQ) := by
  have h482 : (TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ)) → (PreconnectedSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spQZPLWXHQKTLQ))
  have h479 : PreconnectedSpace (spQZPLWXHQKTLQ) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spQZPLWXHQKTLQ)) (TopologyByExample.PathPreconnectedSpace (spQZPLWXHQKTLQ)) factTWA4673JHMOV h482
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKI6KXTI6RWMR : ¬(TopologicalSpace.MetrizableSpace (spQZPLWXHQKTLQ)) := by
  have h484 : (TopologicalSpace.MetrizableSpace (spQZPLWXHQKTLQ)) → (T2Space (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : TopologicalSpace.MetrizableSpace (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (spQZPLWXHQKTLQ))
  have h483 : ¬(TopologicalSpace.MetrizableSpace (spQZPLWXHQKTLQ)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spQZPLWXHQKTLQ)) (T2Space (spQZPLWXHQKTLQ)) factKFWCY6AVVY6H h484
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4PYBDAINSZQL : ¬(DiscreteTopology (spQZPLWXHQKTLQ)) := by
  have h486 : (DiscreteTopology (spQZPLWXHQKTLQ)) → (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) := by
    clear * -
    let X : Type _ := spQZPLWXHQKTLQ
    intro h1
    let : DiscreteTopology (spQZPLWXHQKTLQ) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ))
  have h485 : ¬(DiscreteTopology (spQZPLWXHQKTLQ)) := propLogicHSOW4744KAQM (DiscreteTopology (spQZPLWXHQKTLQ)) (TopologyByExample.ScatteredSpace (spQZPLWXHQKTLQ)) factR533ZHHYVDZC h486
  exact h485
private theorem factBPMT337C2QSR : ¬(TopologyByExample.RigidSpace (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factQMS5OXFHFSIM : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4M2PGQJ4MWRR : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factOZS2NXKT7NSW : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVZZZ7YH5BMNX : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factNRVAIOCVCYAQ : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6GCGYAF24G2Q)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factP674HZ4WDDYT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h500 : Nonempty (ℕ → ℕ) := inferInstance
  exact h500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6DJC4W72KJFB : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h502 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h502
private theorem factVPU2QGJOGQM3 : ¬(TopologyByExample.HomogeneousSpace (sp6GCGYAF24G2Q)) :=
  have _h501 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h503 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factV7XBV4C2KWCK Shared00.factO5X6XJ6GJDOF («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factRNBGI6FOI5VC : ¬(TopologyByExample.BihomogeneousSpace (sp6GCGYAF24G2Q)) :=
  propLogicHSOW4744KAQM _ _ factVPU2QGJOGQM3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6GCGYAF24G2Q)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL4T6INJ3IRQA : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h510 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h510
private theorem factP3L3NHE7ROES : ¬(PreconnectedSpace (sp6GCGYAF24G2Q)) :=
  have _h509 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h511 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5GDCEOFAVA3U : ¬(TotallySeparatedSpace (sp6GCGYAF24G2Q)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHUDZEYSEO2WM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6GCGYAF24G2Q)) :=
  propLogicYFONIEFLNX4A _ _ _ factP3L3NHE7ROES fact5GDCEOFAVA3U (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6GCGYAF24G2Q)) (h2 := h2))
private theorem factHGIG67VUBBND : ¬(DiscreteTopology (sp6GCGYAF24G2Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSWDMGKCUXDGA : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6GCGYAF24G2Q)) :=
  propLogicLWJE4IVQAAPA _ _ _ factP3L3NHE7ROES factHGIG67VUBBND (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6GCGYAF24G2Q)) (h2 := h2))
private theorem factCK7GWI4AYI67 : TopologyByExample.FinitelyManyOrbitsSpace (sp6GCGYAF24G2Q) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHE5QULBVP2H Shared00.factOYB62SPGF5QU (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6TEADWM5AA3P : TopologyByExample.OpenOrbitsSpace (sp6GCGYAF24G2Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact6QRCJBQEHPBU Shared00.factQI7B4BJKHYG2 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factUV2P6H6XFN5S : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6GCGYAF24G2Q)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factU3N3TVTXNVRE Shared00.factPY23J2EH4IRT («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact7FO3XUM22LHD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6GCGYAF24G2Q)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2R5R3WZ7NPBA («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact25NIEADXIH5H : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6GCGYAF24G2Q)) :=
  have _h529 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h530 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factS3AVZIU5ZFIB Shared00.factDR4IJU3JCRNP Shared00.factV7XBV4C2KWCK Shared00.factO5X6XJ6GJDOF Shared00.factMNA3O55LJPIY («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZJPZMUOUNVBJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6GCGYAF24G2Q)) :=
  propLogicHSOW4744KAQM _ _ factRNBGI6FOI5VC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6GCGYAF24G2Q)))
private theorem factDH5FAGMDEUQJ : T1Space (sp6GCGYAF24G2Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2BL7I3WPHVZ6 Shared00.factXKITOFEEEWUT («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXXQZK46UYOPI : T2Space (sp6GCGYAF24G2Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact32SZLID7SGOF Shared00.factH734G6Z2BWRW («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPBO5YX4XWPIO : ¬(CompactSpace (sp6GCGYAF24G2Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factP7NSPPCH3AC7 : TopologicalSpace.MetrizableSpace (sp6GCGYAF24G2Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQ4W7S2NVTA36 Shared00.factOO27OHBZLT2N («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4ZT646AWZBKG : ¬(Finite (sp6GCGYAF24G2Q)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4MJ76ROK7JUY : T0Space (sp6GCGYAF24G2Q) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFEKHBV24A2NF Shared00.factJHJMDB5S7YV3 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHMDGQQGLGH2R : ¬(TopologyByExample.RigidSpace (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factCTUOX7WLRZBI : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factPGSKK4QAGN4J : ¬(TopologyByExample.CountableHomeomorphismGroup (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factISWR3FKJ2IEJ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factA6CZYKZUJXE6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factQVFYUQQRA4F6 : ¬(TopologyByExample.CompactOpenHomeoGroup (spCCOQD5YYAAXT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factP674HZ4WDDYT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h559 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h559
private theorem factIATRHRX6VGEB : ¬(TopologyByExample.HomogeneousSpace (spCCOQD5YYAAXT)) :=
  have _h560 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  have _h561 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factVRBLL2DX3FKH Shared00.factV7XBV4C2KWCK («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factBVYYRLTTNL6K : ¬(TopologyByExample.BihomogeneousSpace (spCCOQD5YYAAXT)) :=
  propLogicHSOW4744KAQM _ _ factIATRHRX6VGEB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCCOQD5YYAAXT)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h567 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h567
private theorem factRPSIF24CBFMC : ¬(PreconnectedSpace (spCCOQD5YYAAXT)) :=
  have _h568 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  have _h569 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factICMGO7Q52EC7 : ¬(TotallySeparatedSpace (spCCOQD5YYAAXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factXEBRP6T6GBED : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCCOQD5YYAAXT)) :=
  propLogicYFONIEFLNX4A _ _ _ factRPSIF24CBFMC factICMGO7Q52EC7 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spCCOQD5YYAAXT)) (h2 := h2))
private theorem factS7VGW5HNYECF : ¬(DiscreteTopology (spCCOQD5YYAAXT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factACZ7XSOP5EGF : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCCOQD5YYAAXT)) :=
  propLogicLWJE4IVQAAPA _ _ _ factRPSIF24CBFMC factS7VGW5HNYECF (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCCOQD5YYAAXT)) (h2 := h2))
private theorem fact72GRGSUPCDMK : TopologyByExample.FinitelyManyOrbitsSpace (spCCOQD5YYAAXT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factF5BJP6JX5D2B Shared00.factVHE5QULBVP2H (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factRC4YIHNKWKZZ : TopologyByExample.OpenOrbitsSpace (spCCOQD5YYAAXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJNINGMKO2W4N Shared00.fact6QRCJBQEHPBU («conditional_rule.sum-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factMNWO5AH6ECMU : TopologyByExample.HomeomorphismFixedPointProperty (spCCOQD5YYAAXT) :=
  have _h583 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  have _h584 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicV6SBFFCWOE6F _ _ _ _ Shared00.factVRBLL2DX3FKH Shared00.factV7XBV4C2KWCK Shared00.factC3UABDIBKZO6 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factD5BMLGIG6ZA6 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spCCOQD5YYAAXT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact4Z7EKAG5PJZ3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factMIUMJ2RCY7QZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spCCOQD5YYAAXT)) :=
  have _h589 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  have _h590 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared00.factJCCGHPON2GYX Shared00.factS3AVZIU5ZFIB Shared00.factVRBLL2DX3FKH Shared00.factV7XBV4C2KWCK Shared00.factT4Z4TXHAOYZD («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factIKRD4MTHBP4R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCCOQD5YYAAXT)) :=
  propLogicHSOW4744KAQM _ _ factBVYYRLTTNL6K (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCCOQD5YYAAXT)))
private theorem factYFDXHMRRXLZR : T1Space (spCCOQD5YYAAXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPADHTZG5TW3M Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact7AKTCHYJ4R2S : T2Space (spCCOQD5YYAAXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSV5XQVAVPYCR Shared00.fact32SZLID7SGOF («conditional_rule.sum-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factSUUG3V2VUCPF : ¬(CompactSpace (spCCOQD5YYAAXT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact2V4ZPTN6Z36E : TopologicalSpace.MetrizableSpace (spCCOQD5YYAAXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTVNPMGDMDN6V Shared00.factQ4W7S2NVTA36 («conditional_rule.sum-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factZ27K2MVQSKOV : ¬(Finite (spCCOQD5YYAAXT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.sum-finite» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factLXJDIZFXOW6W : T0Space (spCCOQD5YYAAXT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factRSRWZJONZ46K Shared00.factFEKHBV24A2NF («conditional_rule.sum-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h608
private theorem factQFRUT7O2XRZK : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (Circle))) :=
  have _h607 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h609 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factXC2DF7SFIS7L : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h612 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h613 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factLZ54FCRUHBMM : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h616 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h617 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factZHQMWJ6I6EKV : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h620 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h621 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factFHOM6AGDDYOP : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h624 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h625 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact7TSP5T4TWORQ : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) × (Circle))) :=
  have _h628 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic7VBNBZ2AMHZD _ _ _ _ Shared00.fact32SZLID7SGOF Shared00.factWAWTMTDH57HF Shared00.factP674HZ4WDDYT («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factZUZJAXXCGNGB : TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factSPOOHTDKURAY Shared00.fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factLS5CXA77L7XD : TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact6QLTETACSYGQ Shared00.factO3ML7JGPAGWD (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factR2M3Z4VFPNGL : ¬(PreconnectedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h636 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h637 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factCSCEZPFMP6G3 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factF3XCEUYTWJGK : ¬(TotallySeparatedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h640 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h641 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factIMTIPWVTUN3N : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogicYFONIEFLNX4A _ _ _ factR2M3Z4VFPNGL factF3XCEUYTWJGK (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) × (Circle))) (h2 := h2))
private theorem factF3J23DIWV6VF : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  have _h645 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h646 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.factSPOOHTDKURAY Shared00.factP4C25VP3MT7I («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factEF6B7F3ZZHNR : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHE5QULBVP2H Shared00.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factXYX23B2R2PUI : TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact6QRCJBQEHPBU Shared00.fact74C5KRSTCBAD (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factDNUESAIB7XLJ : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) × (Circle))) :=
  have _h653 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h654 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factU3N3TVTXNVRE («conditional_rule.product-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factRWFBU3IOL27N : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBBYOC3E5WOK3 Shared00.factKXM4P5V2OUKI (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factDENLQ5JL3SKB : T2Space ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact32SZLID7SGOF Shared00.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factSA6WFKSLEMJU : SecondCountableTopology ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factKH3PD26I725J Shared00.factZMIH2WLE7WN7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
private theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
private theorem factC2LOYJBRE7F4 : RegularSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ fact64RFBAA7DS3F («conditional_rule.countable-power-regular» (X := (ℕ)))
private theorem factASDRJ5RAZH5E : RegularSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factC2LOYJBRE7F4 Shared00.factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factO3WEPB5VJDK6 : BaireSpace (ℕ → ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factBBYOC3E5WOK3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem factSDUJA2DN3FQD : BaireSpace ((ℕ → ℕ) × (Circle)) :=
  have _h675 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h676 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicG2J6RBBCFYJZ _ _ _ _ _ _ _ factO3WEPB5VJDK6 Shared00.factK6TBV6VPJPSI Shared00.factMXVWA6YAETVL («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factXRGMMZ35J4OB : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (Circle))) :=
  have _h679 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h680 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factXOWZCQJPMTKT : ¬(LocallyConnectedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h683 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h684 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factQWVXODFATTA5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factDENLQ5JL3SKB factSA6WFKSLEMJU factZUZJAXXCGNGB factASDRJ5RAZH5E factSDUJA2DN3FQD factXRGMMZ35J4OB factXOWZCQJPMTKT (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → ℕ) × (Circle))) (h7 := h7))
private theorem factDK4L63AUN35S : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogic35ABAMOZBBM3 _ _ _ factRWFBU3IOL27N factQWVXODFATTA5 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((ℕ → ℕ) × (Circle))))
private theorem factO4P472JY3SMM : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factSKJD3FISHEVW Shared00.factUGFSLWTW37TR (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact2TSTDESDGVLT : T1Space ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact2BL7I3WPHVZ6 Shared00.factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factWRKIRIOIRVAY : ¬(CompactSpace ((ℕ → ℕ) × (Circle))) :=
  have _h693 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h694 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factBB2CGXBQ5MCR : TopologicalSpace.MetrizableSpace ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQ4W7S2NVTA36 Shared00.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factCIELBAUWU7K6 : ¬(DiscreteTopology ((ℕ → ℕ) × (Circle))) :=
  have _h699 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem factINAPDBAYBAUA : ¬(Finite ((ℕ → ℕ) × (Circle))) :=
  have _h702 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h703 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact6PWTN3QNUDT5 : T0Space ((ℕ → ℕ) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factFEKHBV24A2NF Shared00.factHJL5TOA66M42 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSADU7DVSWAMH : Nonempty (ℕ → ℝ) := by
  have h709 : Nonempty (ℕ → ℝ) := inferInstance
  exact h709
private theorem factQOWOKAMC4U5Y : ¬(TopologyByExample.RigidSpace (spOJQUFQ3NA2RD)) :=
  have _h708 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h710 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ factGGSE5TACYWXR («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact6ZISIFOBXE7P : ¬(TopologyByExample.FiniteHomeomorphismGroup (spOJQUFQ3NA2RD)) :=
  have _h713 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h714 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ factKANM4FJRJSLD («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factPVRUF3QQAG72 : ¬(TopologyByExample.CountableHomeomorphismGroup (spOJQUFQ3NA2RD)) :=
  have _h717 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h718 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ factSBNMP5TC67B6 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factJ3OD43U4D3WP : ¬(TopologyByExample.AbelianHomeomorphismGroup (spOJQUFQ3NA2RD)) :=
  have _h721 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h722 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ fact25PYDDEOPDWQ («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factDUUWP2LPTKFT : ¬(TopologyByExample.TorsionHomeomorphismGroup (spOJQUFQ3NA2RD)) :=
  have _h725 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h726 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ fact6LIPYSCUECZU («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factFQAI6U2LGWKG : T2Space (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factL2R2SRW6CPR6 («conditional_rule.countable-power-t2» (X := (ℝ)))
private theorem factDGWNV475I6W2 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
private theorem factIPTOULGSZWWE : ¬(TopologyByExample.CompactOpenHomeoGroup (spOJQUFQ3NA2RD)) :=
  have _h731 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicRUSYUGIJ3EIT _ _ _ _ Shared00.factH734G6Z2BWRW factFQAI6U2LGWKG factDGWNV475I6W2 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
private theorem factZV3LPOKLV3CB : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2DAQQPSB2EQA (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
private theorem factFNJ7FOA5OTDF : TopologyByExample.HomogeneousSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact54C2NL2RTFHL factZV3LPOKLV3CB (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factI32JD5S6NSWH : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
private theorem factHHKDU5WUMUAB : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic2ONNXVYZFURY _ _ factI32JD5S6NSWH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
private theorem factQCW5UTDEU34Z : TopologyByExample.BihomogeneousSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factGM427PHMRZVR factHHKDU5WUMUAB (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factJ2JISOAGQBIO : ¬(TopologyByExample.PathPreconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h745 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h746 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factO64FDBHVQW7D («conditional_rule.product-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factTUZMNRUSQP5A : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h749 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h750 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factEWATEF2HCZK5 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factHU2SUQVTZNGS : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spOJQUFQ3NA2RD)) :=
  propLogicYFONIEFLNX4A _ _ _ factJ2JISOAGQBIO factTUZMNRUSQP5A (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (spOJQUFQ3NA2RD)) (h2 := h2))
private theorem factPUNV23I6YLEM : ¬(TopologyByExample.UniquelyHomogeneousSpace (spOJQUFQ3NA2RD)) :=
  have _h754 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h755 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared00.fact54C2NL2RTFHL factBLUI27WXTB4Q («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factBY45KMLZYLXE : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factZV3LPOKLV3CB (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℝ)))
private theorem factBQZ3LXEAZJLD : TopologyByExample.FinitelyManyOrbitsSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOYB62SPGF5QU factBY45KMLZYLXE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factRHBTCNBIICZT : TopologyByExample.OpenOrbitsSpace (ℕ → ℝ) :=
  propLogic2ONNXVYZFURY _ _ factZV3LPOKLV3CB (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → ℝ)))
private theorem factFWHZ4PJ23F63 : TopologyByExample.OpenOrbitsSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factQI7B4BJKHYG2 factRHBTCNBIICZT (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact66PO24DXVOX3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spOJQUFQ3NA2RD)) :=
  have _h766 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h767 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ Shared00.factPY23J2EH4IRT («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factFBCWREMITDUI : T1Space (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factX7E4JT5B7UY7 («conditional_rule.countable-power-t1» (X := (ℝ)))
private theorem factW45RSMIJ5DPJ : T1Space (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factXKITOFEEEWUT factFBCWREMITDUI (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factEDKHJA43SFQQ : PreconnectedSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factGL3NJRTX2I7V («conditional_rule.countable-power-connected» (X := (ℝ)))
private theorem factXILJ2AUG2O4A : PreconnectedSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factO5X6XJ6GJDOF factEDKHJA43SFQQ (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factDVMVDQFQNC6A : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spOJQUFQ3NA2RD)) :=
  propLogic4JQCMZQBWYCV _ _ _ _ _ factW45RSMIJ5DPJ factXILJ2AUG2O4A factTUZMNRUSQP5A factJ2JISOAGQBIO (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (spOJQUFQ3NA2RD)) (h4 := h4))
private theorem fact4IAMZMHD4IGD : T2Space (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factH734G6Z2BWRW factFQAI6U2LGWKG (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
private theorem factCMVT2SXJMZCH : SecondCountableTopology (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ factLYEEXVTCGFNW («conditional_rule.countable-power-second-countable» (X := (ℝ)))
private theorem factNLAETBTRPMPO : SecondCountableTopology (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factBJJKD27O2K5H factCMVT2SXJMZCH (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
private theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
private theorem fact7X65MV7OUS4Y : RegularSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ factD4LMTRH63KUP («conditional_rule.countable-power-regular» (X := (ℝ)))
private theorem factXECFQRRMBN7O : RegularSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factL5ASPYUE5NW2 fact7X65MV7OUS4Y (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact3J3KNAJMNSYU : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factEBUKQLY4W6LC («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
private theorem factLDSXVGI34VDI : TopologicalSpace.IsCompletelyMetrizableSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact53A5U2KIMSCO fact3J3KNAJMNSYU (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factCX2ECF3VFSYN : BaireSpace (spOJQUFQ3NA2RD) :=
  propLogicOVQ5B3QYRHE2 _ _ factLDSXVGI34VDI (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spOJQUFQ3NA2RD)))
private theorem factCYV47U7HKWUL : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicHSOW4744KAQM _ _ Shared00.factEWATEF2HCZK5 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factCFQFWYM64D2A : ¬(TopologyByExample.PunctiformSpace (spOJQUFQ3NA2RD)) :=
  have _h805 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h806 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicNACS6WE5I6RT _ _ _ factCYV47U7HKWUL («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factA35CUAS5BJ5B : ¬(LocallyConnectedSpace (spOJQUFQ3NA2RD)) :=
  have _h809 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h810 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQJ4LHUIIIZC5 («conditional_rule.product-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factOU2G76EGQZMF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOJQUFQ3NA2RD)) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ fact4IAMZMHD4IGD factNLAETBTRPMPO factFNJ7FOA5OTDF factXECFQRRMBN7O factCX2ECF3VFSYN factCFQFWYM64D2A factA35CUAS5BJ5B (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (spOJQUFQ3NA2RD)) (h7 := h7))
private theorem factVSRIB2ZB64DP : TopologyByExample.AdmitsTopologicalGroupStructure (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factLFXFDB237QQL factI32JD5S6NSWH (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factQYY5MQUMXHDH : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factORBRTPO755C3 («conditional_rule.countable-power-compact» (X := (ℝ)))
private theorem fact3VNRRK6E454K : ¬(CompactSpace (spOJQUFQ3NA2RD)) :=
  have _h818 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h819 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFV2LFWBCLOWO _ _ _ factQYY5MQUMXHDH («conditional_rule.product-compact» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact5BAL3OJIIUSN : TopologicalSpace.MetrizableSpace (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factJBDAY6ADIMF2 («conditional_rule.countable-power-metrizable» (X := (ℝ)))
private theorem factLDAFZ4HTKFWR : TopologicalSpace.MetrizableSpace (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOO27OHBZLT2N fact5BAL3OJIIUSN (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factECBE33UEX7Y5 : ¬(DiscreteTopology (spOJQUFQ3NA2RD)) :=
  have _h826 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogicFMFBO3QBI4TO _ _ factNYP6UA476ECZ («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem fact4AKCSARTK76U : ¬(Finite (spOJQUFQ3NA2RD)) :=
  have _h829 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  have _h830 : Nonempty (ℕ → ℝ) := conditionSADU7DVSWAMH
  propLogic6X4LPGK4BAIJ _ _ _ factRGHT45DNGD56 («conditional_rule.product-finite» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factTHLNLZS5LZXS : T0Space (ℕ → ℝ) :=
  propLogicKYWSBY647C7G _ _ Shared00.factN6XS3NTYFNIT («conditional_rule.countable-power-t0» (X := (ℝ)))
private theorem factFWZ3SRTVX45O : T0Space (spOJQUFQ3NA2RD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJHJMDB5S7YV3 factTHLNLZS5LZXS (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.DyadicSolenoid.Space)) (Y := (ℕ → ℝ)))
private theorem factHLZMH7VCGOEX : ¬(TopologyByExample.RigidSpace (spKHCUWTWUZWH6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHR4JSQAAEL7S : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKHCUWTWUZWH6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVH45JWHM6RW5 : ¬(TopologyByExample.CountableHomeomorphismGroup (spKHCUWTWUZWH6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5C2FAKAM7KFM : ¬(TopologyByExample.AbelianHomeomorphismGroup (spKHCUWTWUZWH6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factUJRKR22ZVPW2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spKHCUWTWUZWH6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factKIQ4W7IIG2NV : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared00.fact54C2NL2RTFHL factNYP6UA476ECZ (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factBMXQXBT6XTU6 : TopologyByExample.CompactOpenHomeoGroup (spKHCUWTWUZWH6) :=
  have _h849 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h850 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.fact7CFA3XEKTBXX factXHH6ZZ6CGNTQ factKIQ4W7IIG2NV («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factD2ZEDELVVKWF : ¬(TopologyByExample.HomogeneousSpace (spKHCUWTWUZWH6)) :=
  have _h853 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h854 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factO5X6XJ6GJDOF («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXEJRCQBBOLEN : ¬(TopologyByExample.BihomogeneousSpace (spKHCUWTWUZWH6)) :=
  propLogicHSOW4744KAQM _ _ factD2ZEDELVVKWF (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spKHCUWTWUZWH6)))
private theorem factWRTUGUVAAZ5S : ¬(PreconnectedSpace (spKHCUWTWUZWH6)) :=
  have _h860 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h861 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYF6EBP5C57Z7 : ¬(TotallySeparatedSpace (spKHCUWTWUZWH6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factJ3SBEWP4OKP2 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKHCUWTWUZWH6)) :=
  propLogicYFONIEFLNX4A _ _ _ factWRTUGUVAAZ5S factYF6EBP5C57Z7 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spKHCUWTWUZWH6)) (h2 := h2))
private theorem factUOOMIFWV7XSA : ¬(DiscreteTopology (spKHCUWTWUZWH6)) :=
  propLogicEORSNBC7IGRK _ _ _ factNYP6UA476ECZ («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6JOWYCWNODTL : ¬(TopologyByExample.UniquelyHomogeneousSpace (spKHCUWTWUZWH6)) :=
  propLogicLWJE4IVQAAPA _ _ _ factWRTUGUVAAZ5S factUOOMIFWV7XSA (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spKHCUWTWUZWH6)) (h2 := h2))
private theorem factZJNMXEQ3AW2K : TopologyByExample.FinitelyManyOrbitsSpace (spKHCUWTWUZWH6) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factMBKX3KC6WEL3 Shared00.factOYB62SPGF5QU (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPPC6GQ4WCV2N : TopologyByExample.OpenOrbitsSpace (spKHCUWTWUZWH6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factNAWIMDTG2VVS Shared00.factQI7B4BJKHYG2 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4KCZMXXBXAIL : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spKHCUWTWUZWH6)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factGFKFR5NLJZ3A Shared00.factPY23J2EH4IRT («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVSQLOHYR56SA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKHCUWTWUZWH6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2R5R3WZ7NPBA («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVLB5YDWJZFMO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKHCUWTWUZWH6)) :=
  have _h879 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h880 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factDR4IJU3JCRNP Shared00.factUVHLNSEAZAAW Shared00.factO5X6XJ6GJDOF Shared00.factMNA3O55LJPIY («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factDBVFBE5GMIJQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKHCUWTWUZWH6)) :=
  propLogicHSOW4744KAQM _ _ factXEJRCQBBOLEN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spKHCUWTWUZWH6)))
private theorem factF3BTQYYZZ76Q : T1Space (spKHCUWTWUZWH6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJLP57V5TYRIU Shared00.factXKITOFEEEWUT («conditional_rule.sum-t1» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYLXEKD274ZOF : T2Space (spKHCUWTWUZWH6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSKNEE3JBF5W7 Shared00.factH734G6Z2BWRW («conditional_rule.sum-t2» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factDKDQGTFNAZYN : ¬(CompactSpace (spKHCUWTWUZWH6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZ36P52CJFRLC : TopologicalSpace.MetrizableSpace (spKHCUWTWUZWH6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact3PQJRGBLGRZY Shared00.factOO27OHBZLT2N («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factKUFXQDQVX7R3 : ¬(Finite (spKHCUWTWUZWH6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVR7KBAY3UHHA : T0Space (spKHCUWTWUZWH6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.factJHJMDB5S7YV3 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
-- 00000010001101000001000: right-order-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ))) ∧ (¬(T1Space (Topology.WithUpper ℝ))) ∧ (¬(T2Space (Topology.WithUpper ℝ))) ∧ (¬(CompactSpace (Topology.WithUpper ℝ))) ∧ (PreconnectedSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℝ))) ∧ (¬(Finite (Topology.WithUpper ℝ))) := ⟨Shared00.fact4AC3UQ5EG2GO, Shared00.factKOQPN7PS3MOW, Shared00.factB7MHTXPUJAPV, Shared00.factDZS2KC7PTG32, Shared00.factIEYKZECLCKKP, Shared00.factV3E7NIRLOOMK, Shared00.factII7YPOEYUQ5R, factUJKY4OZEPLXV, fact6DV7FONNJZY2, factSN3AO72HQYF4, Shared00.factEEEWST2QQGFR, Shared00.factU6CM7IEVFVL6, factK3C63LLBMPL3, Shared00.factWPCRQSQVQBHS, Shared00.factIWY5P3HZGW6S, factOTYWL22BHNAX, Shared00.factCLEP74RWPPUK, Shared00.factGIUPSOBXGW37, Shared00.factK7XUF7MAJSRG, Shared00.factFV5SE2EGMXCQ, Shared00.factOGFL34PCBGGL, Shared00.factAN5B66UYSJOE, Shared00.factBFT64GLKRB5G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Topology.WithUpper ℝ) = (fun i ↦ (535616 : Nat).testBit i.val) :=
  Core.mk_realises 535616 (dec_false Shared00.fact4AC3UQ5EG2GO) (dec_false Shared00.factKOQPN7PS3MOW) (dec_false Shared00.factB7MHTXPUJAPV) (dec_false Shared00.factDZS2KC7PTG32) (dec_false Shared00.factIEYKZECLCKKP) (dec_false Shared00.factV3E7NIRLOOMK) (dec_true Shared00.factII7YPOEYUQ5R) (dec_false factUJKY4OZEPLXV) (dec_false fact6DV7FONNJZY2) (dec_false factSN3AO72HQYF4) (dec_true Shared00.factEEEWST2QQGFR) (dec_true Shared00.factU6CM7IEVFVL6) (dec_false factK3C63LLBMPL3) (dec_true Shared00.factWPCRQSQVQBHS) (dec_false Shared00.factIWY5P3HZGW6S) (dec_false factOTYWL22BHNAX) (dec_false Shared00.factCLEP74RWPPUK) (dec_false Shared00.factGIUPSOBXGW37) (dec_false Shared00.factK7XUF7MAJSRG) (dec_true Shared00.factFV5SE2EGMXCQ) (dec_false Shared00.factOGFL34PCBGGL) (dec_false Shared00.factAN5B66UYSJOE) (dec_false Shared00.factBFT64GLKRB5G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (535616 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℝ), inferInstance, Shared00.factSLEYVMJ2QO3M, realises2⟩
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨factGGSE5TACYWXR, factKANM4FJRJSLD, factSBNMP5TC67B6, fact25PYDDEOPDWQ, fact6LIPYSCUECZU, factXHH6ZZ6CGNTQ, Shared00.fact54C2NL2RTFHL, Shared00.factGM427PHMRZVR, Shared00.factHKL44CQTR3Y6, factBLUI27WXTB4Q, Shared00.factOYB62SPGF5QU, Shared00.factQI7B4BJKHYG2, Shared00.factPY23J2EH4IRT, Shared00.fact2R5R3WZ7NPBA, Shared00.factMNA3O55LJPIY, Shared00.factLFXFDB237QQL, Shared00.factXKITOFEEEWUT, Shared00.factH734G6Z2BWRW, Shared00.factXLRFNUYB2Q6F, Shared00.factO5X6XJ6GJDOF, Shared00.factOO27OHBZLT2N, factNYP6UA476ECZ, factRGHT45DNGD56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false factGGSE5TACYWXR) (dec_false factKANM4FJRJSLD) (dec_false factSBNMP5TC67B6) (dec_false fact25PYDDEOPDWQ) (dec_false fact6LIPYSCUECZU) (dec_true factXHH6ZZ6CGNTQ) (dec_true Shared00.fact54C2NL2RTFHL) (dec_true Shared00.factGM427PHMRZVR) (dec_false Shared00.factHKL44CQTR3Y6) (dec_false factBLUI27WXTB4Q) (dec_true Shared00.factOYB62SPGF5QU) (dec_true Shared00.factQI7B4BJKHYG2) (dec_false Shared00.factPY23J2EH4IRT) (dec_false Shared00.fact2R5R3WZ7NPBA) (dec_false Shared00.factMNA3O55LJPIY) (dec_true Shared00.factLFXFDB237QQL) (dec_true Shared00.factXKITOFEEEWUT) (dec_true Shared00.factH734G6Z2BWRW) (dec_true Shared00.factXLRFNUYB2Q6F) (dec_true Shared00.factO5X6XJ6GJDOF) (dec_true Shared00.factOO27OHBZLT2N) (dec_false factNYP6UA476ECZ) (dec_false factRGHT45DNGD56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, Shared00.factJHJMDB5S7YV3, realises21⟩
-- 01111100001010000011001: sierpinski-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(TopologyByExample.RigidSpace (Prop × Prop))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Prop × Prop)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Prop × Prop)) ∧ (¬(TopologyByExample.HomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Prop × Prop))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Prop × Prop)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Prop × Prop))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Prop × Prop)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Prop × Prop))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Prop × Prop))) ∧ (¬(T1Space (Prop × Prop))) ∧ (¬(T2Space (Prop × Prop))) ∧ (CompactSpace (Prop × Prop)) ∧ (PreconnectedSpace (Prop × Prop)) ∧ (¬(TopologicalSpace.MetrizableSpace (Prop × Prop))) ∧ (¬(DiscreteTopology (Prop × Prop))) ∧ (Finite (Prop × Prop)) := ⟨fact4LHO3GYUNDPH, factMU2KIJTFHLUE, factX57RLB3BFPZ6, factPDP6A3X5ZZZA, fact7CMW4ECZN466, factEPSOMALN4J2H, factV3LMYCZ6RW7K, factMYBSUBYM2YRC, factRNQ52IPART3F, factLLFXC6AREY3G, factFVMSAEL6PB6T, factWMJAD45C6PLS, factGHZSQFOPRBKV, fact6HTXY2B5IV3U, factR7YN5JQQH7ZC, factNYXFFJSCU235, factFUAZ64WVIAOY, factYB4NCYOSKXJL, fact6AF4BPH3CJJG, factGB6L3WGA2TOI, factNCEOKTCHXLOE, factQ5UIP3FU3Y5S, factJS3EFGA6ACBU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (Prop × Prop) = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  Core.mk_realises 4985918 (dec_false fact4LHO3GYUNDPH) (dec_true factMU2KIJTFHLUE) (dec_true factX57RLB3BFPZ6) (dec_true factPDP6A3X5ZZZA) (dec_true fact7CMW4ECZN466) (dec_true factEPSOMALN4J2H) (dec_false factV3LMYCZ6RW7K) (dec_false factMYBSUBYM2YRC) (dec_false factRNQ52IPART3F) (dec_false factLLFXC6AREY3G) (dec_true factFVMSAEL6PB6T) (dec_false factWMJAD45C6PLS) (dec_true factGHZSQFOPRBKV) (dec_false fact6HTXY2B5IV3U) (dec_false factR7YN5JQQH7ZC) (dec_false factNYXFFJSCU235) (dec_false factFUAZ64WVIAOY) (dec_false factYB4NCYOSKXJL) (dec_true fact6AF4BPH3CJJG) (dec_true factGB6L3WGA2TOI) (dec_false factNCEOKTCHXLOE) (dec_false factQ5UIP3FU3Y5S) (dec_true factJS3EFGA6ACBU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985918 : Nat).testBit i.val) :=
  ⟨(Prop × Prop), inferInstance, factKB2BXWIHZDSQ, realises46⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨factNEF2QYFFMDJV, factP7ELTUA6CKNI, factM7BWMJHNFYJ6, factDNHU7VV3EVJQ, factU5FCHNORROP7, factNUGIKKZZQ6LR, factAKWQWTGQRIKR, factPD7DHCSFRMNU, factTFGKDINE3T3K, fact6T7J34TK6RVR, factQI3VRZ4L3RPA, factOXCIANVW35AG, factL5YDUZEFRRTR, factOYDAAHDIEW5T, factMJQNT6BE3LJD, factFJ2LLWLVRFWN, factJCBMSIQQSESH, factMTEV2NPFMS7Y, fact2GUV4WJWTMWF, fact6HUSWS46PCT7, fact2L6K4PGKRG2N, factVXFR3FQDSBQP, factZHKBGPBQ3VIG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false factNEF2QYFFMDJV) (dec_false factP7ELTUA6CKNI) (dec_false factM7BWMJHNFYJ6) (dec_false factDNHU7VV3EVJQ) (dec_false factU5FCHNORROP7) (dec_true factNUGIKKZZQ6LR) (dec_false factAKWQWTGQRIKR) (dec_false factPD7DHCSFRMNU) (dec_false factTFGKDINE3T3K) (dec_false fact6T7J34TK6RVR) (dec_true factQI3VRZ4L3RPA) (dec_false factOXCIANVW35AG) (dec_true factL5YDUZEFRRTR) (dec_false factOYDAAHDIEW5T) (dec_true factMJQNT6BE3LJD) (dec_false factFJ2LLWLVRFWN) (dec_false factJCBMSIQQSESH) (dec_false factMTEV2NPFMS7Y) (dec_true fact2GUV4WJWTMWF) (dec_true fact6HUSWS46PCT7) (dec_false fact2L6K4PGKRG2N) (dec_false factVXFR3FQDSBQP) (dec_false factZHKBGPBQ3VIG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, factBYDICPQYCESL, realises61⟩
-- 00100110011100001011000: incidence-nonabelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := ⟨fact3D4GT36EEZGF, fact725EEJPA7ZW2, factXWPMM3CPUDWR, factBFENL3YY5RXG, factSJMHM3N3N5GX, factOP7LBFQME7RW, factTVRVMHA3TKTS, factAHN5FYFQAIT4, fact4AMIOPHQDKLG, factJXX5IXFOD3GO, factLPWOVHKMGLRL, factBMUJGXSKBCA2, fact2GZ7FJEEQFR2, fact6TUUL5237EMU, factCD3PPTVZ5VYT, factGAXDTEHWO5KO, factDFQVQAIMQICG, fact7MJFRPTL7E3H, factYC27PFKBDUF7, factENMC5RSALD26, factQJWWZACJDUM3, factMHQO2MEXHNAB, factRPB54HE2HADK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) = (fun i ↦ (855652 : Nat).testBit i.val) :=
  Core.mk_realises 855652 (dec_false fact3D4GT36EEZGF) (dec_false fact725EEJPA7ZW2) (dec_true factXWPMM3CPUDWR) (dec_false factBFENL3YY5RXG) (dec_false factSJMHM3N3N5GX) (dec_true factOP7LBFQME7RW) (dec_true factTVRVMHA3TKTS) (dec_false factAHN5FYFQAIT4) (dec_false fact4AMIOPHQDKLG) (dec_true factJXX5IXFOD3GO) (dec_true factLPWOVHKMGLRL) (dec_true factBMUJGXSKBCA2) (dec_false fact2GZ7FJEEQFR2) (dec_false fact6TUUL5237EMU) (dec_false factCD3PPTVZ5VYT) (dec_false factGAXDTEHWO5KO) (dec_true factDFQVQAIMQICG) (dec_false fact7MJFRPTL7E3H) (dec_true factYC27PFKBDUF7) (dec_true factENMC5RSALD26) (dec_false factQJWWZACJDUM3) (dec_false factMHQO2MEXHNAB) (dec_false factRPB54HE2HADK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855652 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed), inferInstance, factY66MEQPQURNI, realises82⟩
-- 00000000001101000000000: sum(discrete-naturals, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℝ)))) := ⟨factNR2TBYIU46FH, factOB6ZQUJ5EEZB, factYFREEXN62OPO, fact5RT3AHAABLIL, factZ4JBNY5BTOV2, factGFDUNNAL3BEF, factVXV7X4ICK5S7, fact7XD5OQRQTMJD, fact6QZJ73MW57ZL, fact5WCZOMXPXR7O, factT7PRWMVKIR75, factWQH5VHXSS44B, factTAPUEUJ56V7P, factBASN5TS3B7Z5, fact3BBZWOXHUOPH, factILRH6KJQBAZW, factSJPVGGILOFCW, factQAYHXFEVHIE5, factRUUC4BGIKZZJ, factP3N5LJHPTNX3, fact5KVXAT7N2XX4, fact2ZG3P2M5GPEV, factWE7Q4PWKVLWQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false factNR2TBYIU46FH) (dec_false factOB6ZQUJ5EEZB) (dec_false factYFREEXN62OPO) (dec_false fact5RT3AHAABLIL) (dec_false factZ4JBNY5BTOV2) (dec_false factGFDUNNAL3BEF) (dec_false factVXV7X4ICK5S7) (dec_false fact7XD5OQRQTMJD) (dec_false fact6QZJ73MW57ZL) (dec_false fact5WCZOMXPXR7O) (dec_true factT7PRWMVKIR75) (dec_true factWQH5VHXSS44B) (dec_false factTAPUEUJ56V7P) (dec_true factBASN5TS3B7Z5) (dec_false fact3BBZWOXHUOPH) (dec_false factILRH6KJQBAZW) (dec_false factSJPVGGILOFCW) (dec_false factQAYHXFEVHIE5) (dec_false factRUUC4BGIKZZJ) (dec_false factP3N5LJHPTNX3) (dec_false fact5KVXAT7N2XX4) (dec_false fact2ZG3P2M5GPEV) (dec_false factWE7Q4PWKVLWQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact7CESBSRT5KA3, realises107⟩
-- 00000000001101100000000: sum(baire-metric-c, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) := ⟨factLKSMF44O2GUB, factGBKUHZUUY6UY, factSETJ36SJZ5NB, factQU5C56P4TN5N, factM4GNCF7I3ZBN, factTLBXYUCTH37H, factNG3ZD6D2JKBZ, factESDCDCBVXQBE, factGJ5DGZXCJ2UB, factTZSLGD5DQYSD, factFD3JEXADS6FS, factMHD6ESV7TSZ3, factOTOAXMJCNZ7S, factZQOMFOONRQ5I, factIBYISFSUHL2C, factZVDLTSCYQEDS, factANNDPBQAEZMX, factOPZQ532WFXIU, factQ6BEUEAZJ6CV, factGTKOIOKUTFXJ, fact6IWCNS7RAN4N, fact6C6PEHL6ODAF, fact4K7P7CHJTELX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (27648 : Nat).testBit i.val) :=
  Core.mk_realises 27648 (dec_false factLKSMF44O2GUB) (dec_false factGBKUHZUUY6UY) (dec_false factSETJ36SJZ5NB) (dec_false factQU5C56P4TN5N) (dec_false factM4GNCF7I3ZBN) (dec_false factTLBXYUCTH37H) (dec_false factNG3ZD6D2JKBZ) (dec_false factESDCDCBVXQBE) (dec_false factGJ5DGZXCJ2UB) (dec_false factTZSLGD5DQYSD) (dec_true factFD3JEXADS6FS) (dec_true factMHD6ESV7TSZ3) (dec_false factOTOAXMJCNZ7S) (dec_true factZQOMFOONRQ5I) (dec_true factIBYISFSUHL2C) (dec_false factZVDLTSCYQEDS) (dec_false factANNDPBQAEZMX) (dec_false factOPZQ532WFXIU) (dec_false factQ6BEUEAZJ6CV) (dec_false factGTKOIOKUTFXJ) (dec_false fact6IWCNS7RAN4N) (dec_false fact6C6PEHL6ODAF) (dec_false fact4K7P7CHJTELX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (27648 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact7JCYZSXAICQF, realises111⟩
-- 00000000001101101000000: sum(baire-metric-c, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨factJ3DNF2AQ3SYN, factVGNYRQGGYF7V, factOMRKSAAATUDL, factNWSWJZKMM5O6, factRO6IDF4FHUBA, factBNMXMNMMPLSP, factA2TORZ7NUX5H, fact4MAVUEDYK6IF, factFVRICMKV26YT, factXTBJXXROUJGJ, factKHNEJ7PQNYNT, factIMSYVBXXI2Q4, fact3CMWGCQHLT7R, fact2DNOJRRH73I6, factTYPDHYPQ6AA3, factYPVZXZTX63SB, factMCCVXXKFB5JU, fact6PDKYC6ZF4BB, factJGX23FNXDCHP, factJDQ3ZEZIZTES, factBGL3BFVKSWHH, factUSJG2U4P67WO, factV6BLYTRCQZIZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (93184 : Nat).testBit i.val) :=
  Core.mk_realises 93184 (dec_false factJ3DNF2AQ3SYN) (dec_false factVGNYRQGGYF7V) (dec_false factOMRKSAAATUDL) (dec_false factNWSWJZKMM5O6) (dec_false factRO6IDF4FHUBA) (dec_false factBNMXMNMMPLSP) (dec_false factA2TORZ7NUX5H) (dec_false fact4MAVUEDYK6IF) (dec_false factFVRICMKV26YT) (dec_false factXTBJXXROUJGJ) (dec_true factKHNEJ7PQNYNT) (dec_true factIMSYVBXXI2Q4) (dec_false fact3CMWGCQHLT7R) (dec_true fact2DNOJRRH73I6) (dec_true factTYPDHYPQ6AA3) (dec_false factYPVZXZTX63SB) (dec_true factMCCVXXKFB5JU) (dec_false fact6PDKYC6ZF4BB) (dec_false factJGX23FNXDCHP) (dec_false factJDQ3ZEZIZTES) (dec_false factBGL3BFVKSWHH) (dec_false factUSJG2U4P67WO) (dec_false factV6BLYTRCQZIZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93184 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, factS3GGVZCWJEEK, realises112⟩
-- 00100100001010000011000: closed-extension(incidence-nonabelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := ⟨fact43SDTSVMKY3F, factPDPYWUV6FQVS, factG6IL537SAF2T, fact32AFJC757DU4, factWQVWT555ZRIA, factVWP7FEZ43CXJ, fact2RD2Y22JQTJW, factWF4VFQH6I6VH, factNU6RPQR2EAVX, factBEVVHVM23Q7B, factDPFGKFL3MJV2, factL3LOG2TXPQEL, factGYUL4M4U5E2Z, factOQSJGCE4DHHE, factOFHWWC7CIPP3, factCXJFDASZSX4S, factKKV6TXNBOGZL, factKFWCY6AVVY6H, factL4EBZ6PK4TLR, factULHCBAYCBGDU, factKI6KXTI6RWMR, fact4PYBDAINSZQL, factBL3DUEBTKMWD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) = (fun i ↦ (791588 : Nat).testBit i.val) :=
  Core.mk_realises 791588 (dec_false fact43SDTSVMKY3F) (dec_false factPDPYWUV6FQVS) (dec_true factG6IL537SAF2T) (dec_false fact32AFJC757DU4) (dec_false factWQVWT555ZRIA) (dec_true factVWP7FEZ43CXJ) (dec_false fact2RD2Y22JQTJW) (dec_false factWF4VFQH6I6VH) (dec_false factNU6RPQR2EAVX) (dec_false factBEVVHVM23Q7B) (dec_true factDPFGKFL3MJV2) (dec_false factL3LOG2TXPQEL) (dec_true factGYUL4M4U5E2Z) (dec_false factOQSJGCE4DHHE) (dec_false factOFHWWC7CIPP3) (dec_false factCXJFDASZSX4S) (dec_false factKKV6TXNBOGZL) (dec_false factKFWCY6AVVY6H) (dec_true factL4EBZ6PK4TLR) (dec_true factULHCBAYCBGDU) (dec_false factKI6KXTI6RWMR) (dec_false fact4PYBDAINSZQL) (dec_false factBL3DUEBTKMWD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791588 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)), inferInstance, factPX4EATZUZXC6, realises168⟩
-- 00000000001100001100100: sum(baire-space, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨factBPMT337C2QSR, factQMS5OXFHFSIM, fact4M2PGQJ4MWRR, factOZS2NXKT7NSW, factVZZZ7YH5BMNX, factNRVAIOCVCYAQ, factVPU2QGJOGQM3, factRNBGI6FOI5VC, factHUDZEYSEO2WM, factSWDMGKCUXDGA, factCK7GWI4AYI67, fact6TEADWM5AA3P, factUV2P6H6XFN5S, fact7FO3XUM22LHD, fact25NIEADXIH5H, factZJPZMUOUNVBJ, factDH5FAGMDEUQJ, factXXQZK46UYOPI, factPBO5YX4XWPIO, factP3L3NHE7ROES, factP7NSPPCH3AC7, factHGIG67VUBBND, fact4ZT646AWZBKG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  Core.mk_realises 1248256 (dec_false factBPMT337C2QSR) (dec_false factQMS5OXFHFSIM) (dec_false fact4M2PGQJ4MWRR) (dec_false factOZS2NXKT7NSW) (dec_false factVZZZ7YH5BMNX) (dec_false factNRVAIOCVCYAQ) (dec_false factVPU2QGJOGQM3) (dec_false factRNBGI6FOI5VC) (dec_false factHUDZEYSEO2WM) (dec_false factSWDMGKCUXDGA) (dec_true factCK7GWI4AYI67) (dec_true fact6TEADWM5AA3P) (dec_false factUV2P6H6XFN5S) (dec_false fact7FO3XUM22LHD) (dec_false fact25NIEADXIH5H) (dec_false factZJPZMUOUNVBJ) (dec_true factDH5FAGMDEUQJ) (dec_true factXXQZK46UYOPI) (dec_false factPBO5YX4XWPIO) (dec_false factP3L3NHE7ROES) (dec_true factP7NSPPCH3AC7) (dec_false factHGIG67VUBBND) (dec_false fact4ZT646AWZBKG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248256 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, fact4MJ76ROK7JUY, realises183⟩
-- 00000000001110001100100: sum(pseudo-arc, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness184 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)))) := ⟨factHMDGQQGLGH2R, factCTUOX7WLRZBI, factPGSKK4QAGN4J, factISWR3FKJ2IEJ, factA6CZYKZUJXE6, factQVFYUQQRA4F6, factIATRHRX6VGEB, factBVYYRLTTNL6K, factXEBRP6T6GBED, factACZ7XSOP5EGF, fact72GRGSUPCDMK, factRC4YIHNKWKZZ, factMNWO5AH6ECMU, factD5BMLGIG6ZA6, factMIUMJ2RCY7QZ, factIKRD4MTHBP4R, factYFDXHMRRXLZR, fact7AKTCHYJ4R2S, factSUUG3V2VUCPF, factRPSIF24CBFMC, fact2V4ZPTN6Z36E, factS7VGW5HNYECF, factZ27K2MVQSKOV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises184 : Core.studyRow ((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  Core.mk_realises 1252352 (dec_false factHMDGQQGLGH2R) (dec_false factCTUOX7WLRZBI) (dec_false factPGSKK4QAGN4J) (dec_false factISWR3FKJ2IEJ) (dec_false factA6CZYKZUJXE6) (dec_false factQVFYUQQRA4F6) (dec_false factIATRHRX6VGEB) (dec_false factBVYYRLTTNL6K) (dec_false factXEBRP6T6GBED) (dec_false factACZ7XSOP5EGF) (dec_true fact72GRGSUPCDMK) (dec_true factRC4YIHNKWKZZ) (dec_true factMNWO5AH6ECMU) (dec_false factD5BMLGIG6ZA6) (dec_false factMIUMJ2RCY7QZ) (dec_false factIKRD4MTHBP4R) (dec_true factYFDXHMRRXLZR) (dec_true fact7AKTCHYJ4R2S) (dec_false factSUUG3V2VUCPF) (dec_false factRPSIF24CBFMC) (dec_true fact2V4ZPTN6Z36E) (dec_false factS7VGW5HNYECF) (dec_false factZ27K2MVQSKOV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1252352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PseudoArcConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, factLXJDIZFXOW6W, realises184⟩
-- 00000011001100011100100: product(baire-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (Circle))) ∧ (T1Space ((ℕ → ℕ) × (Circle))) ∧ (T2Space ((ℕ → ℕ) × (Circle))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (Circle)))) ∧ (¬(Finite ((ℕ → ℕ) × (Circle)))) := ⟨factQFRUT7O2XRZK, factXC2DF7SFIS7L, factLZ54FCRUHBMM, factZHQMWJ6I6EKV, factFHOM6AGDDYOP, fact7TSP5T4TWORQ, factZUZJAXXCGNGB, factLS5CXA77L7XD, factIMTIPWVTUN3N, factF3J23DIWV6VF, factEF6B7F3ZZHNR, factXYX23B2R2PUI, factDNUESAIB7XLJ, factDK4L63AUN35S, factQWVXODFATTA5, factO4P472JY3SMM, fact2TSTDESDGVLT, factDENLQ5JL3SKB, factWRKIRIOIRVAY, factR2M3Z4VFPNGL, factBB2CGXBQ5MCR, factCIELBAUWU7K6, factINAPDBAYBAUA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow ((ℕ → ℕ) × (Circle)) = (fun i ↦ (1281216 : Nat).testBit i.val) :=
  Core.mk_realises 1281216 (dec_false factQFRUT7O2XRZK) (dec_false factXC2DF7SFIS7L) (dec_false factLZ54FCRUHBMM) (dec_false factZHQMWJ6I6EKV) (dec_false factFHOM6AGDDYOP) (dec_false fact7TSP5T4TWORQ) (dec_true factZUZJAXXCGNGB) (dec_true factLS5CXA77L7XD) (dec_false factIMTIPWVTUN3N) (dec_false factF3J23DIWV6VF) (dec_true factEF6B7F3ZZHNR) (dec_true factXYX23B2R2PUI) (dec_false factDNUESAIB7XLJ) (dec_false factDK4L63AUN35S) (dec_false factQWVXODFATTA5) (dec_true factO4P472JY3SMM) (dec_true fact2TSTDESDGVLT) (dec_true factDENLQ5JL3SKB) (dec_false factWRKIRIOIRVAY) (dec_false factR2M3Z4VFPNGL) (dec_true factBB2CGXBQ5MCR) (dec_false factCIELBAUWU7K6) (dec_false factINAPDBAYBAUA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1281216 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (Circle)), inferInstance, fact6PWTN3QNUDT5, realises185⟩
-- 00000011001100011101100: product(dyadic-solenoid, real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.HomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.BihomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T1Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (T2Space ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (PreconnectedSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) ∧ (¬(Finite ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)))) := ⟨factQOWOKAMC4U5Y, fact6ZISIFOBXE7P, factPVRUF3QQAG72, factJ3OD43U4D3WP, factDUUWP2LPTKFT, factIPTOULGSZWWE, factFNJ7FOA5OTDF, factQCW5UTDEU34Z, factHU2SUQVTZNGS, factPUNV23I6YLEM, factBQZ3LXEAZJLD, factFWHZ4PJ23F63, fact66PO24DXVOX3, factDVMVDQFQNC6A, factOU2G76EGQZMF, factVSRIB2ZB64DP, factW45RSMIJ5DPJ, fact4IAMZMHD4IGD, fact3VNRRK6E454K, factXILJ2AUG2O4A, factLDAFZ4HTKFWR, factECBE33UEX7Y5, fact4AKCSARTK76U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow ((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)) = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  Core.mk_realises 1805504 (dec_false factQOWOKAMC4U5Y) (dec_false fact6ZISIFOBXE7P) (dec_false factPVRUF3QQAG72) (dec_false factJ3OD43U4D3WP) (dec_false factDUUWP2LPTKFT) (dec_false factIPTOULGSZWWE) (dec_true factFNJ7FOA5OTDF) (dec_true factQCW5UTDEU34Z) (dec_false factHU2SUQVTZNGS) (dec_false factPUNV23I6YLEM) (dec_true factBQZ3LXEAZJLD) (dec_true factFWHZ4PJ23F63) (dec_false fact66PO24DXVOX3) (dec_false factDVMVDQFQNC6A) (dec_false factOU2G76EGQZMF) (dec_true factVSRIB2ZB64DP) (dec_true factW45RSMIJ5DPJ) (dec_true fact4IAMZMHD4IGD) (dec_false fact3VNRRK6E454K) (dec_true factXILJ2AUG2O4A) (dec_true factLDAFZ4HTKFWR) (dec_false factECBE33UEX7Y5) (dec_false fact4AKCSARTK76U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1805504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DyadicSolenoid.Space) × (ℕ → ℝ)), inferInstance, factFWZ3SRTVX45O, realises186⟩
-- 00000100001100001100100: sum(discrete-naturals, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨factHLZMH7VCGOEX, factHR4JSQAAEL7S, factVH45JWHM6RW5, fact5C2FAKAM7KFM, factUJRKR22ZVPW2, factBMXQXBT6XTU6, factD2ZEDELVVKWF, factXEJRCQBBOLEN, factJ3SBEWP4OKP2, fact6JOWYCWNODTL, factZJNMXEQ3AW2K, factPPC6GQ4WCV2N, fact4KCZMXXBXAIL, factVSQLOHYR56SA, factVLB5YDWJZFMO, factDBVFBE5GMIJQ, factF3BTQYYZZ76Q, factYLXEKD274ZOF, factDKDQGTFNAZYN, factWRTUGUVAAZ5S, factZ36P52CJFRLC, factUOOMIFWV7XSA, factKUFXQDQVX7R3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  Core.mk_realises 1248288 (dec_false factHLZMH7VCGOEX) (dec_false factHR4JSQAAEL7S) (dec_false factVH45JWHM6RW5) (dec_false fact5C2FAKAM7KFM) (dec_false factUJRKR22ZVPW2) (dec_true factBMXQXBT6XTU6) (dec_false factD2ZEDELVVKWF) (dec_false factXEJRCQBBOLEN) (dec_false factJ3SBEWP4OKP2) (dec_false fact6JOWYCWNODTL) (dec_true factZJNMXEQ3AW2K) (dec_true factPPC6GQ4WCV2N) (dec_false fact4KCZMXXBXAIL) (dec_false factVSQLOHYR56SA) (dec_false factVLB5YDWJZFMO) (dec_false factDBVFBE5GMIJQ) (dec_true factF3BTQYYZZ76Q) (dec_true factYLXEKD274ZOF) (dec_false factDKDQGTFNAZYN) (dec_false factWRTUGUVAAZ5S) (dec_true factZ36P52CJFRLC) (dec_false factUOOMIFWV7XSA) (dec_false factKUFXQDQVX7R3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1248288 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, factVR7KBAY3UHHA, realises189⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
