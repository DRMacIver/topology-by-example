/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 01 for explicit study spaces.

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spDHYSV2EG2YW3 := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))
private noncomputable abbrev sp7JSQAFJDNXDA := (TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)
private noncomputable abbrev spVQS46VVSK64S := (TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev spQFNBURA6ZCN3 := ((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spJV6W4J7H7MBL := (TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev spRZREKW2SWPDZ := ((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)
private noncomputable abbrev spLEPZEEEA7LY3 := (ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev spGDKLUCIGNQG2 := (ℕ) × (TopologyByExample.CompleteErdosInfinity)
private noncomputable abbrev sp53HKFBRG3NDD := (ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)
private noncomputable abbrev spNO5YB7ZMH52G := (Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))
private noncomputable abbrev sp7YYR4Q2WZNNX := ((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)
private noncomputable abbrev spVS2K3IEKOT7N := (Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)
private theorem factB455A4ID6JH2 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem factXZ7M7I4NBKKE : PreconnectedSpace (spVQS46VVSK64S) :=
  propLogicNA4FZDH3CX7X _ _ _ factB455A4ID6JH2 Shared00.factZCGSKWEGSZHV (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factOWZNM2W7PFWC : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYRPAVMEHOXME : Nonempty TopologyByExample.BucketHandle.Space := by
  have h4 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h6 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h6
private theorem factHTO2PYCM33A7 : ¬(TopologyByExample.PathPreconnectedSpace (spVQS46VVSK64S)) :=
  have _h5 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h7 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factOWZNM2W7PFWC («conditional_rule.product-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6W2JIJCMZYKB : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem factVEQCZX6W2JQ6 : ¬(LocallyConnectedSpace (spVQS46VVSK64S)) :=
  have _h10 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h11 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ fact6W2JIJCMZYKB («conditional_rule.product-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGHSKPKTAIOE7 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_biconnected
private theorem factFBQWGSSLICON : ¬(TopologyByExample.BiconnectedSpace (spVQS46VVSK64S)) :=
  have _h14 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h15 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factGHSKPKTAIOE7 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factVYY7GGPSFKVL : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGHSKPKTAIOE7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factAAI55YWRPNQ5 : ¬(TopologyByExample.HasDispersionPoint (spVQS46VVSK64S)) :=
  propLogicNACS6WE5I6RT _ _ _ factVYY7GGPSFKVL («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factIKAOX4UUVOP3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem factLKBUYA3Y6G6X : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVQS46VVSK64S)) :=
  have _h22 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h23 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factIKAOX4UUVOP3 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAQISRF3RO52I : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factIKAOX4UUVOP3 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factXQ6IFI2TPKG4 : ¬(TotallyDisconnectedSpace (spVQS46VVSK64S)) :=
  have _h28 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h29 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factAQISRF3RO52I («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNXTPVST2JB5V : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factAQISRF3RO52I (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHLEMNIKM5R32 : ¬(TotallySeparatedSpace (spVQS46VVSK64S)) :=
  have _h34 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h35 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factNXTPVST2JB5V («conditional_rule.product-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factXOF7XXAWPEO4 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factOWZNM2W7PFWC (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factUKZ4ZSRKKNH4 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factB455A4ID6JH2 factXOF7XXAWPEO4 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factKSUOSTAMJIVK : ¬(ZeroDimensionalSpace (spVQS46VVSK64S)) :=
  have _h42 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h43 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factUKZ4ZSRKKNH4 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLVPXP7RK2KSF : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem factZ6LQ47EQJG3A : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem factZVL22WAS2YCP : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factZ6LQ47EQJG3A (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factRX3DR46FZQPO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factLVPXP7RK2KSF factZVL22WAS2YCP (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact5EXQRK6DZHSO : ¬(TopologyByExample.ScatteredSpace (spVQS46VVSK64S)) :=
  have _h50 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h51 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factRX3DR46FZQPO («conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factP4SQVZXYNWGZ : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ fact6W2JIJCMZYKB (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact5A7AQJSUQ3V7 : ¬(DiscreteTopology (spVQS46VVSK64S)) :=
  have _h56 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFMFBO3QBI4TO _ _ factP4SQVZXYNWGZ («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAE65FQKQEHRY : ¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factIKAOX4UUVOP3 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact7FGEJA224CFD : ¬(TopologyByExample.PunctiformSpace (spVQS46VVSK64S)) :=
  have _h61 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h62 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factAE65FQKQEHRY («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factDKXITUVEAVIY : ¬(TopologyByExample.HasCountableDispersionSet (spVQS46VVSK64S)) :=
  have _h65 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h66 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factZ6LQ47EQJG3A («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factZGIYXAVRZMB4 : ¬(ContractibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factOWZNM2W7PFWC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factYSDWHLRIBHT4 : ¬(ContractibleSpace (spVQS46VVSK64S)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZGIYXAVRZMB4 («conditional_rule.product-contractible» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factAAIEAG4725RE : ¬(TopologyByExample.FixedPointProperty (spVQS46VVSK64S)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factYEV5Q5F4WQII («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCHVCZJG7KAI4 : ¬(CompactSpace (spVQS46VVSK64S)) :=
  have _h75 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h76 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDV54MVCRK2QE («conditional_rule.product-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factWM4YWK52VBYV : ¬(LocallyCompactSpace (spVQS46VVSK64S)) :=
  have _h79 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h80 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOVEFNQJPGESP («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factW5DV5KRXIP52 : ¬(SigmaCompactSpace (spVQS46VVSK64S)) :=
  have _h83 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h84 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJM52IIQFXWEG («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factEBSWG6JQ4BLC : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem factL5MP7DOH6RQH : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factEBSWG6JQ4BLC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factGGSZMAXKOTT7 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space) :=
  have _h90 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  propLogic27A7SAUGIGCQ _ _ factL5MP7DOH6RQH (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factOO6SGDLTXT3R : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVQS46VVSK64S)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factGGSZMAXKOTT7 Shared00.factOFFJMPK4Z3FG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNRUA6YPAACKN : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact43CIMYUXFNVP : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact7URDSSAG2TM4 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact43CIMYUXFNVP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHPZHXMJ6FRNJ : ¬(Subsingleton TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGHSKPKTAIOE7 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factH5IHT5YW72P4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factB455A4ID6JH2 fact7URDSSAG2TM4 factHPZHXMJ6FRNJ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factOXEZQOMPOYKA : ¬(TopologyByExample.HasIsolatedPoint (spVQS46VVSK64S)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factH5IHT5YW72P4 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4KTHBXYFG666 : ¬(WeaklyLocallyCompactSpace (spVQS46VVSK64S)) :=
  have _h105 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h106 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEMFMCKBJEJV4 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factPO2GG6QACEJI : ¬(TopologyByExample.HomogeneousSpace (spVQS46VVSK64S)) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact4KTHBXYFG666 factOO6SGDLTXT3R (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spVQS46VVSK64S)) (h2 := h2))
private theorem factRJ5GRETITGKZ : ¬(TopologyByExample.BihomogeneousSpace (spVQS46VVSK64S)) :=
  propLogicHSOW4744KAQM _ _ factPO2GG6QACEJI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVQS46VVSK64S)))
private theorem factR56EIFTALZ57 : SecondCountableTopology (spVQS46VVSK64S) :=
  propLogicNA4FZDH3CX7X _ _ _ factLVPXP7RK2KSF Shared00.fact6QZCIW6IW26G (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factVNONWCOBIG5R : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factNRUA6YPAACKN factL5MP7DOH6RQH (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factZQBY5MM5O7RW : TopologicalSpace.IsCompletelyMetrizableSpace (spVQS46VVSK64S) :=
  propLogicNA4FZDH3CX7X _ _ _ factVNONWCOBIG5R Shared00.factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCMXWGNK2CYTB : BaireSpace (spVQS46VVSK64S) :=
  propLogicOVQ5B3QYRHE2 _ _ factZQBY5MM5O7RW (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spVQS46VVSK64S)))
private theorem factJYBHDORCPVTJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVQS46VVSK64S)) :=
  propLogicQOILV35227B2 _ _ _ _ _ factXZ7M7I4NBKKE factR56EIFTALZ57 factCMXWGNK2CYTB factPO2GG6QACEJI (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (spVQS46VVSK64S)))
private theorem factUM35CC5YQ5OQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVQS46VVSK64S)) :=
  propLogicHSOW4744KAQM _ _ factRJ5GRETITGKZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVQS46VVSK64S)))
private theorem factCHX55HJ7VZJG : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact2P4HYK5CDYFS : ¬(TopologyByExample.RigidSpace (spVQS46VVSK64S)) :=
  have _h124 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h125 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factCHX55HJ7VZJG («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRL274OXG3ED2 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h129 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h128 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) factB455A4ID6JH2 fact6W2JIJCMZYKB h129
  exact h128
private theorem factWMAQJTVDL2CL : ¬(∃ o : LinearOrder (spVQS46VVSK64S), @OrderTopology (spVQS46VVSK64S) _ o.toPreorder) :=
  have _h130 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h131 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicUDR2UYFCEUGC _ _ _ _ _ factEBSWG6JQ4BLC factRL274OXG3ED2 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factBVACUJPHJR3K : ¬(TopologyByExample.EmbeddableInRealLine (spVQS46VVSK64S)) :=
  have _h134 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h135 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6XSIBGJM5SVG _ _ _ factIKAOX4UUVOP3 Shared00.factANPGXAWWUOK6 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGLYGSYZY2HEM : ¬(TopologyByExample.DimAtMostOneSpace (spVQS46VVSK64S)) :=
  have _h138 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h139 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRKSCUJ3OCL6O («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factYD4X7XTSK4AV : ¬(TopologyByExample.FiniteDimensionalSpace (spVQS46VVSK64S)) :=
  have _h142 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h143 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5X32ZFH5WYPG («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact254GRESYBGKG : ¬(TopologyByExample.CountableDimensionalSpace (spVQS46VVSK64S)) :=
  have _h146 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h147 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factXWM4BUK3ZI7A («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHSFAAFVDVCXO : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spVQS46VVSK64S)) :=
  have _h150 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h151 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJBC4LEDDAR6J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factSPWEUUAAIKAH : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factDRLWXQ657HZA : TopologicalSpace.SeparableSpace (spVQS46VVSK64S) :=
  propLogicNA4FZDH3CX7X _ _ _ factSPWEUUAAIKAH Shared00.factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h160 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h160
  have h159 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h160
    exact (inferInstance))
  exact h159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR2NSMRIJRRFH : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := by
  have h161 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h161
  have h158 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := inferInstance
  exact h158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOGHLBUZQ2OKC : Nonempty TopologyByExample.CompleteErdosInfinity := by
  have h164 : Nonempty TopologyByExample.CompleteErdosInfinity := inferInstance
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h167 : Nonempty (ℕ → ℕ) := inferInstance
  exact h167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQCNIAT7XBREJ : Nonempty TopologyByExample.RSWSpace := by
  have h169 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWP6E54LQFLPO : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := by
  have h168 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  let : Nonempty (ℕ → ℕ) := h168
  have h170 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  let : Nonempty TopologyByExample.RSWSpace := h170
  have h166 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := inferInstance
  exact h166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL33SWMCO7FA7 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := by
  have h165 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  let : Nonempty TopologyByExample.CompleteErdosInfinity := h165
  have h171 : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := conditionWP6E54LQFLPO
  let : Nonempty ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) := h171
  have h163 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := inferInstance
  exact h163
private theorem fact44M32XKUC2QN : ¬(PreconnectedSpace (spDHYSV2EG2YW3)) :=
  have _h162 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h172 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factSXTHQS53TSMC : ¬(TopologyByExample.PathPreconnectedSpace (spDHYSV2EG2YW3)) :=
  have _h175 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h176 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factN6PBC4WZO6KC : ¬(LocallyConnectedSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI6OTUWEBZ3RD («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factPYRZRB52QUZM : ¬(TopologyByExample.BiconnectedSpace (spDHYSV2EG2YW3)) :=
  propLogicHSOW4744KAQM _ _ fact44M32XKUC2QN (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spDHYSV2EG2YW3)))
private theorem factA64J7BD5WCIK : ¬(TopologyByExample.HasCountableDispersionSet (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEDDTSW3ZLKEU («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factW23MMMWPUW4L : ¬(TopologyByExample.HasDispersionPoint (spDHYSV2EG2YW3)) :=
  propLogicBTI3WTX5LYSO _ _ factA64J7BD5WCIK (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spDHYSV2EG2YW3)))
private theorem factF6KKBGEFZD4Q : TopologyByExample.TotallyPathDisconnectedSpace (spDHYSV2EG2YW3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVWOYLOAGXUM6 Shared00.factFSY2CLDEER5N («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact3BAMUTUU242T : ¬(TotallyDisconnectedSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOOSHSOGAQGEG («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factBQZ27F3NM463 : ¬(TotallySeparatedSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact3A4H3KY5W7ZM («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact4VCBSGBKCQL7 : ¬(ZeroDimensionalSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKCWPL3PBPG5M («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact23OTPSYCYMYP : ¬(TopologyByExample.ScatteredSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRAFOLB6VH4WH («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factHJBXUONDLWWD : ¬(DiscreteTopology (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factV4WLIT4Y7SST («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factABWBZAKAZ27G : TopologyByExample.PunctiformSpace (spDHYSV2EG2YW3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact6EMHM6R5ADSH Shared00.factALSBLRHXJBDS («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factKKC2NERAGLDF : ¬(ContractibleSpace (spDHYSV2EG2YW3)) :=
  propLogicHSOW4744KAQM _ _ factSXTHQS53TSMC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spDHYSV2EG2YW3)))
private theorem factACJ2MDNOAQY5 : ¬(TopologyByExample.FixedPointProperty (spDHYSV2EG2YW3)) :=
  propLogicBTI3WTX5LYSO _ _ fact44M32XKUC2QN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spDHYSV2EG2YW3)))
private theorem factJDFBEH3VN7RK : ¬(CompactSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factAAXOKE3GGIHM («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factM6ZD2VJKC466 : ¬(LocallyCompactSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factE7QHGLQ6EYLI («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact4WDC4LMQHZZK : ¬(SigmaCompactSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGPTJ53GEFDM7 («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factW4LNTYFGFJDO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spDHYSV2EG2YW3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKAOLUCBXMVRF («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factUSYF4QKEFRWK : TopologyByExample.HasIsolatedPoint (spDHYSV2EG2YW3) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.fact3GBY52X4JPVK («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factCSGJ3XFQVI56 : ¬(TopologyByExample.HomogeneousSpace (spDHYSV2EG2YW3)) :=
  have _h215 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h216 : Nonempty ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) := conditionL33SWMCO7FA7
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared00.factOSRRHYEQXR2J Shared00.factOOSHSOGAQGEG («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factK5HDWFV73AOX : ¬(TopologyByExample.BihomogeneousSpace (spDHYSV2EG2YW3)) :=
  propLogicHSOW4744KAQM _ _ factCSGJ3XFQVI56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spDHYSV2EG2YW3)))
private theorem factB4WHIWSQG5OL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spDHYSV2EG2YW3)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared00.factKBEQPFTFIFYF Shared00.factK4TWEV5PQQ5Q Shared00.factAWDVYZ2Y7CAJ Shared00.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factPBDIHIKP3XNB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDHYSV2EG2YW3)) :=
  propLogicHSOW4744KAQM _ _ factK5HDWFV73AOX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spDHYSV2EG2YW3)))
private theorem factZNXN6V6MSUTW : ¬(TopologyByExample.RigidSpace (spDHYSV2EG2YW3)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factTME6XXAKF3WC («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact7XQYBDCRKKZY : SecondCountableTopology (spDHYSV2EG2YW3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKBEQPFTFIFYF Shared00.factK4TWEV5PQQ5Q («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact5U6HM3IOE5WJ : ¬(TopologyByExample.EmbeddableInRealLine (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factIYVGGTTHT34O («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVMBNAVMM45CT : ¬(∃ o : LinearOrder (spDHYSV2EG2YW3), @OrderTopology (spDHYSV2EG2YW3) _ o.toPreorder) := by
  have h231 : (SecondCountableTopology (spDHYSV2EG2YW3)) → (∃ o : LinearOrder (spDHYSV2EG2YW3), @OrderTopology (spDHYSV2EG2YW3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spDHYSV2EG2YW3)) := by
    clear * -
    let X : Type _ := spDHYSV2EG2YW3
    intro h1 h2
    let : SecondCountableTopology (spDHYSV2EG2YW3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spDHYSV2EG2YW3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spDHYSV2EG2YW3))
  have h226 : ¬(∃ o : LinearOrder (spDHYSV2EG2YW3), @OrderTopology (spDHYSV2EG2YW3) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spDHYSV2EG2YW3)) (∃ o : LinearOrder (spDHYSV2EG2YW3), @OrderTopology (spDHYSV2EG2YW3) _ o.toPreorder) (SecondCountableTopology (spDHYSV2EG2YW3)) fact7XQYBDCRKKZY fact5U6HM3IOE5WJ h231
  exact h226
private theorem factRN772WQBX44Z : ¬(TopologyByExample.DimAtMostOneSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2WVLIMP3LBLO («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factK2FDTMF45523 : ¬(TopologyByExample.FiniteDimensionalSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factC2RMEA63NLCB («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factWDXJOBFO7YWQ : ¬(TopologyByExample.CountableDimensionalSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factI4C2XO7I2YG3 («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factMWZU42L55AN2 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spDHYSV2EG2YW3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact27OHZLBMM5D6 («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem factPK57FJAPCYXU : TopologicalSpace.IsCompletelyMetrizableSpace (spDHYSV2EG2YW3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXPFJ3HT7GN76 Shared00.factHAUJ7GCNMU5Q («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
private theorem fact5GMRYPLZKOT3 : TopologicalSpace.SeparableSpace (spDHYSV2EG2YW3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2D6PAETS5VQN Shared00.fact2D4FSQLXO667 («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h246 : Nonempty (ℕ → Bool) := inferInstance
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL2R646VZEX5J : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := by
  have h247 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h247
  have h245 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := inferInstance
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMQBCPGBLNGCM : Nonempty TopologyByExample.HilbertCubeWithTail := by
  have h249 : Nonempty TopologyByExample.HilbertCubeWithTail := (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
  exact h249
private theorem factSPRMLZS3T5VW : ¬(PreconnectedSpace (spQFNBURA6ZCN3)) :=
  have _h248 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h250 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKVQDCQNPCSFN : ¬(TopologyByExample.PathPreconnectedSpace (spQFNBURA6ZCN3)) :=
  have _h253 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h254 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factOXRTSNWWYXCT : ¬(LocallyConnectedSpace (spQFNBURA6ZCN3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact465TE6HFX35A («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXBDMOALBQ3H3 : ¬(TopologyByExample.BiconnectedSpace (spQFNBURA6ZCN3)) :=
  propLogicHSOW4744KAQM _ _ factSPRMLZS3T5VW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQFNBURA6ZCN3)))
private theorem factO5QKHCNRDY3Z : ¬(TopologyByExample.HasCountableDispersionSet (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factEJZ5KT3HKEK4 : ¬(TopologyByExample.HasDispersionPoint (spQFNBURA6ZCN3)) :=
  propLogicBTI3WTX5LYSO _ _ factO5QKHCNRDY3Z (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spQFNBURA6ZCN3)))
private theorem factP6I5EUADML6J : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factMKM3NEXE4QX7 : ¬(TotallyDisconnectedSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factWYU7XOVPH5CP : ¬(TotallySeparatedSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factE7NTNHTWSES2 : ¬(ZeroDimensionalSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNZFZCYNZ3R2H : ¬(TopologyByExample.ScatteredSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.sum-scattered» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7K22JNSK6VAT : ¬(DiscreteTopology (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4KQSEDRHUJPS («conditional_rule.sum-discrete» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factNTOMUPRL25YH : ¬(TopologyByExample.PunctiformSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSWZ2TFVCBPNC : ¬(ContractibleSpace (spQFNBURA6ZCN3)) :=
  propLogicHSOW4744KAQM _ _ factKVQDCQNPCSFN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQFNBURA6ZCN3)))
private theorem factQYAL6QBZDRSQ : ¬(TopologyByExample.FixedPointProperty (spQFNBURA6ZCN3)) :=
  propLogicBTI3WTX5LYSO _ _ factSPRMLZS3T5VW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQFNBURA6ZCN3)))
private theorem factB7ZJEQKGFY6S : ¬(CompactSpace (spQFNBURA6ZCN3)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSUKWDB4SKV4D («conditional_rule.sum-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factSTV5M6AG62VJ : LocallyCompactSpace (spQFNBURA6ZCN3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factY4BPNAGF6XZL Shared00.factXOAQ2XWCOESK («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2C3BHHDURHSM : SigmaCompactSpace (spQFNBURA6ZCN3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factG66A6Z3PRNCO Shared00.factE4JK3BQNJG6J («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGWQRNWMS3PB3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factR4ESMJQPRTFR («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCLX3P5N3FWUD : TopologyByExample.HasIsolatedPoint (spQFNBURA6ZCN3) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared00.factRWN65DZ5Z2L4 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK52LMYU3DO5X : Nontrivial TopologyByExample.HilbertCubeWithTail := by
  have h294 : Nontrivial TopologyByExample.HilbertCubeWithTail := TopologyByExample.HilbertCubeWithTail.nontrivial
  exact h294
private theorem factBQRZKY43XMH6 : ¬(TopologyByExample.HomogeneousSpace (spQFNBURA6ZCN3)) :=
  have _h293 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h295 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factQBQ34FCQLSQ7 Shared00.factTTXXUZPMBHN6 («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYESFGRD7KBGG : ¬(TopologyByExample.BihomogeneousSpace (spQFNBURA6ZCN3)) :=
  propLogicHSOW4744KAQM _ _ factBQRZKY43XMH6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQFNBURA6ZCN3)))
private theorem fact7IDRR57LBNTE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQFNBURA6ZCN3)) :=
  have _h300 : Nonempty ((ℕ → Bool) ⊕ (ℕ)) := conditionL2R646VZEX5J
  have _h301 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared00.factO6GCY7QBHPJC Shared00.fact22JIDME5OUEC Shared00.factQBQ34FCQLSQ7 Shared00.factTTXXUZPMBHN6 Shared00.factSHBISO7ZBJ6Y («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factUJOYNXTRQS3T : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQFNBURA6ZCN3)) :=
  propLogicHSOW4744KAQM _ _ factYESFGRD7KBGG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQFNBURA6ZCN3)))
private theorem fact2MTQKILC4TJ4 : ¬(TopologyByExample.RigidSpace (spQFNBURA6ZCN3)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factAQQAI6NMP4FY («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDALHD5HSCIOA : SecondCountableTopology (spQFNBURA6ZCN3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factE2AKYU7XNLNP Shared00.factTJ7Y25BDNX7O («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factONPEVYVB6DCA : ¬(TopologyByExample.EmbeddableInRealLine (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQX6SFVV5HTE7 : ¬(∃ o : LinearOrder (spQFNBURA6ZCN3), @OrderTopology (spQFNBURA6ZCN3) _ o.toPreorder) := by
  have h312 : (SecondCountableTopology (spQFNBURA6ZCN3)) → (∃ o : LinearOrder (spQFNBURA6ZCN3), @OrderTopology (spQFNBURA6ZCN3) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spQFNBURA6ZCN3)) := by
    clear * -
    let X : Type _ := spQFNBURA6ZCN3
    intro h1 h2
    let : SecondCountableTopology (spQFNBURA6ZCN3) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spQFNBURA6ZCN3))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spQFNBURA6ZCN3))
  have h307 : ¬(∃ o : LinearOrder (spQFNBURA6ZCN3), @OrderTopology (spQFNBURA6ZCN3) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spQFNBURA6ZCN3)) (∃ o : LinearOrder (spQFNBURA6ZCN3), @OrderTopology (spQFNBURA6ZCN3) _ o.toPreorder) (SecondCountableTopology (spQFNBURA6ZCN3)) factDALHD5HSCIOA factONPEVYVB6DCA h312
  exact h307
private theorem factKFNYDF74SJ46 : ¬(TopologyByExample.DimAtMostOneSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factZSGCUJ4DO7YC : ¬(TopologyByExample.FiniteDimensionalSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2J2AFHC2SAIT : ¬(TopologyByExample.CountableDimensionalSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact6G3KYC3PG4AY : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spQFNBURA6ZCN3)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factG3GKNPE3BEGV : TopologicalSpace.IsCompletelyMetrizableSpace (spQFNBURA6ZCN3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5GSDMTWT664V Shared00.factTB7WGTIWXYXY («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDPNX6UHGBKBQ : TopologicalSpace.SeparableSpace (spQFNBURA6ZCN3) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factO6GCY7QBHPJC Shared00.fact22JIDME5OUEC («conditional_rule.sum-separable» (X := ((ℕ → Bool) ⊕ (ℕ))) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factPWZPCKRLDPAH : ¬(PreconnectedSpace (sp53HKFBRG3NDD)) :=
  have _h326 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h327 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factHLHRASZPTZG3 : ¬(TopologyByExample.PathPreconnectedSpace (sp53HKFBRG3NDD)) :=
  have _h330 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h331 : Nonempty TopologyByExample.HilbertCubeWithTail := conditionMQBCPGBLNGCM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factAKL234BWFFO5 : LocallyConnectedSpace (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact276S4DMEXZMQ Shared00.factDE6JA7AIX6AR («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factDBWTWQULZY2Q : ¬(TopologyByExample.BiconnectedSpace (sp53HKFBRG3NDD)) :=
  propLogicHSOW4744KAQM _ _ factPWZPCKRLDPAH (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp53HKFBRG3NDD)))
private theorem factZVHTOHMORHV4 : ¬(TopologyByExample.HasCountableDispersionSet (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJX4DDLKSAYFF («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factFXGEP4U7AZ3B : ¬(TopologyByExample.HasDispersionPoint (sp53HKFBRG3NDD)) :=
  propLogicBTI3WTX5LYSO _ _ factZVHTOHMORHV4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp53HKFBRG3NDD)))
private theorem factZ32EW63FOH4I : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factICLIGC5LQPGX («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYGIHSOS6C42V : ¬(TotallyDisconnectedSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4A6HBVL6G6O («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factBURBAFQRZMER : ¬(TotallySeparatedSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZDGYCCWD6BU3 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact552MZ6A2NWLD : ¬(ZeroDimensionalSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factB4G73PUDX2LH («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factFKJD5ACOYFMW : ¬(TopologyByExample.ScatteredSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEBNH2ASGIYBS («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXS2PD47COUFO : ¬(DiscreteTopology (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact4KQSEDRHUJPS («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factKPHGPLAXGKCI : ¬(TopologyByExample.PunctiformSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDIWJRPFAAAR4 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factGRU3YQLP7HKH : ¬(ContractibleSpace (sp53HKFBRG3NDD)) :=
  propLogicHSOW4744KAQM _ _ factHLHRASZPTZG3 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp53HKFBRG3NDD)))
private theorem factAIK6RXMYSP3M : ¬(TopologyByExample.FixedPointProperty (sp53HKFBRG3NDD)) :=
  propLogicBTI3WTX5LYSO _ _ factPWZPCKRLDPAH (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp53HKFBRG3NDD)))
private theorem fact7CCOW2ZMRHSW : ¬(CompactSpace (sp53HKFBRG3NDD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factRVEPSOWLSLNJ : LocallyCompactSpace (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD6VHW4RVWGLK Shared00.factXOAQ2XWCOESK («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factXO5C7V6PCVDG : SigmaCompactSpace (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factSEID3ZHK6EUD Shared00.factE4JK3BQNJG6J («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact2CKAABCZ3XFK : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp53HKFBRG3NDD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factCZNIPDPYCUEA : TopologyByExample.HasIsolatedPoint (sp53HKFBRG3NDD) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3HZNTA46VCA5 : ¬(TopologyByExample.HomogeneousSpace (sp53HKFBRG3NDD)) :=
  have _h370 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h371 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factTTXXUZPMBHN6 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7BPWOOLCUE32 : ¬(TopologyByExample.BihomogeneousSpace (sp53HKFBRG3NDD)) :=
  propLogicHSOW4744KAQM _ _ fact3HZNTA46VCA5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp53HKFBRG3NDD)))
private theorem factG7SON5ULHP6X : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp53HKFBRG3NDD)) :=
  have _h376 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h377 : Nontrivial TopologyByExample.HilbertCubeWithTail := conditionK52LMYU3DO5X
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.fact22JIDME5OUEC Shared00.factUVHLNSEAZAAW Shared00.factTTXXUZPMBHN6 Shared00.factSHBISO7ZBJ6Y («conditional_rule.sum-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQTLWONOSOQIL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp53HKFBRG3NDD)) :=
  propLogicHSOW4744KAQM _ _ fact7BPWOOLCUE32 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp53HKFBRG3NDD)))
private theorem factEDZZ3M7JRQK3 : ¬(TopologyByExample.RigidSpace (sp53HKFBRG3NDD)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact3EH5HIL57N2M : SecondCountableTopology (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQKYQHGSQS6WJ Shared00.factTJ7Y25BDNX7O («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7V4GBEGZFEMS : ¬(TopologyByExample.EmbeddableInRealLine (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNOOXHLR2LZX7 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5AE4JWWHXY6W : ¬(∃ o : LinearOrder (sp53HKFBRG3NDD), @OrderTopology (sp53HKFBRG3NDD) _ o.toPreorder) := by
  have h388 : (SecondCountableTopology (sp53HKFBRG3NDD)) → (∃ o : LinearOrder (sp53HKFBRG3NDD), @OrderTopology (sp53HKFBRG3NDD) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp53HKFBRG3NDD)) := by
    clear * -
    let X : Type _ := sp53HKFBRG3NDD
    intro h1 h2
    let : SecondCountableTopology (sp53HKFBRG3NDD) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp53HKFBRG3NDD))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp53HKFBRG3NDD))
  have h383 : ¬(∃ o : LinearOrder (sp53HKFBRG3NDD), @OrderTopology (sp53HKFBRG3NDD) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp53HKFBRG3NDD)) (∃ o : LinearOrder (sp53HKFBRG3NDD), @OrderTopology (sp53HKFBRG3NDD) _ o.toPreorder) (SecondCountableTopology (sp53HKFBRG3NDD)) fact3EH5HIL57N2M fact7V4GBEGZFEMS h388
  exact h383
private theorem factFNKOSSUSSJXU : ¬(TopologyByExample.DimAtMostOneSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factMHKIZD7CZ46Q («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact4OIF23C46OSW : ¬(TopologyByExample.FiniteDimensionalSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factW2F4D4LXGYLF («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factYGRA7JNH4P45 : ¬(TopologyByExample.CountableDimensionalSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factLVL4PKSXRCE7 («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factVSPD3TXQJLF4 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp53HKFBRG3NDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factD3JXZ4EAFDOM («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem factQ5ZFKTUHGMGQ : TopologicalSpace.IsCompletelyMetrizableSpace (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factAYT723KE6FN7 Shared00.factTB7WGTIWXYXY («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
private theorem fact7L7CYKDRWKJH : TopologicalSpace.SeparableSpace (sp53HKFBRG3NDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.fact22JIDME5OUEC («conditional_rule.sum-separable» (X := (ℕ)) (Y := (TopologyByExample.HilbertCubeWithTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVXVSCP7Y6Q73 : Nonempty TopologyByExample.PolCompactum := by
  have h403 : Nonempty TopologyByExample.PolCompactum := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
  exact h403
private theorem factEKX7N5VCO335 : ¬(PreconnectedSpace (spRZREKW2SWPDZ)) :=
  have _h402 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h404 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factLQ3L3E6E3Z7S : ¬(TopologyByExample.PathPreconnectedSpace (spRZREKW2SWPDZ)) :=
  have _h407 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h408 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factUCRNGU5DXUWZ : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_locallyConnected
private theorem factARPDJOO3RTL6 : ¬(LocallyConnectedSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUCRNGU5DXUWZ («conditional_rule.sum-locally-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factP5G2MSKXQBFW : ¬(TopologyByExample.BiconnectedSpace (spRZREKW2SWPDZ)) :=
  propLogicHSOW4744KAQM _ _ factEKX7N5VCO335 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spRZREKW2SWPDZ)))
private theorem factQV4S4HMIUKS2 : ¬(TopologyByExample.HasCountableDispersionSet (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRLQS6PYD5Z4V («conditional_rule.sum-has-countable-dispersion-set» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factFPESL5Z6J6AX : ¬(TopologyByExample.HasDispersionPoint (spRZREKW2SWPDZ)) :=
  propLogicBTI3WTX5LYSO _ _ factQV4S4HMIUKS2 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spRZREKW2SWPDZ)))
private theorem factBKFXWSKTBW2K : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZJBUYAWTVIBK («conditional_rule.sum-totally-path-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact3EUPTCT7ILJ7 : ¬(TotallyDisconnectedSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRESIXR65P2D2 («conditional_rule.sum-totally-disconnected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact3OC3N7CMBXPQ : ¬(TotallySeparatedSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVV5O7OU7YGPM («conditional_rule.sum-totally-separated» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factRMB2PZFRVJ77 : ¬(ZeroDimensionalSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJDPTCZM55HJP («conditional_rule.sum-zero-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factSJARJPTH7WCX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared00.factUVFN3BCB5PKN Shared00.factJDPTCZM55HJP (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.PolCompactum)))
private theorem fact5ACCGDYCIG2W : ¬(TopologyByExample.ScatteredSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSJARJPTH7WCX («conditional_rule.sum-scattered» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factUUEXKHT2H5CR : ¬(DiscreteTopology TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factUCRNGU5DXUWZ (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PolCompactum)))
private theorem factA2CHBSAONUA4 : ¬(DiscreteTopology (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factUUEXKHT2H5CR («conditional_rule.sum-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factQORBH5YWWPMW : ¬(TopologyByExample.PunctiformSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factRPQ7FWOVLF42 («conditional_rule.sum-punctiform» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact2Y66MCOXZPHS : ¬(ContractibleSpace (spRZREKW2SWPDZ)) :=
  propLogicHSOW4744KAQM _ _ factLQ3L3E6E3Z7S (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spRZREKW2SWPDZ)))
private theorem factMFTTMFY5W3BD : ¬(TopologyByExample.FixedPointProperty (spRZREKW2SWPDZ)) :=
  propLogicBTI3WTX5LYSO _ _ factEKX7N5VCO335 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spRZREKW2SWPDZ)))
private theorem factCIG5UMF5DHX5 : ¬(CompactSpace (spRZREKW2SWPDZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDLIWOIMEYZOJ («conditional_rule.sum-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factOKIQ3ADTSXQZ : LocallyCompactSpace (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTWZUSZ2CBNCQ Shared00.factR6X52LRHDNYG («conditional_rule.sum-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factGXUWKKFU2YKL : SigmaCompactSpace (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factAQ6LS4BNMSKJ Shared00.fact27D7NZUX6UPF («conditional_rule.sum-sigma-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factJTKNPVDFNWLE : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factQZRDTDLL4V54 («conditional_rule.sum-nowhere-locally-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact3M2NLP7CEKGI : TopologyByExample.HasIsolatedPoint (spRZREKW2SWPDZ) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact4PN5RI3NJKO3 («conditional_rule.sum-has-isolated-point-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factZKYFJCDDDHEZ : ¬(TopologyByExample.HomogeneousSpace (spRZREKW2SWPDZ)) :=
  have _h451 : Nonempty ((OnePoint (ℕ)) ⊕ (ℕ)) := conditionR2NSMRIJRRFH
  have _h452 : Nonempty TopologyByExample.PolCompactum := conditionVXVSCP7Y6Q73
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared00.factOSRRHYEQXR2J Shared00.factRESIXR65P2D2 («conditional_rule.sum-mismatch-not-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact6YTNKXYNESQS : ¬(TopologyByExample.BihomogeneousSpace (spRZREKW2SWPDZ)) :=
  propLogicHSOW4744KAQM _ _ factZKYFJCDDDHEZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRZREKW2SWPDZ)))
private theorem factLRR67AOZRQDW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRZREKW2SWPDZ)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared00.factKBEQPFTFIFYF Shared00.fact3L7VOJ6RVG6T Shared00.factAWDVYZ2Y7CAJ Shared00.fact7LYMPPBU43T3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factVUI6V3RJXADN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRZREKW2SWPDZ)) :=
  propLogicHSOW4744KAQM _ _ fact6YTNKXYNESQS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRZREKW2SWPDZ)))
private theorem fact4ZX742SLMHCW : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_rigid
private theorem factRLR4UBKHF2VD : ¬(TopologyByExample.RigidSpace (spRZREKW2SWPDZ)) :=
  propLogicJTINVRQPEKBV _ _ _ fact4ZX742SLMHCW («conditional_rule.sum-not-rigid-clauses» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factM7AR4J6A7STU : SecondCountableTopology (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKBEQPFTFIFYF Shared00.fact3L7VOJ6RVG6T («conditional_rule.sum-second-countable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factJAFWLLWQXHOZ : ¬(TopologyByExample.EmbeddableInRealLine (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact5FT6GXFQN4VJ («conditional_rule.sum-embeddable-in-real-line» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC6NETUFIVHWG : ¬(∃ o : LinearOrder (spRZREKW2SWPDZ), @OrderTopology (spRZREKW2SWPDZ) _ o.toPreorder) := by
  have h467 : (SecondCountableTopology (spRZREKW2SWPDZ)) → (∃ o : LinearOrder (spRZREKW2SWPDZ), @OrderTopology (spRZREKW2SWPDZ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spRZREKW2SWPDZ)) := by
    clear * -
    let X : Type _ := spRZREKW2SWPDZ
    intro h1 h2
    let : SecondCountableTopology (spRZREKW2SWPDZ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spRZREKW2SWPDZ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spRZREKW2SWPDZ))
  have h462 : ¬(∃ o : LinearOrder (spRZREKW2SWPDZ), @OrderTopology (spRZREKW2SWPDZ) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spRZREKW2SWPDZ)) (∃ o : LinearOrder (spRZREKW2SWPDZ), @OrderTopology (spRZREKW2SWPDZ) _ o.toPreorder) (SecondCountableTopology (spRZREKW2SWPDZ)) factM7AR4J6A7STU factJAFWLLWQXHOZ h467
  exact h462
private theorem fact6OQTESD4SBNE : ¬(TopologyByExample.DimAtMostOneSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factON2BFSPBVTW4 («conditional_rule.sum-dim-at-most-one» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact7ZGP7UOWDHV7 : ¬(TopologyByExample.FiniteDimensionalSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factF3KHRFMHUKSZ («conditional_rule.sum-finite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factNVTVY3QSDCJG : ¬(TopologyByExample.CountableDimensionalSpace (spRZREKW2SWPDZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDUASD6BEM7PB («conditional_rule.sum-countable-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factSMUECT7CSRYR : TopologyByExample.WeaklyInfiniteDimensionalSpace (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVRYZNRSDMI34 Shared00.factGLC65P4EQPDW («conditional_rule.sum-weakly-infinite-dimensional» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem fact5R24KS7KALFD : TopologicalSpace.IsCompletelyMetrizableSpace (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXPFJ3HT7GN76 Shared00.factYBRF6IE54DFL («conditional_rule.sum-completely-metrizable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factYNRWV47XJ3XZ : TopologicalSpace.SeparableSpace (spRZREKW2SWPDZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2D6PAETS5VQN Shared00.factRXMC6EX56D6H («conditional_rule.sum-separable» (X := ((OnePoint (ℕ)) ⊕ (ℕ))) (Y := (TopologyByExample.PolCompactum)))
private theorem factZPKQR5IEFFC3 : ¬(Subsingleton TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ fact4ZX742SLMHCW (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.PolCompactum)))
private theorem factDOTHG5VBNHIB : ¬(PreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ Shared00.factP2LSZ2QSWLFN Shared00.fact4PN5RI3NJKO3 factZPKQR5IEFFC3 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.PolCompactum)))
private theorem factJGJ6ATJSFL23 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factDOTHG5VBNHIB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem factZYL4SQFK3BMG : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum) :=
  propLogicPO62FX7M2V75 _ _ _ Shared00.factQLLD4DT4HZDF Shared00.factZJBUYAWTVIBK (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.PolCompactum)))
private theorem factODOQMINI4BZO : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factZYL4SQFK3BMG (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PolCompactum)))
private theorem factHWR75XTRHLBD : ¬(ContractibleSpace TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factJGJ6ATJSFL23 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.PolCompactum)))
private theorem factK6GMDBEEA27W : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum) :=
  propLogicBTI3WTX5LYSO _ _ factDOTHG5VBNHIB (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.PolCompactum)))
private theorem factJP7LY356GHJB : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared00.fact4PN5RI3NJKO3 factUUEXKHT2H5CR (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PolCompactum)))
private theorem factPQRRIJBYJWYD : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factJP7LY356GHJB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PolCompactum)))
private theorem factNDSQAXMSKZHN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum) :=
  propLogicHSOW4744KAQM _ _ factPQRRIJBYJWYD (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.PolCompactum)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XW4UKKJFLEA : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := by
  have h501 : (SecondCountableTopology TopologyByExample.PolCompactum) → (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) := by
    clear * -
    let X : Type _ := TopologyByExample.PolCompactum
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.PolCompactum := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)
  have h500 : ¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum) (∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder) (SecondCountableTopology TopologyByExample.PolCompactum) Shared00.fact3L7VOJ6RVG6T Shared00.fact5FT6GXFQN4VJ h501
  exact h500
private theorem fact7VDTZOEEZIW6 : ¬(PreconnectedSpace (spLEPZEEEA7LY3)) :=
  have _h503 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h504 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact7S6YRI2XGJF2 : ¬(TopologyByExample.PathPreconnectedSpace (spLEPZEEEA7LY3)) :=
  have _h507 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h508 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factHGOFQ3SMJDTK : ¬(LocallyConnectedSpace (spLEPZEEEA7LY3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factWIBPLGBQ27JR : ¬(TopologyByExample.BiconnectedSpace (spLEPZEEEA7LY3)) :=
  propLogicHSOW4744KAQM _ _ fact7VDTZOEEZIW6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spLEPZEEEA7LY3)))
private theorem factRLQGHYQ56GXK : ¬(TopologyByExample.HasDispersionPoint (spLEPZEEEA7LY3)) :=
  propLogicBTI3WTX5LYSO _ _ factWIBPLGBQ27JR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spLEPZEEEA7LY3)))
private theorem fact5B54BAEDYN3M : TopologyByExample.TotallyPathDisconnectedSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJENTAEOU43NR Shared00.factJCZ35ZFMFRNB («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factMNEEDCVCQWL2 : ¬(TotallyDisconnectedSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOHDXB27XANVC («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact6W4JKKDEF4RC : ¬(TotallySeparatedSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6QO53D2KP47 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factO7F6C5DLPTVK : ¬(ZeroDimensionalSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factU27K4OQZXCLS («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factNR55KNGUGWX7 : ¬(TopologyByExample.ScatteredSpace (spLEPZEEEA7LY3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factPX5SG2376MYG : ¬(DiscreteTopology (spLEPZEEEA7LY3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factWYXDI5H6XPTS : TopologyByExample.PunctiformSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factY2RQGTUFGCS6 Shared00.factOGXKZLBEGCID («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact4KIQ5JDKXSNR : TopologyByExample.HasCountableDispersionSet (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factOILS73XWGSG5 Shared00.factKU2H6NZE5NYX («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact427H7T5FCK4M : ¬(ContractibleSpace (spLEPZEEEA7LY3)) :=
  propLogicHSOW4744KAQM _ _ fact7S6YRI2XGJF2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spLEPZEEEA7LY3)))
private theorem factFU64LTCW2QNU : ¬(TopologyByExample.FixedPointProperty (spLEPZEEEA7LY3)) :=
  propLogicBTI3WTX5LYSO _ _ fact7VDTZOEEZIW6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spLEPZEEEA7LY3)))
private theorem factVYV4VEWR7RA4 : ¬(CompactSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYHD3EEAJGTAH («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factBV3ODZBT7QOQ : ¬(LocallyCompactSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZXZ4M6MKOT5B («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factJ45X3OQBQSFM : ¬(SigmaCompactSpace (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIDNRMFDNLWA6 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact5KNVGPZICB4E : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLEPZEEEA7LY3)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factFY7ZR5ZJ5BLI : ¬(TopologyByExample.HasIsolatedPoint (spLEPZEEEA7LY3)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3U4CR55TYHCD Shared00.factDK7PQ3JE7TAX («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact7AU3VINFYXIR : ¬(TopologyByExample.HomogeneousSpace (spLEPZEEEA7LY3)) :=
  have _h547 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h548 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factOHDXB27XANVC («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factBMWMDZN5CBEO : ¬(TopologyByExample.BihomogeneousSpace (spLEPZEEEA7LY3)) :=
  propLogicHSOW4744KAQM _ _ fact7AU3VINFYXIR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLEPZEEEA7LY3)))
private theorem factDTL5ITLWELFS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLEPZEEEA7LY3)) :=
  propLogicEMPK6NSFJ7RF _ _ _ _ _ _ _ _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factMFEDOZNEP6IZ Shared00.factTTOL2UZI6OBG Shared00.factWLLP7L6CZMAL Shared00.factJWXMALTT2GC6 («conditional_rule.sum-lc-nlc-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factNQGRLAM6CPT6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLEPZEEEA7LY3)) :=
  propLogicHSOW4744KAQM _ _ factBMWMDZN5CBEO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLEPZEEEA7LY3)))
private theorem fact566FNWQ6HBH4 : ¬(TopologyByExample.RigidSpace (spLEPZEEEA7LY3)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factVT3UQ6KUGKSM : ¬(TopologyByExample.LocallyOrderableSpace (spLEPZEEEA7LY3)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact4PRLY7KGH5E2 («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJBO5QF4THHSQ : ¬(∃ o : LinearOrder (spLEPZEEEA7LY3), @OrderTopology (spLEPZEEEA7LY3) _ o.toPreorder) := by
  have h561 : (∃ o : LinearOrder (spLEPZEEEA7LY3), @OrderTopology (spLEPZEEEA7LY3) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spLEPZEEEA7LY3)) := by
    clear * -
    let X : Type _ := spLEPZEEEA7LY3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spLEPZEEEA7LY3))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spLEPZEEEA7LY3))
  have h558 : ¬(∃ o : LinearOrder (spLEPZEEEA7LY3), @OrderTopology (spLEPZEEEA7LY3) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spLEPZEEEA7LY3), @OrderTopology (spLEPZEEEA7LY3) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spLEPZEEEA7LY3)) factVT3UQ6KUGKSM h561
  exact h558
private theorem factK3GZAXNOR7LD : ¬(TopologyByExample.EmbeddableInRealLine (spLEPZEEEA7LY3)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJSFD5OK2IPQO («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact4UZ3JM7QAYMG : TopologyByExample.DimAtMostOneSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5VIXBCMLH6JQ Shared00.factJLHSEGYPENOU («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factLSRTMDD4WJAT : TopologyByExample.FiniteDimensionalSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5SAU2OFNOG4O Shared00.factKUFNVX2H4YQG («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factQ2U426D2ONHA : TopologyByExample.CountableDimensionalSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factZHCPTPBRBIXD («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factBQJUN2IDFROR : TopologyByExample.WeaklyInfiniteDimensionalSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factHCNIYY7Z4PX2 Shared00.factYYWKN2JSABOW («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factFA3SOI6GKT5A : TopologicalSpace.IsCompletelyMetrizableSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factYGLOMGWWZNAP («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factFITBOMLX3OLA : TopologicalSpace.SeparableSpace (spLEPZEEEA7LY3) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factMFEDOZNEP6IZ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR64EMQPHMCCL : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h579 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h579
  have h580 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h580
  have h578 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h578
private theorem factPSR3RTYIWXLG : ¬(PreconnectedSpace (spJV6W4J7H7MBL)) :=
  have _h577 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h581 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factRIFBP7IEHUG4 : ¬(TopologyByExample.PathPreconnectedSpace (spJV6W4J7H7MBL)) :=
  have _h584 : Nonempty TopologyByExample.BucketHandle.Space := conditionYRPAVMEHOXME
  have _h585 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factXONP22BTLMZM : ¬(LocallyConnectedSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact6W2JIJCMZYKB («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact5QOQ3S4PKTOI : ¬(TopologyByExample.BiconnectedSpace (spJV6W4J7H7MBL)) :=
  propLogicHSOW4744KAQM _ _ factPSR3RTYIWXLG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spJV6W4J7H7MBL)))
private theorem factBUGPJOI5ZGSD : ¬(TopologyByExample.HasCountableDispersionSet (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZ6LQ47EQJG3A («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factALI5Z3MDFJQ2 : ¬(TopologyByExample.HasDispersionPoint (spJV6W4J7H7MBL)) :=
  propLogicBTI3WTX5LYSO _ _ factBUGPJOI5ZGSD (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spJV6W4J7H7MBL)))
private theorem factUXJBTSUFF32M : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIKAOX4UUVOP3 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factOPRDNZAOCEYD : ¬(TotallyDisconnectedSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAQISRF3RO52I («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factDRGRPG2NWZRI : ¬(TotallySeparatedSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factNXTPVST2JB5V («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact3DPF4RPK2S5H : ¬(ZeroDimensionalSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUKZ4ZSRKKNH4 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factP6QCX2XFTKRN : ¬(TopologyByExample.ScatteredSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factRX3DR46FZQPO («conditional_rule.sum-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factUJ35XR7CTVJQ : ¬(DiscreteTopology (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factP4SQVZXYNWGZ («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factRZT7YJIGS4FM : ¬(TopologyByExample.PunctiformSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAE65FQKQEHRY («conditional_rule.sum-punctiform» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact2B66L4R4GEW6 : ¬(ContractibleSpace (spJV6W4J7H7MBL)) :=
  propLogicHSOW4744KAQM _ _ factRIFBP7IEHUG4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spJV6W4J7H7MBL)))
private theorem factC55VIZMWMR5W : ¬(TopologyByExample.FixedPointProperty (spJV6W4J7H7MBL)) :=
  propLogicBTI3WTX5LYSO _ _ factPSR3RTYIWXLG (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spJV6W4J7H7MBL)))
private theorem factN3GZBXUEKCRQ : ¬(CompactSpace (spJV6W4J7H7MBL)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact3G5X7SHKJ2SD («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factN3PH75775SU7 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact2ECQH6CTDNBW : LocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factN3PH75775SU7 factL5MP7DOH6RQH (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factZWU4E74YOWUS : LocallyCompactSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2ECQH6CTDNBW Shared00.factE3LP2B6PM57H («conditional_rule.sum-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factEWY3T7GQ4STE : SigmaCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factEBSWG6JQ4BLC (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factOX5OM4TS5IX7 : SigmaCompactSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factEWY3T7GQ4STE Shared00.factRLTR7JEXYFPC («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factDPDGOYHTYIPO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGGSZMAXKOTT7 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact24YUAOXST6IZ : ¬(TopologyByExample.HasIsolatedPoint (spJV6W4J7H7MBL)) :=
  propLogicSDYYPOFVIXUN _ _ _ factH5IHT5YW72P4 Shared00.factX7RQICGJANWX («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factYMNPQ3AVDKK4 : TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factUVHLNSEAZAAW (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGMGSH5UMNMV : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h632 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h632
private theorem factCKDQJJIFIIUR : ¬(TopologyByExample.HomogeneousSpace (spJV6W4J7H7MBL)) :=
  have _h633 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h634 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ factB455A4ID6JH2 factYMNPQ3AVDKK4 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factNOKP4WBDUIME : ¬(TopologyByExample.BihomogeneousSpace (spJV6W4J7H7MBL)) :=
  propLogicHSOW4744KAQM _ _ factCKDQJJIFIIUR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJV6W4J7H7MBL)))
private theorem factP6VF7SKVYNK2 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem factLGDQGF67CCJK : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factB455A4ID6JH2 factP6VF7SKVYNK2 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factHCHBSJV7XT5M : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factLVPXP7RK2KSF factLGDQGF67CCJK (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factDIJP42BEKRMB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJV6W4J7H7MBL)) :=
  have _h643 : Nontrivial TopologyByExample.BucketHandle.Space := conditionAGMGSH5UMNMV
  have _h644 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ factSPWEUUAAIKAH Shared00.factCXCBKLNCSJU5 factB455A4ID6JH2 factYMNPQ3AVDKK4 factHCHBSJV7XT5M («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factN4A62BEO555K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJV6W4J7H7MBL)) :=
  propLogicHSOW4744KAQM _ _ factNOKP4WBDUIME (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJV6W4J7H7MBL)))
private theorem factJOIPTCVJUYXS : ¬(TopologyByExample.RigidSpace (spJV6W4J7H7MBL)) :=
  propLogicAQEP42RROULG _ _ _ factCHX55HJ7VZJG («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factKFBYDLR4GVZD : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.BucketHandle.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factN3PH75775SU7 factB455A4ID6JH2 fact6W2JIJCMZYKB (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factKQVGZXIOH6ZZ : ¬(TopologyByExample.LocallyOrderableSpace (spJV6W4J7H7MBL)) :=
  propLogicAQEP42RROULG _ _ _ factKFBYDLR4GVZD («conditional_rule.sum-locally-orderable-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factI5RH2TLDE4C6 : ¬(∃ o : LinearOrder (spJV6W4J7H7MBL), @OrderTopology (spJV6W4J7H7MBL) _ o.toPreorder) := by
  have h655 : (∃ o : LinearOrder (spJV6W4J7H7MBL), @OrderTopology (spJV6W4J7H7MBL) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spJV6W4J7H7MBL)) := by
    clear * -
    let X : Type _ := spJV6W4J7H7MBL
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spJV6W4J7H7MBL))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spJV6W4J7H7MBL))
  have h650 : ¬(∃ o : LinearOrder (spJV6W4J7H7MBL), @OrderTopology (spJV6W4J7H7MBL) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spJV6W4J7H7MBL), @OrderTopology (spJV6W4J7H7MBL) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spJV6W4J7H7MBL)) factKQVGZXIOH6ZZ h655
  exact h650
private theorem factTF4NDC6NDH26 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
private theorem factX4ABCAZ6CYKP : ¬(TopologyByExample.EmbeddableInRealLine (spJV6W4J7H7MBL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factTF4NDC6NDH26 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPZCWK3GN4RT2 : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space := TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
private theorem factOEKO5DUAVO22 : TopologyByExample.DimAtMostOneSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factPZCWK3GN4RT2 Shared00.fact2DBZUBWZTTWJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factF55XE356RJCA : TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factPZCWK3GN4RT2 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact27C3OOQDE7CI : TopologyByExample.FiniteDimensionalSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factF55XE356RJCA Shared00.factOLUPXXK5LMIY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factAPRM2AQU3ILF : TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factF55XE356RJCA factLVPXP7RK2KSF factN3PH75775SU7 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factRNNSUAV2VQLP : TopologyByExample.CountableDimensionalSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factAPRM2AQU3ILF Shared00.factKWLNQWTXZMUU («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4XO4TXPSSYK7 : NormalSpace TopologyByExample.BucketHandle.Space :=
  propLogicB6XQEAJICZUX _ _ _ factEBSWG6JQ4BLC fact43CIMYUXFNVP (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factI42P56WHVK77 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact4XO4TXPSSYK7 factF55XE356RJCA (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factUXPJLETGMPR4 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factI42P56WHVK77 Shared00.factDOMPOONA24JR («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factZMU3MD3LGSAK : TopologicalSpace.IsCompletelyMetrizableSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factVNONWCOBIG5R Shared00.factDHIEE6Z24UTN («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factEZYOEBPGOC3T : TopologicalSpace.SeparableSpace (spJV6W4J7H7MBL) :=
  propLogicWZFWVUAVDWQS _ _ _ factSPWEUUAAIKAH Shared00.factCXCBKLNCSJU5 («conditional_rule.sum-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4VM65YVNSZMI : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem factG6GQ5BEOZ4NC : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factP6VF7SKVYNK2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factQXNP6VCR2BIA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factG6GQ5BEOZ4NC (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem factIIVXJCILL4ON : ¬(PreconnectedSpace (spGDKLUCIGNQG2)) :=
  have _h683 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h684 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factBFVA6IPGYDYU : ¬(TopologyByExample.PathPreconnectedSpace (spGDKLUCIGNQG2)) :=
  have _h687 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h688 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factH22NC655MSIN («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factHC6HYFSKXETY : ¬(LocallyConnectedSpace (spGDKLUCIGNQG2)) :=
  have _h691 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h692 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factH56YNGBZW4SX («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factORGLQPE7GUMA : ¬(TopologyByExample.BiconnectedSpace (spGDKLUCIGNQG2)) :=
  have _h695 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h696 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicAQEP42RROULG _ _ _ Shared00.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factSELBYZUAA2AI : ¬(TopologyByExample.HasDispersionPoint (spGDKLUCIGNQG2)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact6GOB65I6L7KP : TopologyByExample.TotallyPathDisconnectedSpace (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factYH63BDNP45YY Shared00.factJCZ35ZFMFRNB (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factBBZO544SY6EB : ¬(TotallyDisconnectedSpace (spGDKLUCIGNQG2)) :=
  have _h703 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h704 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOHDXB27XANVC («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factDCUL6SSCMUST : ¬(TotallySeparatedSpace (spGDKLUCIGNQG2)) :=
  have _h707 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h708 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factT6QO53D2KP47 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factJZZ27HPVHBLJ : ¬(ZeroDimensionalSpace (spGDKLUCIGNQG2)) :=
  have _h711 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h712 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factU27K4OQZXCLS («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factQIOGUGHQ6IW3 : ¬(TopologyByExample.ScatteredSpace (spGDKLUCIGNQG2)) :=
  have _h715 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h716 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factTZBHT6SAUFWG («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factH5PAOHSWK43I : ¬(DiscreteTopology (spGDKLUCIGNQG2)) :=
  have _h719 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.fact3ZNBW4AQ7GRZ («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact6WNVBZ7VYEZP : TopologyByExample.PunctiformSpace (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factNHG6CL5TYFXT Shared00.factOGXKZLBEGCID (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factFWSYTTYDH5NA : TopologyByExample.HasCountableDispersionSet (spGDKLUCIGNQG2) :=
  have _h724 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h725 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicGUUBEVDADQQW _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factHOXYCXMPGV2K Shared00.factUVHLNSEAZAAW Shared00.factKU2H6NZE5NYX («conditional_rule.product-cds-polish-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factD76PRQJ3EBU3 : ¬(ContractibleSpace (spGDKLUCIGNQG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQSLVELL2HBNN («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factY6AWITSMEK24 : ¬(TopologyByExample.FixedPointProperty (spGDKLUCIGNQG2)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factB35R75ZP56EV : ¬(CompactSpace (spGDKLUCIGNQG2)) :=
  have _h732 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h733 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factYHD3EEAJGTAH («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factRO6MGYXYVWQQ : ¬(LocallyCompactSpace (spGDKLUCIGNQG2)) :=
  have _h736 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h737 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factZXZ4M6MKOT5B («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact7HAVU7DMVYCP : ¬(SigmaCompactSpace (spGDKLUCIGNQG2)) :=
  have _h740 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h741 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIDNRMFDNLWA6 («conditional_rule.product-sigma-compact» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factJA2LNXVFLDA2 : TopologyByExample.NowhereLocallyCompactSpace (spGDKLUCIGNQG2) :=
  propLogic6HVVHUFGWDES _ _ _ Shared00.factWLLP7L6CZMAL («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factTNOBF2GK2VLX : ¬(TopologyByExample.HasIsolatedPoint (spGDKLUCIGNQG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDK7PQ3JE7TAX («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factPFQY6TZCG4SD : ¬(TopologyByExample.HomogeneousSpace (spGDKLUCIGNQG2)) :=
  have _h748 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h749 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factCBK2L5ZTFLMD Shared00.factN7K4TBHCYFCB («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factWGL3GN5MGXAF : ¬(TopologyByExample.BihomogeneousSpace (spGDKLUCIGNQG2)) :=
  propLogicHSOW4744KAQM _ _ factPFQY6TZCG4SD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spGDKLUCIGNQG2)))
private theorem factTVAIA7WJGJD3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGDKLUCIGNQG2)) :=
  have _h754 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h755 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factDA5EWWZ2Q4L7 Shared00.factCBK2L5ZTFLMD Shared00.factNRP4OC3XQU7A Shared00.factN7K4TBHCYFCB («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factGLBADOUK33VQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGDKLUCIGNQG2)) :=
  propLogicHSOW4744KAQM _ _ factWGL3GN5MGXAF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spGDKLUCIGNQG2)))
private theorem factV62GDKX6JEPJ : ¬(TopologyByExample.RigidSpace (spGDKLUCIGNQG2)) :=
  have _h760 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h761 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factRWUKDKPIDJHH («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact5EBMHMD5JBFN : SecondCountableTopology (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQKYQHGSQS6WJ Shared00.factNRP4OC3XQU7A (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factOD6NMLI4M76L : ¬(TopologyByExample.EmbeddableInRealLine (spGDKLUCIGNQG2)) :=
  have _h767 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h768 : Nonempty TopologyByExample.CompleteErdosInfinity := conditionOGHLBUZQ2OKC
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factJSFD5OK2IPQO («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPICL4SZZGXFK : ¬(∃ o : LinearOrder (spGDKLUCIGNQG2), @OrderTopology (spGDKLUCIGNQG2) _ o.toPreorder) := by
  have h770 : (SecondCountableTopology (spGDKLUCIGNQG2)) → (∃ o : LinearOrder (spGDKLUCIGNQG2), @OrderTopology (spGDKLUCIGNQG2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spGDKLUCIGNQG2)) := by
    clear * -
    let X : Type _ := spGDKLUCIGNQG2
    intro h1 h2
    let : SecondCountableTopology (spGDKLUCIGNQG2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spGDKLUCIGNQG2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spGDKLUCIGNQG2))
  have h763 : ¬(∃ o : LinearOrder (spGDKLUCIGNQG2), @OrderTopology (spGDKLUCIGNQG2) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spGDKLUCIGNQG2)) (∃ o : LinearOrder (spGDKLUCIGNQG2), @OrderTopology (spGDKLUCIGNQG2) _ o.toPreorder) (SecondCountableTopology (spGDKLUCIGNQG2)) fact5EBMHMD5JBFN factOD6NMLI4M76L h770
  exact h763
private theorem factA2B76EFA2JDS : TopologyByExample.DimAtMostOneSpace (spGDKLUCIGNQG2) :=
  propLogicUBSD4IKVECTK _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factJLHSEGYPENOU («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factDN2BRSGXL63H : TopologyByExample.FiniteDimensionalSpace (spGDKLUCIGNQG2) :=
  propLogicLLY5JY722KXE _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factKUFNVX2H4YQG («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem fact6DMG7OGCMRE7 : TopologyByExample.CountableDimensionalSpace (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHFYU5U3RL45 Shared00.factZHCPTPBRBIXD (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factMDW6MZ37TJLL : NormalSpace (spGDKLUCIGNQG2) :=
  have _h779 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic4OFN7ABRPNTA _ _ _ Shared00.factRSWT63ZE73VV Shared00.factPBUBJCSY4BU5 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factFBTOTT6EFI7G : TopologyByExample.WeaklyInfiniteDimensionalSpace (spGDKLUCIGNQG2) :=
  propLogicIRMZMUXRMMDI _ _ _ factMDW6MZ37TJLL factDN2BRSGXL63H (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spGDKLUCIGNQG2)))
private theorem factQ2AOSR5JX4JP : TopologicalSpace.IsCompletelyMetrizableSpace (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factAYT723KE6FN7 Shared00.factYGLOMGWWZNAP (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
private theorem factO2KNUTDPXE3N : TopologicalSpace.SeparableSpace (spGDKLUCIGNQG2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factMFEDOZNEP6IZ (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.CompleteErdosInfinity)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h788 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBKIKDJYHEFYY : Nonempty ((Circle) ⊕ (ℕ → Bool)) := by
  have h789 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h789
  have h787 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := inferInstance
  exact h787
private theorem factMHR2UYYT2CIT : ¬(PreconnectedSpace (sp7YYR4Q2WZNNX)) :=
  have _h790 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h791 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factZHLVKGK657CB : ¬(TopologyByExample.PathPreconnectedSpace (sp7YYR4Q2WZNNX)) :=
  have _h794 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h795 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact2F5427TG7BZS : ¬(LocallyConnectedSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factGFGXRC4MRNXK («conditional_rule.sum-locally-connected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factJKOV5MTDRLPQ : ¬(TopologyByExample.BiconnectedSpace (sp7YYR4Q2WZNNX)) :=
  propLogicHSOW4744KAQM _ _ factMHR2UYYT2CIT (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7YYR4Q2WZNNX)))
private theorem factFDGSDZ5YCZL3 : T1Space (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factMC3JQAH7YP73 Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact5BMLXHQLACSH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factISVC4XO4VBWO («conditional_rule.sum-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factSTFR2OEYHDCQ : ¬(TopologyByExample.HasDispersionPoint (sp7YYR4Q2WZNNX)) :=
  propLogicNXLAYIACK4BU _ _ _ factFDGSDZ5YCZL3 fact5BMLXHQLACSH (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (sp7YYR4Q2WZNNX)))
private theorem fact3Y4OPPCYXI3Q : ¬(TotallyDisconnectedSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS4OBOQEM2OVT («conditional_rule.sum-totally-disconnected» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factG52RCOWALOZQ : ¬(TotallySeparatedSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factTCLXWEIQA5DP («conditional_rule.sum-totally-separated» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact4O4EVQXS5IHK : ¬(ZeroDimensionalSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7VW5BB4CLONU («conditional_rule.sum-zero-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factRZVIW2CAO5PT : ¬(TopologyByExample.ScatteredSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMCZ3DICGKBLH («conditional_rule.sum-scattered» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factBC647LU3GXHF : ¬(DiscreteTopology (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact3WQFXRKTFK6X («conditional_rule.sum-discrete» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factIH6FTDSPBLSM : ¬(TopologyByExample.PunctiformSpace (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBMZKZEBDYW3I («conditional_rule.sum-punctiform» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact26DDWH2FFSRV : TopologyByExample.HasCountableDispersionSet (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factNMJ6GXLYSSPB Shared00.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact7OXKCRQS454Z : ¬(ContractibleSpace (sp7YYR4Q2WZNNX)) :=
  propLogicHSOW4744KAQM _ _ factZHLVKGK657CB (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7YYR4Q2WZNNX)))
private theorem factUXX4SLO6UNCK : ¬(TopologyByExample.FixedPointProperty (sp7YYR4Q2WZNNX)) :=
  propLogicBTI3WTX5LYSO _ _ factMHR2UYYT2CIT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7YYR4Q2WZNNX)))
private theorem fact23MCHTRXXW3Y : ¬(CompactSpace (sp7YYR4Q2WZNNX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factLKKKY6CX23FW : LocallyCompactSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKQU4LYRRJAWE Shared00.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact25ZDYWIY43UB : SigmaCompactSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factABVI3O6SIS34 Shared00.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factD4KR62QXHW5E : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7YYR4Q2WZNNX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factFGSTT23SD4H6 : TopologyByExample.HasIsolatedPoint (sp7YYR4Q2WZNNX) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factLGHOWFVTZKJR : ¬(TopologyByExample.HomogeneousSpace (sp7YYR4Q2WZNNX)) :=
  have _h836 : Nonempty ((Circle) ⊕ (ℕ → Bool)) := conditionBKIKDJYHEFYY
  have _h837 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factGFGXRC4MRNXK Shared00.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factQAZ7J7KP7QFN : ¬(TopologyByExample.BihomogeneousSpace (sp7YYR4Q2WZNNX)) :=
  propLogicHSOW4744KAQM _ _ factLGHOWFVTZKJR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7YYR4Q2WZNNX)))
private theorem factC7EL2TQ6NNM5 : TopologyByExample.CountableDenseHomogeneousSpace (sp7YYR4Q2WZNNX) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factJOS2YPWQDQNK Shared00.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact5L7EQ23HK2WG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7YYR4Q2WZNNX)) :=
  propLogicHSOW4744KAQM _ _ factQAZ7J7KP7QFN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7YYR4Q2WZNNX)))
private theorem factZVGHU2DXRLEN : ¬(TopologyByExample.RigidSpace (sp7YYR4Q2WZNNX)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact4BPLEPRIPB3T : SecondCountableTopology (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factD2SVPZYXOWFE Shared00.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factMNM3FFWXDTMU : ¬(TopologyByExample.EmbeddableInRealLine (sp7YYR4Q2WZNNX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factDYG7ZVWLMZEB («conditional_rule.sum-embeddable-in-real-line» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOTSY727PJ47L : ¬(∃ o : LinearOrder (sp7YYR4Q2WZNNX), @OrderTopology (sp7YYR4Q2WZNNX) _ o.toPreorder) := by
  have h852 : (SecondCountableTopology (sp7YYR4Q2WZNNX)) → (∃ o : LinearOrder (sp7YYR4Q2WZNNX), @OrderTopology (sp7YYR4Q2WZNNX) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp7YYR4Q2WZNNX)) := by
    clear * -
    let X : Type _ := sp7YYR4Q2WZNNX
    intro h1 h2
    let : SecondCountableTopology (sp7YYR4Q2WZNNX) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp7YYR4Q2WZNNX))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp7YYR4Q2WZNNX))
  have h847 : ¬(∃ o : LinearOrder (sp7YYR4Q2WZNNX), @OrderTopology (sp7YYR4Q2WZNNX) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp7YYR4Q2WZNNX)) (∃ o : LinearOrder (sp7YYR4Q2WZNNX), @OrderTopology (sp7YYR4Q2WZNNX) _ o.toPreorder) (SecondCountableTopology (sp7YYR4Q2WZNNX)) fact4BPLEPRIPB3T factMNM3FFWXDTMU h852
  exact h847
private theorem factBVJAH3G55AKZ : TopologyByExample.DimAtMostOneSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4KCRV7KAWBAH Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem fact5IGS3V37PSVA : TopologyByExample.FiniteDimensionalSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3FDGMGSB2TZI Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factAKOY6ZIYYC2K : TopologyByExample.CountableDimensionalSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGTQSZAQKKRBM Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factUWDLOFHGZXH2 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factQMSLZ4RO6LPQ Shared00.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factQBOJY6JLOU37 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOYI6V5VQQND7 Shared00.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factYNTG7BJU5JN4 : TopologicalSpace.SeparableSpace (sp7YYR4Q2WZNNX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKZ7SWXWPODSH Shared00.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := ((Circle) ⊕ (ℕ → Bool))) (Y := (ℕ)))
private theorem factY5ISYHQSVL2P : ¬(PreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h866 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h867 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℕ)))
private theorem factHQQFLDD6A2EN : ¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ))) :=
  have _h870 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h871 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (ℕ)))
private theorem fact5BX4GRAHTMMA : LocallyConnectedSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBAXPULWZJPXK Shared00.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ)))
private theorem factNYWMIB5EZ2AF : ¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factY5ISYHQSVL2P (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact5HNFRL3QINZ5 : T1Space ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factOVXCWNN4WN4W Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ)))
private theorem fact5IGZVD7RGGNF : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem factC7BFC3TM2BIS : ¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ))) :=
  propLogicNXLAYIACK4BU _ _ _ fact5HNFRL3QINZ5 fact5IGZVD7RGGNF (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((Circle) ⊕ (ℕ))))
private theorem factEJOLAJXAFC7J : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ)))
private theorem fact6OMDNYYMRLJM : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ)))
private theorem factRRES6L3YJWKJ : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem fact42NVL47C5ZR4 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ)))
private theorem factTHSNESXLDI2Q : ¬(DiscreteTopology ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ)))
private theorem factBW3KN4VXFM5A : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ)))
private theorem factVIVP7SMUTXHK : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factYNCBYVREKFPJ Shared00.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ)))
private theorem factKB3DBS6QHCEI : ¬(ContractibleSpace ((Circle) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factHQQFLDD6A2EN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact7QFHYCLI5II3 : ¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factY5ISYHQSVL2P (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((Circle) ⊕ (ℕ))))
private theorem fact7INNQT74Y4CF : ¬(CompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ)))
private theorem fact645ZHVVDPVK5 : LocallyCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem factZ62J75CMFJ7E : SigmaCompactSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTEVRI4M5X6D6 Shared00.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ)))
private theorem factD3XVFXG4BYQI : ¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (ℕ)))
private theorem factIBZUD7ZTJM5W : TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ)) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHEEW7LU6CTCF : Nontrivial Circle := by
  have h912 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h912
private theorem factWBZY4XBPBLUZ : ¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  have _h913 : Nontrivial Circle := conditionHEEW7LU6CTCF
  have _h914 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (Circle)) (Y := (ℕ)))
private theorem factBO3RFZEP7QF4 : ¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factWBZY4XBPBLUZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem factTNL7JTUIEZ3L : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factWA4Q7P5DOF7M Shared00.fact5KWQUD5MS5TH (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ)))
private theorem factQNHZFXAUV3AF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factBO3RFZEP7QF4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Circle) ⊕ (ℕ))))
private theorem factIEROTUNGDYMC : ¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℕ)))
private theorem fact57KLX35ON6WA : SecondCountableTopology ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZMIH2WLE7WN7 Shared00.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ)))
private theorem factVKDQZT75UO4X : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRUMX2AVY2MWH : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := by
  have h929 : (SecondCountableTopology ((Circle) ⊕ (ℕ))) → (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) := by
    clear * -
    let X : Type _ := (Circle) ⊕ (ℕ)
    intro h1 h2
    let : SecondCountableTopology ((Circle) ⊕ (ℕ)) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))
  have h924 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ))) (∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((Circle) ⊕ (ℕ))) fact57KLX35ON6WA factVKDQZT75UO4X h929
  exact h924
private theorem factYZJNLY7NODKT : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4GQDWPDDYQYM Shared00.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ)))
private theorem factRHLRJEX34OD3 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7LX3FDBDA6J2 Shared00.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem factAGPFHGWMFKJJ : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFSQKY2ONKWHO Shared00.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem factXM52LMC2KDAR : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWDQNWTA3PCSZ Shared00.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ)))
private theorem factC5KYEXBFXWNL : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKXM4P5V2OUKI Shared00.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ)))
private theorem factLA7W4SQ2XFVP : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factTGINRJEPPBZW Shared00.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJA3A4CHQ4NMI : Nonempty TopologyByExample.ClopenDispersionTree.Space := by
  have h943 : Nonempty TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h943
private theorem factNGBMLF5AFSQY : ¬(PreconnectedSpace (sp7JSQAFJDNXDA)) :=
  have _h944 : Nonempty TopologyByExample.ClopenDispersionTree.Space := conditionJA3A4CHQ4NMI
  have _h945 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factM7NWCEPALIHK : ¬(TopologyByExample.PathPreconnectedSpace (sp7JSQAFJDNXDA)) :=
  have _h948 : Nonempty TopologyByExample.ClopenDispersionTree.Space := conditionJA3A4CHQ4NMI
  have _h949 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factSGF3II4VUJ2T : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem fact7ERAXSEXVGWP : TopologyByExample.BiconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factSGF3II4VUJ2T (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factOTHDPC2662VW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem factR2MSNK2H23SY : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ factOTHDPC2662VW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factC6ES5D3SAHIX : T2Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ factR2MSNK2H23SY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factOHKZY4ENVBV6 : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) := TopologyByExample.clopenDispersionTree_not_subsingleton
private theorem factUG6HD4GDWYWW : ¬(LocallyConnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ fact7ERAXSEXVGWP factC6ES5D3SAHIX factOHKZY4ENVBV6 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factKJOOKOKSJRH2 : ¬(LocallyConnectedSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUG6HD4GDWYWW («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factLAKZI5OQUR5V : ¬(TopologyByExample.BiconnectedSpace (sp7JSQAFJDNXDA)) :=
  propLogicHSOW4744KAQM _ _ factNGBMLF5AFSQY (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp7JSQAFJDNXDA)))
private theorem factUGCMZP5QQPBB : ¬(TopologyByExample.HasDispersionPoint (sp7JSQAFJDNXDA)) :=
  propLogicBTI3WTX5LYSO _ _ factLAKZI5OQUR5V (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp7JSQAFJDNXDA)))
private theorem fact3FI3LYJWUW4V : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact7ERAXSEXVGWP factC6ES5D3SAHIX (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact7ABDWAGHQSOM : TopologyByExample.TotallyPathDisconnectedSpace (sp7JSQAFJDNXDA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3FI3LYJWUW4V Shared00.factHXPMKIAFROSB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factG6JLJ4JQZQQ3 : PreconnectedSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ fact7ERAXSEXVGWP (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factSOF5IIWHPIGW : ¬(TotallyDisconnectedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factG6JLJ4JQZQQ3 factOHKZY4ENVBV6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factOTWPLTZARANA : ¬(TotallyDisconnectedSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOF5IIWHPIGW («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factT7R4EF2BOFOH : ¬(TotallySeparatedSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicBTI3WTX5LYSO _ _ factSOF5IIWHPIGW (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factE34EVO27Q35S : ¬(TotallySeparatedSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factT7R4EF2BOFOH («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factWW66A2EDZOIJ : T1Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factC6ES5D3SAHIX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factEPYJLQMQT4DO : T0Space TopologyByExample.ClopenDispersionTree.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWW66A2EDZOIJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factJAXT6CWVFFLD : ¬(ZeroDimensionalSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factEPYJLQMQT4DO factT7R4EF2BOFOH (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factWLXD6VD5RMYP : ¬(ZeroDimensionalSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJAXT6CWVFFLD («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factC7YRSMMI6GYY : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factWW66A2EDZOIJ factSOF5IIWHPIGW (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factKGSRN2YCAYKA : ¬(TopologyByExample.ScatteredSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factC7YRSMMI6GYY («conditional_rule.sum-scattered» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact5PQX3RYBPAPO : ¬(DiscreteTopology TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factG6JLJ4JQZQQ3 factOHKZY4ENVBV6 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factL7ER4UIV6BAW : ¬(DiscreteTopology (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5PQX3RYBPAPO («conditional_rule.sum-discrete» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact53QNIQP3SJPJ : TopologyByExample.PunctiformSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factC6ES5D3SAHIX fact7ERAXSEXVGWP (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factNLRZLIVM5VN6 : TopologyByExample.PunctiformSpace (sp7JSQAFJDNXDA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact53QNIQP3SJPJ Shared00.factOYROVNSW64S3 («conditional_rule.sum-punctiform» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factTN6FVMI6PZPF : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClopenDispersionTree.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factSGF3II4VUJ2T (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factCFR5LYXJ7OH4 : TopologyByExample.HasCountableDispersionSet (sp7JSQAFJDNXDA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTN6FVMI6PZPF Shared00.factFOTLYE3KENGR («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact67BR4XMR4SYJ : ¬(ContractibleSpace (sp7JSQAFJDNXDA)) :=
  propLogicHSOW4744KAQM _ _ factM7NWCEPALIHK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp7JSQAFJDNXDA)))
private theorem factBSEJ5ET5EEGG : ¬(TopologyByExample.FixedPointProperty (sp7JSQAFJDNXDA)) :=
  propLogicBTI3WTX5LYSO _ _ factNGBMLF5AFSQY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp7JSQAFJDNXDA)))
private theorem factMMYVY72N5PZ5 : ¬(CompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factC6ES5D3SAHIX fact7ERAXSEXVGWP factOHKZY4ENVBV6 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factBRH7SMMJP6SO : ¬(CompactSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMMYVY72N5PZ5 («conditional_rule.sum-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factDEJWLLM7YGYF : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicVRXQJ3DJSTRX _ _ _ _ factC6ES5D3SAHIX fact7ERAXSEXVGWP factOHKZY4ENVBV6 (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factTEBZLQN7TPRF : ¬(LocallyCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicHSOW4744KAQM _ _ factDEJWLLM7YGYF (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact24R574WHTRUK : ¬(LocallyCompactSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factTEBZLQN7TPRF («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factQ56R4FIETE7I : ParacompactSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ factR2MSNK2H23SY (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factXWOKY6XTVQOR : NormalSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factQ56R4FIETE7I factC6ES5D3SAHIX (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factLBRXBOUMEPC6 : ¬(SigmaCompactSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicTTAC7CB66X27 _ _ _ _ _ factC6ES5D3SAHIX factXWOKY6XTVQOR fact7ERAXSEXVGWP factOHKZY4ENVBV6 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact6B3JYCGBHM3G : ¬(SigmaCompactSpace (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLBRXBOUMEPC6 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factOHZGTSU2NLG7 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp7JSQAFJDNXDA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHBDBRXWWHHCG («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factIEDPC6NJQ2M3 : TopologyByExample.HasIsolatedPoint (sp7JSQAFJDNXDA) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared00.fact47UK34ZFU3HM («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFKNBASPKMJ4Z : Nontrivial TopologyByExample.ClopenDispersionTree.Space := by
  have h1030 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := inferInstance
  exact h1030
private theorem factQGJ3PBUFASEJ : ¬(TopologyByExample.HomogeneousSpace (sp7JSQAFJDNXDA)) :=
  have _h1031 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := conditionFKNBASPKMJ4Z
  have _h1032 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factG6JLJ4JQZQQ3 Shared00.factC4AZTVB7FEHL («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factD6AU5HZRHFFE : ¬(TopologyByExample.BihomogeneousSpace (sp7JSQAFJDNXDA)) :=
  propLogicHSOW4744KAQM _ _ factQGJ3PBUFASEJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7JSQAFJDNXDA)))
private theorem factBUWRGNZLJSP5 : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space := inferInstance
private theorem factI5Z6KEVSSNMC : TopologicalSpace.SeparableSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ factBUWRGNZLJSP5 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factW4BKIMVO4JSI : BaireSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factOTHDPC2662VW (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factGIJX5RYWECMS : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicD64B6PB763CN _ _ _ _ factSGF3II4VUJ2T factWW66A2EDZOIJ factOHKZY4ENVBV6 (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact6RYASCNUPB4I : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicQOILV35227B2 _ _ _ _ _ factG6JLJ4JQZQQ3 factBUWRGNZLJSP5 factW4BKIMVO4JSI factGIJX5RYWECMS (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem fact36YVL7IAAAEQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7JSQAFJDNXDA)) :=
  have _h1045 : Nontrivial TopologyByExample.ClopenDispersionTree.Space := conditionFKNBASPKMJ4Z
  have _h1046 : Nonempty TopologyByExample.RSWSpace := conditionQCNIAT7XBREJ
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ factI5Z6KEVSSNMC Shared00.factKKQ7LAOY4JZI factG6JLJ4JQZQQ3 Shared00.factC4AZTVB7FEHL fact6RYASCNUPB4I («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factDFTWXHPHX4Z6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7JSQAFJDNXDA)) :=
  propLogicHSOW4744KAQM _ _ factD6AU5HZRHFFE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7JSQAFJDNXDA)))
private theorem factBA7PK6GCH4MD : ¬(TopologyByExample.RigidSpace (sp7JSQAFJDNXDA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factVVKQ4V77LHBC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem fact25LYV2IJLA64 : RegularSpace TopologyByExample.ClopenDispersionTree.Space :=
  propLogic2ONNXVYZFURY _ _ factR2MSNK2H23SY (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factMK566GEBCCKH : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicRPXJ56LLA5CL _ _ _ _ fact25LYV2IJLA64 factG6JLJ4JQZQQ3 factUG6HD4GDWYWW (fun _ _ _ ↦ «conditional_rule.locally-orderable-regular-connected-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factN7YM2LUXMEZK : ¬(TopologyByExample.LocallyOrderableSpace (sp7JSQAFJDNXDA)) :=
  propLogicNACS6WE5I6RT _ _ _ factMK566GEBCCKH («conditional_rule.sum-locally-orderable-reflects» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH2JR3Y5CR3UU : ¬(∃ o : LinearOrder (sp7JSQAFJDNXDA), @OrderTopology (sp7JSQAFJDNXDA) _ o.toPreorder) := by
  have h1059 : (∃ o : LinearOrder (sp7JSQAFJDNXDA), @OrderTopology (sp7JSQAFJDNXDA) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (sp7JSQAFJDNXDA)) := by
    clear * -
    let X : Type _ := sp7JSQAFJDNXDA
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (sp7JSQAFJDNXDA))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (sp7JSQAFJDNXDA))
  have h1052 : ¬(∃ o : LinearOrder (sp7JSQAFJDNXDA), @OrderTopology (sp7JSQAFJDNXDA) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (sp7JSQAFJDNXDA), @OrderTopology (sp7JSQAFJDNXDA) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (sp7JSQAFJDNXDA)) factN7YM2LUXMEZK h1059
  exact h1052
private theorem factG6OU6D7LEALE : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClopenDispersionTree.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factG6JLJ4JQZQQ3 factUG6HD4GDWYWW (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.ClopenDispersionTree.Space)))
private theorem factI7R7ULRYC2CI : ¬(TopologyByExample.EmbeddableInRealLine (sp7JSQAFJDNXDA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factG6OU6D7LEALE («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factOQ7HQ3GQWJJR : ¬(TopologyByExample.DimAtMostOneSpace (sp7JSQAFJDNXDA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2FIUR2SU7JSB («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factCIFU22GIVLBK : ¬(TopologyByExample.FiniteDimensionalSpace (sp7JSQAFJDNXDA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNZKI5HY4CGPF («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factL4Z7NOD5LCTN : ¬(TopologyByExample.CountableDimensionalSpace (sp7JSQAFJDNXDA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factM6J66YFFA5PK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factH5FQT7MFDIEV : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (sp7JSQAFJDNXDA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factXXBER7L7FV5J («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factNIXEY3KS66T3 : TopologicalSpace.IsCompletelyMetrizableSpace (sp7JSQAFJDNXDA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOTHDPC2662VW Shared00.factIMR7GZXSBMUH («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
private theorem factQSBISWW2WGXD : TopologicalSpace.SeparableSpace (sp7JSQAFJDNXDA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factI5Z6KEVSSNMC Shared00.factKKQ7LAOY4JZI («conditional_rule.sum-separable» (X := (TopologyByExample.ClopenDispersionTree.Space)) (Y := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h1077 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h1077
private theorem factTQOWK4JDBLYW : ¬(PreconnectedSpace (spNO5YB7ZMH52G)) :=
  have _h1078 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1079 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factMYZAT6A3T3VW : ¬(TopologyByExample.PathPreconnectedSpace (spNO5YB7ZMH52G)) :=
  have _h1082 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1083 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPZUH4EFP4ZNG : ¬(LocallyConnectedSpace (spNO5YB7ZMH52G)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact6OZ5OLALHK6D : ¬(TopologyByExample.BiconnectedSpace (spNO5YB7ZMH52G)) :=
  propLogicHSOW4744KAQM _ _ factTQOWK4JDBLYW (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNO5YB7ZMH52G)))
private theorem factVART6QC2PPLR : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact4GINKCS6A5VH (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factPXTVBANMYLSS : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factVART6QC2PPLR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factDH7K2XUNSQ4U : T1Space (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ factPXTVBANMYLSS Shared00.factK6G255DY5OYT («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factIEUXB5CWB2QF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5FE27C2HDAY3 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact4YEF2QOIOR2K : ¬(TopologyByExample.HasDispersionPoint (spNO5YB7ZMH52G)) :=
  propLogicNXLAYIACK4BU _ _ _ factDH7K2XUNSQ4U factIEUXB5CWB2QF (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spNO5YB7ZMH52G)))
private theorem factZFNJH7H5GMJR : ¬(TotallyDisconnectedSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factC5YUUAMOYNAQ («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factKK2OEAI2KXNZ : ¬(TotallySeparatedSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMDCVDWSWHDWX («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factFAKT7AEMWSQS : ¬(ZeroDimensionalSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact2UPJVHSH2MDN («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factNUSGICX6NRUL : ¬(TopologyByExample.ScatteredSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factA6FEQK2X7C3L («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factDSQGIFYWQAZI : ¬(DiscreteTopology (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factSWEKIUFRWEIB («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factCABJ7ERZU5JG : ¬(TopologyByExample.PunctiformSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factI2UAASIIP3MN («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factLP6BQU5B5KDJ : TopologyByExample.HasCountableDispersionSet (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXJ2SWJVUYCIL Shared00.factEQOJJX7AEJCB («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPHX5L76UXU47 : ¬(ContractibleSpace (spNO5YB7ZMH52G)) :=
  propLogicHSOW4744KAQM _ _ factMYZAT6A3T3VW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNO5YB7ZMH52G)))
private theorem fact463SVCBYLSL5 : ¬(TopologyByExample.FixedPointProperty (spNO5YB7ZMH52G)) :=
  propLogicBTI3WTX5LYSO _ _ factTQOWK4JDBLYW (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNO5YB7ZMH52G)))
private theorem factSODW2VE4HHYU : ¬(CompactSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factUDBW52A4RULK («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factV2NISLNOK7Z6 : LocallyCompactSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factQAQGCL5UB5RH Shared00.factE3LP2B6PM57H («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factTTN37EYXUWBC : SigmaCompactSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2CRRK2V44S2R Shared00.factRLTR7JEXYFPC («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact357YVXOLKWQF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factTUP2ARYO5GNJ («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factKFQGGSWBFHNX : ¬(TopologyByExample.HasIsolatedPoint (spNO5YB7ZMH52G)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factB2OSXMXX27C5 Shared00.factX7RQICGJANWX («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact54FC3CZD44XJ : ¬(TopologyByExample.HomogeneousSpace (spNO5YB7ZMH52G)) :=
  have _h1128 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1129 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  propLogic3ER27UTIWHRY _ _ _ Shared00.factL3SHIYNEOITV Shared00.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factI4IXYDIWAU4D : ¬(TopologyByExample.BihomogeneousSpace (spNO5YB7ZMH52G)) :=
  propLogicHSOW4744KAQM _ _ fact54FC3CZD44XJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNO5YB7ZMH52G)))
private theorem factPU4SH5ITZ4FS : SecondCountableTopology (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factPYHLCNXAWHYE Shared00.fact62JSLGRCZCB7 («conditional_rule.sum-second-countable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factBUDEDFFGJ2YX : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicCEAWPNL42FWE _ _ _ Shared00.fact3L6H6WHKYNVI Shared00.factW7YH2WZ4QIHJ (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factDRHGMSXCHSPO : ¬(TopologyByExample.OpenOrbitsSpace (spNO5YB7ZMH52G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBUDEDFFGJ2YX («conditional_rule.sum-open-orbits» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factIVCVUM6JZRVI : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNO5YB7ZMH52G)) :=
  propLogicNDFIW4KYMVYV _ _ _ factPU4SH5ITZ4FS factDRHGMSXCHSPO (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spNO5YB7ZMH52G)))
private theorem factVZU67NHCIGV4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNO5YB7ZMH52G)) :=
  propLogicHSOW4744KAQM _ _ factI4IXYDIWAU4D (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNO5YB7ZMH52G)))
private theorem fact3Q4WC6K3MQS3 : ¬(TopologyByExample.RigidSpace (spNO5YB7ZMH52G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATWLAYESSI2X («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPJL64NNNCUZN : ∃ o : LinearOrder (spNO5YB7ZMH52G), @OrderTopology (spNO5YB7ZMH52G) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1146 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (spNO5YB7ZMH52G), @OrderTopology (spNO5YB7ZMH52G) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := (ℕ → Bool) × (ℕ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace ((ℕ → Bool) × (ℕ))) ∨ (∃ o : LinearOrder (spNO5YB7ZMH52G), @OrderTopology (spNO5YB7ZMH52G) _ o.toPreorder)))
    have h1145 : ∃ o : LinearOrder (spNO5YB7ZMH52G), @OrderTopology (spNO5YB7ZMH52G) _ o.toPreorder := propLogicFWGDZMGCRJBD (CompactSpace ((ℕ → Bool) × (ℕ))) (CompactSpace (Set.Ico (0 : ℝ) 1)) (∃ o : LinearOrder (spNO5YB7ZMH52G), @OrderTopology (spNO5YB7ZMH52G) _ o.toPreorder) (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) Shared00.factZRAYCV5DZFYL Shared00.factOJFNUMPB23DV Shared00.factUDBW52A4RULK Shared00.fact3G5X7SHKJ2SD h1146
    exact h1145
private theorem factRYVFQUYTAJCP : TopologyByExample.EmbeddableInRealLine (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factCZ72Q7INLM26 Shared00.factXMNFJXYFVZZM («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem fact3KAGRWYW7W4K : TopologyByExample.DimAtMostOneSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factKJRK375G3GW4 Shared00.fact2DBZUBWZTTWJ («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factN6M42KYK5Z2U : TopologyByExample.FiniteDimensionalSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factBAW2HY7PURIN Shared00.factOLUPXXK5LMIY («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factYTHPHV72NIJH : TopologyByExample.CountableDimensionalSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLWWZ5N7IBWEL Shared00.factKWLNQWTXZMUU («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factQAFXPVK67U6J : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact2N6RJ44S452P Shared00.factDOMPOONA24JR («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factCVTZXVUGV2GS : TopologicalSpace.IsCompletelyMetrizableSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factREV4H6YGSS2R Shared00.factDHIEE6Z24UTN («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factPLLONRELF7YK : TopologicalSpace.SeparableSpace (spNO5YB7ZMH52G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factLQTRWRZX3WAM Shared00.factCXCBKLNCSJU5 («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := ((ℕ → Bool) × (ℕ))))
private theorem factM4EPKZYCGQXJ : ¬(PreconnectedSpace (spVS2K3IEKOT7N)) :=
  have _h1162 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1163 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factBA4PBHIRZBFY : ¬(TopologyByExample.PathPreconnectedSpace (spVS2K3IEKOT7N)) :=
  have _h1166 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1167 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact3MEDLGIOQQ3O : ¬(LocallyConnectedSpace (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factT6FT3XZZWY6G : ¬(TopologyByExample.BiconnectedSpace (spVS2K3IEKOT7N)) :=
  propLogicHSOW4744KAQM _ _ factM4EPKZYCGQXJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVS2K3IEKOT7N)))
private theorem factKWPVN4H4PBEP : T1Space (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPXTVBANMYLSS Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factV7XEXSAN5FEY : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5FE27C2HDAY3 («conditional_rule.sum-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factDPKAY23YVYB4 : ¬(TopologyByExample.HasDispersionPoint (spVS2K3IEKOT7N)) :=
  propLogicNXLAYIACK4BU _ _ _ factKWPVN4H4PBEP factV7XEXSAN5FEY (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spVS2K3IEKOT7N)))
private theorem factV3LASLSLSXM4 : ¬(TotallyDisconnectedSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factC5YUUAMOYNAQ («conditional_rule.sum-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factD4QYSEMWXZT5 : ¬(TotallySeparatedSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMDCVDWSWHDWX («conditional_rule.sum-totally-separated» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factK2WEFV5BM4XZ : ¬(ZeroDimensionalSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact2UPJVHSH2MDN («conditional_rule.sum-zero-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact2UVU4C5XM6SY : ¬(TopologyByExample.ScatteredSpace (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factTFCGCWYTKU73 : ¬(DiscreteTopology (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factKJNGGS2IMAXM : ¬(TopologyByExample.PunctiformSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factI2UAASIIP3MN («conditional_rule.sum-punctiform» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factNU3WG3CVHSMY : TopologyByExample.HasCountableDispersionSet (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXJ2SWJVUYCIL Shared00.factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factLJKWQFPPDY6V : ¬(ContractibleSpace (spVS2K3IEKOT7N)) :=
  propLogicHSOW4744KAQM _ _ factBA4PBHIRZBFY (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spVS2K3IEKOT7N)))
private theorem fact5O7A3RJLH5AR : ¬(TopologyByExample.FixedPointProperty (spVS2K3IEKOT7N)) :=
  propLogicBTI3WTX5LYSO _ _ factM4EPKZYCGQXJ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spVS2K3IEKOT7N)))
private theorem fact3JEL6EKATGG4 : ¬(CompactSpace (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factCWY4L3L6UCNM : ¬(LocallyCompactSpace (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact5E23GFROEL6S : ¬(SigmaCompactSpace (spVS2K3IEKOT7N)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factGB5KRYPHPMWT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVS2K3IEKOT7N)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factTUP2ARYO5GNJ («conditional_rule.sum-nowhere-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact7HNXIM2EIM5H : ¬(TopologyByExample.HasIsolatedPoint (spVS2K3IEKOT7N)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared00.factB2OSXMXX27C5 Shared00.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact7GVH4KNKKL6D : ¬(TopologyByExample.HomogeneousSpace (spVS2K3IEKOT7N)) :=
  have _h1208 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  have _h1209 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicWRSDH7H7KJWP _ _ _ Shared00.factL3SHIYNEOITV Shared00.factVKESGRVJNIVL («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact6M5LRJGSWWUJ : ¬(TopologyByExample.BihomogeneousSpace (spVS2K3IEKOT7N)) :=
  propLogicHSOW4744KAQM _ _ fact7GVH4KNKKL6D (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVS2K3IEKOT7N)))
private theorem factMTOZS7CIYTIA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVS2K3IEKOT7N)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ Shared00.factLQTRWRZX3WAM Shared00.factS3AVZIU5ZFIB Shared00.factQAQGCL5UB5RH Shared00.factGDJQ7ZHE2WSR Shared00.factZOWNJIZNXCIA («conditional_rule.sum-lc-nlc-symmetry» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact6MZ63FTV47YQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVS2K3IEKOT7N)) :=
  propLogicHSOW4744KAQM _ _ fact6M5LRJGSWWUJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVS2K3IEKOT7N)))
private theorem fact7PEN2R6TPETN : ¬(TopologyByExample.RigidSpace (spVS2K3IEKOT7N)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQB7WEW7FL3EZ : ∃ o : LinearOrder (spVS2K3IEKOT7N), @OrderTopology (spVS2K3IEKOT7N) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1220 : (((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (spVS2K3IEKOT7N), @OrderTopology (spVS2K3IEKOT7N) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := Set.Ico (0 : ℝ) 1
      let Y : Type _ := ℕ → ℕ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (CompactSpace (Set.Ico (0 : ℝ) 1)) ∨ (CompactSpace (ℕ → ℕ)) ∨ (∃ o : LinearOrder (spVS2K3IEKOT7N), @OrderTopology (spVS2K3IEKOT7N) _ o.toPreorder)))
    have h1219 : ∃ o : LinearOrder (spVS2K3IEKOT7N), @OrderTopology (spVS2K3IEKOT7N) _ o.toPreorder := propLogicPTTU2I53UH2J (CompactSpace (Set.Ico (0 : ℝ) 1)) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (spVS2K3IEKOT7N), @OrderTopology (spVS2K3IEKOT7N) _ o.toPreorder) (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) Shared00.factZRAYCV5DZFYL Shared00.factZCGJ5KHQKX53 Shared00.factUDBW52A4RULK Shared00.factBA33FGCTH5EN h1220
    exact h1219
private theorem factK2IM53X4N7TD : TopologyByExample.EmbeddableInRealLine (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factCZ72Q7INLM26 Shared00.factI6J5PHW6NQ4D («conditional_rule.sum-embeddable-in-real-line» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact5NQGWMYVMNEW : TopologyByExample.DimAtMostOneSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKJRK375G3GW4 Shared00.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact4K7STNGZJZ3F : TopologyByExample.FiniteDimensionalSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factBAW2HY7PURIN Shared00.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factHSDYHOZXKNQI : TopologyByExample.CountableDimensionalSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLWWZ5N7IBWEL Shared00.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factZT6WXRWKYF4Z : TopologyByExample.WeaklyInfiniteDimensionalSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2N6RJ44S452P Shared00.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem fact5OHCSKAU32KP : TopologicalSpace.IsCompletelyMetrizableSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factREV4H6YGSS2R Shared00.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factWZMCG2ASNPJG : TopologicalSpace.SeparableSpace (spVS2K3IEKOT7N) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLQTRWRZX3WAM Shared00.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (Set.Ico (0 : ℝ) 1)) (Y := (ℕ → ℕ)))
private theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact24K3UFERBLMS : ¬(PreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1238 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1239 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factU43GAX5HT2PZ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact7SIMYLZ75VH3 («conditional_rule.countable-power-path-connected» (X := (Bool)))
private theorem factHIN2ZQYAQFCO : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1244 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1245 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factLAU3OP6BE3OU : ¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1248 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1249 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factEEBQX33CKPRJ : ¬(TopologyByExample.BiconnectedSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.fact6GFQAZL5XJ4F («conditional_rule.countable-power-biconnected» (X := (Bool)))
private theorem fact6XKMQFYTX47P : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1254 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1255 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factFLRVMLW33VNH : ¬(TopologyByExample.HasDispersionPoint (ℕ → Bool)) :=
  propLogicIBBLHP4BUOTA _ _ _ Shared00.factLEUEWRP47GMS («conditional_rule.countable-power-has-dispersion-point» (X := (Bool)))
private theorem factOPN6IXOB4KSZ : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle))) :=
  propLogicAQEP42RROULG _ _ _ factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factCPLOEEASQLR6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1262 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1263 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact4FPOVU2CXCY5 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1266 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1267 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factNE23Q4ONYD7H : ¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle))) :=
  have _h1270 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1271 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factLYMDALMCHRYV : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle))) :=
  have _h1274 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1275 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factWDT7DWQBGRX3 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle))) :=
  have _h1278 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1279 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factSBJ4Q4VBJGW3 : ¬(DiscreteTopology ((ℕ → Bool) × (Circle))) :=
  have _h1282 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact6RPJ2WFEY2QT : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle))) :=
  have _h1285 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1286 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factBUZYVVLHTDFX : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle))) :=
  propLogicHFT7VIK6DIKV _ _ _ Shared00.factI4CIH7HY653J Shared00.factSBM5QDAJRNIY («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factF6K452PFFS6X : ¬(ContractibleSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factQVOHYBF2FZE6 («conditional_rule.countable-power-contractible» (X := (Bool)))
private theorem factO3MNGCPMZYWF : ¬(ContractibleSpace ((ℕ → Bool) × (Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact5ITE72PPFH2G : ¬(TopologyByExample.FixedPointProperty (ℕ → Bool)) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ Shared00.fact6UGMLAWJWQMX («conditional_rule.countable-power-polish-clauses» (X := (Bool)))
private theorem factQVZLHCIIVFON : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle))) :=
  propLogicAQEP42RROULG _ _ _ fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact57XF4PFDP6MJ : CompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factAS4DTTNQZ24T : LocallyCompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factTTOL2UZI6OBG Shared00.factK6TBV6VPJPSI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factPST6QRGHZGCF : SigmaCompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factH2QKYGLQH4PR Shared00.factTEVRI4M5X6D6 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factYDV2U2UN2NZT : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.fact3AJ6HM64QSIP Shared00.factK6VRVHNZ5WVX («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factAWAD4DGPXH5W : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factDRZO5DRKR3WW : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZ4LIDUUYOPXW Shared00.fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factJJDDGIYBJJG7 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem factMSWEGO4TOT2V : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factJJDDGIYBJJG7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact2USS53HAVY6A : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factMSWEGO4TOT2V Shared00.factO3ML7JGPAGWD (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factMPZTO6MXP6PY : T2Space ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factASXYIJ42QRS6 : SecondCountableTopology ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factZMIH2WLE7WN7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact4O67DZSQKDSK : RegularSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factXV67EOTIOSKM Shared00.factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factDVWX535IMQZN : BaireSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factF3TXXHE7LFMZ (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem factMXVWA6YAETVL : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared00.factF4RIIKJRLRUL (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (Circle)))
private theorem factHWNVSMV2DO66 : BaireSpace ((ℕ → Bool) × (Circle)) :=
  have _h1326 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1327 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicG2J6RBBCFYJZ _ _ _ _ _ _ _ factDVWX535IMQZN Shared00.factK6TBV6VPJPSI factMXVWA6YAETVL («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factROKOWJ2YO4EQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factMPZTO6MXP6PY factASXYIJ42QRS6 factDRZO5DRKR3WW fact4O67DZSQKDSK factHWNVSMV2DO66 fact6RPJ2WFEY2QT factLAU3OP6BE3OU (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → Bool) × (Circle))) (h7 := h7))
private theorem factL2JH5C5V5BA5 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJJDDGIYBJJG7 Shared00.factUGFSLWTW37TR (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact6G4LI3S2ZGD4 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle))) :=
  have _h1333 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1334 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factPCWBMY7F7JJP : ¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle)), @OrderTopology ((ℕ → Bool) × (Circle)) _ o.toPreorder) :=
  have _h1337 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1338 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factLKTRA3WQGRQ2 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle))) :=
  have _h1341 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1342 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact34FNPVYI4EDS («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factDVZ2R7HPPON4 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle)) :=
  propLogicQESWQQTIZVGB _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factGEQMZFXENIYF Shared00.factZDGZINGKFVX6 Shared00.fact4GQDWPDDYQYM («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factK26AJAUICNSW : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogicVK7VGPMDJUC4 _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factGEQMZFXENIYF Shared00.factZDGZINGKFVX6 Shared00.fact7LX3FDBDA6J2 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factXKYNEU7L3AMH : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZDS34OKY6BV2 Shared00.factFSQKY2ONKWHO (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factNJ2ZXZQ5QD6G : TopologyByExample.CountablyParacompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact3PQXF2TLSPZ4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle)))
private theorem factZZMKAIJTYJLO : NormalSpace ((ℕ → Bool) × (Circle)) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared00.factD66FVHDWD7OV Shared00.factXV67EOTIOSKM Shared00.factBT7MKTLRPNFQ Shared00.factQ6GHHWLBBBGU factNJ2ZXZQ5QD6G («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factGIWSER2EO4QI : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle)) :=
  propLogicIRMZMUXRMMDI _ _ _ factZZMKAIJTYJLO factK26AJAUICNSW (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (Circle))))
private theorem factKJ7NU2Q6RXWD : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factKXM4P5V2OUKI (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factZ5IR5Q3YJ3LY : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factK6ZP6FDQYJS2 Shared00.factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (Circle)))
-- 1000000000000000000000000000000: product(bucket-handle, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)))) := ⟨factXZ7M7I4NBKKE, factHTO2PYCM33A7, factVEQCZX6W2JQ6, factFBQWGSSLICON, factAAI55YWRPNQ5, factLKBUYA3Y6G6X, factXQ6IFI2TPKG4, factHLEMNIKM5R32, factKSUOSTAMJIVK, fact5EXQRK6DZHSO, fact5A7AQJSUQ3V7, fact7FGEJA224CFD, factDKXITUVEAVIY, factYSDWHLRIBHT4, factAAIEAG4725RE, factCHVCZJG7KAI4, factWM4YWK52VBYV, factW5DV5KRXIP52, factOO6SGDLTXT3R, factOXEZQOMPOYKA, factPO2GG6QACEJI, factRJ5GRETITGKZ, factJYBHDORCPVTJ, factUM35CC5YQ5OQ, fact2P4HYK5CDYFS, factWMAQJTVDL2CL, factBVACUJPHJR3K, factGLYGSYZY2HEM, factYD4X7XTSK4AV, fact254GRESYBGKG, factHSFAAFVDVCXO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true factXZ7M7I4NBKKE) (dec_false factHTO2PYCM33A7) (dec_false factVEQCZX6W2JQ6) (dec_false factFBQWGSSLICON) (dec_false factAAI55YWRPNQ5) (dec_false factLKBUYA3Y6G6X) (dec_false factXQ6IFI2TPKG4) (dec_false factHLEMNIKM5R32) (dec_false factKSUOSTAMJIVK) (dec_false fact5EXQRK6DZHSO) (dec_false fact5A7AQJSUQ3V7) (dec_false fact7FGEJA224CFD) (dec_false factDKXITUVEAVIY) (dec_false factYSDWHLRIBHT4) (dec_false factAAIEAG4725RE) (dec_false factCHVCZJG7KAI4) (dec_false factWM4YWK52VBYV) (dec_false factW5DV5KRXIP52) (dec_false factOO6SGDLTXT3R) (dec_false factOXEZQOMPOYKA) (dec_false factPO2GG6QACEJI) (dec_false factRJ5GRETITGKZ) (dec_false factJYBHDORCPVTJ) (dec_false factUM35CC5YQ5OQ) (dec_false fact2P4HYK5CDYFS) (dec_false factWMAQJTVDL2CL) (dec_false factBVACUJPHJR3K) (dec_false factGLYGSYZY2HEM) (dec_false factYD4X7XTSK4AV) (dec_false fact254GRESYBGKG) (dec_false factHSFAAFVDVCXO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨factZQBY5MM5O7RW, factDRLWXQ657HZA⟩, realises1⟩
-- 0000010000010000000100000000000: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), product(complete-erdos-dispersion-space, product(baire-space, rsw-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))))) := ⟨fact44M32XKUC2QN, factSXTHQS53TSMC, factN6PBC4WZO6KC, factPYRZRB52QUZM, factW23MMMWPUW4L, factF6KKBGEFZD4Q, fact3BAMUTUU242T, factBQZ27F3NM463, fact4VCBSGBKCQL7, fact23OTPSYCYMYP, factHJBXUONDLWWD, factABWBZAKAZ27G, factA64J7BD5WCIK, factKKC2NERAGLDF, factACJ2MDNOAQY5, factJDFBEH3VN7RK, factM6ZD2VJKC466, fact4WDC4LMQHZZK, factW4LNTYFGFJDO, factUSYF4QKEFRWK, factCSGJ3XFQVI56, factK5HDWFV73AOX, factB4WHIWSQG5OL, factPBDIHIKP3XNB, factZNXN6V6MSUTW, factVMBNAVMM45CT, fact5U6HM3IOE5WJ, factRN772WQBX44Z, factK2FDTMF45523, factWDXJOBFO7YWQ, factMWZU42L55AN2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))) = (fun i ↦ (526368 : Nat).testBit i.val) :=
  Core.mk_realises 526368 (dec_false fact44M32XKUC2QN) (dec_false factSXTHQS53TSMC) (dec_false factN6PBC4WZO6KC) (dec_false factPYRZRB52QUZM) (dec_false factW23MMMWPUW4L) (dec_true factF6KKBGEFZD4Q) (dec_false fact3BAMUTUU242T) (dec_false factBQZ27F3NM463) (dec_false fact4VCBSGBKCQL7) (dec_false fact23OTPSYCYMYP) (dec_false factHJBXUONDLWWD) (dec_true factABWBZAKAZ27G) (dec_false factA64J7BD5WCIK) (dec_false factKKC2NERAGLDF) (dec_false factACJ2MDNOAQY5) (dec_false factJDFBEH3VN7RK) (dec_false factM6ZD2VJKC466) (dec_false fact4WDC4LMQHZZK) (dec_false factW4LNTYFGFJDO) (dec_true factUSYF4QKEFRWK) (dec_false factCSGJ3XFQVI56) (dec_false factK5HDWFV73AOX) (dec_false factB4WHIWSQG5OL) (dec_false factPBDIHIKP3XNB) (dec_false factZNXN6V6MSUTW) (dec_false factVMBNAVMM45CT) (dec_false fact5U6HM3IOE5WJ) (dec_false factRN772WQBX44Z) (dec_false factK2FDTMF45523) (dec_false factWDXJOBFO7YWQ) (dec_false factMWZU42L55AN2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526368 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ ((TopologyByExample.CompleteErdosInfinity) × ((ℕ → ℕ) × (TopologyByExample.RSWSpace)))), inferInstance, ⟨factPK57FJAPCYXU, fact5GMRYPLZKOT3⟩, realises26⟩
-- 0000000000000000110100000000000: sum(sum(cantor-set, discrete-naturals), hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨factSPRMLZS3T5VW, factKVQDCQNPCSFN, factOXRTSNWWYXCT, factXBDMOALBQ3H3, factEJZ5KT3HKEK4, factP6I5EUADML6J, factMKM3NEXE4QX7, factWYU7XOVPH5CP, factE7NTNHTWSES2, factNZFZCYNZ3R2H, fact7K22JNSK6VAT, factNTOMUPRL25YH, factO5QKHCNRDY3Z, factSWZ2TFVCBPNC, factQYAL6QBZDRSQ, factB7ZJEQKGFY6S, factSTV5M6AG62VJ, fact2C3BHHDURHSM, factGWQRNWMS3PB3, factCLX3P5N3FWUD, factBQRZKY43XMH6, factYESFGRD7KBGG, fact7IDRR57LBNTE, factUJOYNXTRQS3T, fact2MTQKILC4TJ4, factQX6SFVV5HTE7, factONPEVYVB6DCA, factKFNYDF74SJ46, factZSGCUJ4DO7YC, fact2J2AFHC2SAIT, fact6G3KYC3PG4AY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720896 : Nat).testBit i.val) :=
  Core.mk_realises 720896 (dec_false factSPRMLZS3T5VW) (dec_false factKVQDCQNPCSFN) (dec_false factOXRTSNWWYXCT) (dec_false factXBDMOALBQ3H3) (dec_false factEJZ5KT3HKEK4) (dec_false factP6I5EUADML6J) (dec_false factMKM3NEXE4QX7) (dec_false factWYU7XOVPH5CP) (dec_false factE7NTNHTWSES2) (dec_false factNZFZCYNZ3R2H) (dec_false fact7K22JNSK6VAT) (dec_false factNTOMUPRL25YH) (dec_false factO5QKHCNRDY3Z) (dec_false factSWZ2TFVCBPNC) (dec_false factQYAL6QBZDRSQ) (dec_false factB7ZJEQKGFY6S) (dec_true factSTV5M6AG62VJ) (dec_true fact2C3BHHDURHSM) (dec_false factGWQRNWMS3PB3) (dec_true factCLX3P5N3FWUD) (dec_false factBQRZKY43XMH6) (dec_false factYESFGRD7KBGG) (dec_false fact7IDRR57LBNTE) (dec_false factUJOYNXTRQS3T) (dec_false fact2MTQKILC4TJ4) (dec_false factQX6SFVV5HTE7) (dec_false factONPEVYVB6DCA) (dec_false factKFNYDF74SJ46) (dec_false factZSGCUJ4DO7YC) (dec_false fact2J2AFHC2SAIT) (dec_false fact6G3KYC3PG4AY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720896 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (ℕ)) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factG3GKNPE3BEGV, factDPNX6UHGBKBQ⟩, realises31⟩
-- 0010000000000000110100000000000: sum(discrete-naturals, hilbert-cube-with-tail)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(PreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), @OrderTopology ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)))) := ⟨factPWZPCKRLDPAH, factHLHRASZPTZG3, factAKL234BWFFO5, factDBWTWQULZY2Q, factFXGEP4U7AZ3B, factZ32EW63FOH4I, factYGIHSOS6C42V, factBURBAFQRZMER, fact552MZ6A2NWLD, factFKJD5ACOYFMW, factXS2PD47COUFO, factKPHGPLAXGKCI, factZVHTOHMORHV4, factGRU3YQLP7HKH, factAIK6RXMYSP3M, fact7CCOW2ZMRHSW, factRVEPSOWLSLNJ, factXO5C7V6PCVDG, fact2CKAABCZ3XFK, factCZNIPDPYCUEA, fact3HZNTA46VCA5, fact7BPWOOLCUE32, factG7SON5ULHP6X, factQTLWONOSOQIL, factEDZZ3M7JRQK3, fact5AE4JWWHXY6W, fact7V4GBEGZFEMS, factFNKOSSUSSJXU, fact4OIF23C46OSW, factYGRA7JNH4P45, factVSPD3TXQJLF4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)) = (fun i ↦ (720900 : Nat).testBit i.val) :=
  Core.mk_realises 720900 (dec_false factPWZPCKRLDPAH) (dec_false factHLHRASZPTZG3) (dec_true factAKL234BWFFO5) (dec_false factDBWTWQULZY2Q) (dec_false factFXGEP4U7AZ3B) (dec_false factZ32EW63FOH4I) (dec_false factYGIHSOS6C42V) (dec_false factBURBAFQRZMER) (dec_false fact552MZ6A2NWLD) (dec_false factFKJD5ACOYFMW) (dec_false factXS2PD47COUFO) (dec_false factKPHGPLAXGKCI) (dec_false factZVHTOHMORHV4) (dec_false factGRU3YQLP7HKH) (dec_false factAIK6RXMYSP3M) (dec_false fact7CCOW2ZMRHSW) (dec_true factRVEPSOWLSLNJ) (dec_true factXO5C7V6PCVDG) (dec_false fact2CKAABCZ3XFK) (dec_true factCZNIPDPYCUEA) (dec_false fact3HZNTA46VCA5) (dec_false fact7BPWOOLCUE32) (dec_false factG7SON5ULHP6X) (dec_false factQTLWONOSOQIL) (dec_false factEDZZ3M7JRQK3) (dec_false fact5AE4JWWHXY6W) (dec_false fact7V4GBEGZFEMS) (dec_false factFNKOSSUSSJXU) (dec_false fact4OIF23C46OSW) (dec_false factYGRA7JNH4P45) (dec_false factVSPD3TXQJLF4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720900 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (TopologyByExample.HilbertCubeWithTail)), inferInstance, ⟨factQ5ZFKTUHGMGQ, fact7L7CYKDRWKJH⟩, realises32⟩
-- 0000000000000000110100000000001: sum(sum(one-point-compactification(discrete-naturals), discrete-naturals), pol-compactum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(PreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(LocallyConnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallyDisconnectedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TotallySeparatedSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.ScatteredSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(DiscreteTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.PunctiformSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(ContractibleSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FixedPointProperty (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(CompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (LocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (SigmaCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.HasIsolatedPoint (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) ∧ (¬(TopologyByExample.HomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.RigidSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(∃ o : LinearOrder (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), @OrderTopology (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum))) := ⟨factEKX7N5VCO335, factLQ3L3E6E3Z7S, factARPDJOO3RTL6, factP5G2MSKXQBFW, factFPESL5Z6J6AX, factBKFXWSKTBW2K, fact3EUPTCT7ILJ7, fact3OC3N7CMBXPQ, factRMB2PZFRVJ77, fact5ACCGDYCIG2W, factA2CHBSAONUA4, factQORBH5YWWPMW, factQV4S4HMIUKS2, fact2Y66MCOXZPHS, factMFTTMFY5W3BD, factCIG5UMF5DHX5, factOKIQ3ADTSXQZ, factGXUWKKFU2YKL, factJTKNPVDFNWLE, fact3M2NLP7CEKGI, factZKYFJCDDDHEZ, fact6YTNKXYNESQS, factLRR67AOZRQDW, factVUI6V3RJXADN, factRLR4UBKHF2VD, factC6NETUFIVHWG, factJAFWLLWQXHOZ, fact6OQTESD4SBNE, fact7ZGP7UOWDHV7, factNVTVY3QSDCJG, factSMUECT7CSRYR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)) = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  Core.mk_realises 1074462720 (dec_false factEKX7N5VCO335) (dec_false factLQ3L3E6E3Z7S) (dec_false factARPDJOO3RTL6) (dec_false factP5G2MSKXQBFW) (dec_false factFPESL5Z6J6AX) (dec_false factBKFXWSKTBW2K) (dec_false fact3EUPTCT7ILJ7) (dec_false fact3OC3N7CMBXPQ) (dec_false factRMB2PZFRVJ77) (dec_false fact5ACCGDYCIG2W) (dec_false factA2CHBSAONUA4) (dec_false factQORBH5YWWPMW) (dec_false factQV4S4HMIUKS2) (dec_false fact2Y66MCOXZPHS) (dec_false factMFTTMFY5W3BD) (dec_false factCIG5UMF5DHX5) (dec_true factOKIQ3ADTSXQZ) (dec_true factGXUWKKFU2YKL) (dec_false factJTKNPVDFNWLE) (dec_true fact3M2NLP7CEKGI) (dec_false factZKYFJCDDDHEZ) (dec_false fact6YTNKXYNESQS) (dec_false factLRR67AOZRQDW) (dec_false factVUI6V3RJXADN) (dec_false factRLR4UBKHF2VD) (dec_false factC6NETUFIVHWG) (dec_false factJAFWLLWQXHOZ) (dec_false fact6OQTESD4SBNE) (dec_false fact7ZGP7UOWDHV7) (dec_false factNVTVY3QSDCJG) (dec_true factSMUECT7CSRYR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074462720 : Nat).testBit i.val) :=
  ⟨(((OnePoint (ℕ)) ⊕ (ℕ)) ⊕ (TopologyByExample.PolCompactum)), inferInstance, ⟨fact5R24KS7KALFD, factYNRWV47XJ3XZ⟩, realises55⟩
-- 0000000000000001110100000000001: pol-compactum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(PreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(LocallyConnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.PolCompactum)) ∧ (¬(TotallySeparatedSpace TopologyByExample.PolCompactum)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.PolCompactum)) ∧ (¬(DiscreteTopology TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum)) ∧ (¬(ContractibleSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.PolCompactum)) ∧ (CompactSpace TopologyByExample.PolCompactum) ∧ (LocallyCompactSpace TopologyByExample.PolCompactum) ∧ (SigmaCompactSpace TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum)) ∧ (¬(∃ o : LinearOrder TopologyByExample.PolCompactum, @OrderTopology TopologyByExample.PolCompactum _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum) := ⟨factDOTHG5VBNHIB, factJGJ6ATJSFL23, factUCRNGU5DXUWZ, factZYL4SQFK3BMG, factODOQMINI4BZO, Shared00.factZJBUYAWTVIBK, Shared00.factRESIXR65P2D2, Shared00.factVV5O7OU7YGPM, Shared00.factJDPTCZM55HJP, factSJARJPTH7WCX, factUUEXKHT2H5CR, Shared00.factRPQ7FWOVLF42, Shared00.factRLQS6PYD5Z4V, factHWR75XTRHLBD, factK6GMDBEEA27W, Shared00.factIH2OYEQ7YH26, Shared00.factR6X52LRHDNYG, Shared00.fact27D7NZUX6UPF, Shared00.factQZRDTDLL4V54, Shared00.fact4PN5RI3NJKO3, factJP7LY356GHJB, factPQRRIJBYJWYD, Shared00.factSJG4UJBHQ2KT, factNDSQAXMSKZHN, fact4ZX742SLMHCW, fact6XW4UKKJFLEA, Shared00.fact5FT6GXFQN4VJ, Shared00.factON2BFSPBVTW4, Shared00.factF3KHRFMHUKSZ, Shared00.factDUASD6BEM7PB, Shared00.factGLC65P4EQPDW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.PolCompactum) = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  Core.mk_realises 1074495488 (dec_false factDOTHG5VBNHIB) (dec_false factJGJ6ATJSFL23) (dec_false factUCRNGU5DXUWZ) (dec_false factZYL4SQFK3BMG) (dec_false factODOQMINI4BZO) (dec_false Shared00.factZJBUYAWTVIBK) (dec_false Shared00.factRESIXR65P2D2) (dec_false Shared00.factVV5O7OU7YGPM) (dec_false Shared00.factJDPTCZM55HJP) (dec_false factSJARJPTH7WCX) (dec_false factUUEXKHT2H5CR) (dec_false Shared00.factRPQ7FWOVLF42) (dec_false Shared00.factRLQS6PYD5Z4V) (dec_false factHWR75XTRHLBD) (dec_false factK6GMDBEEA27W) (dec_true Shared00.factIH2OYEQ7YH26) (dec_true Shared00.factR6X52LRHDNYG) (dec_true Shared00.fact27D7NZUX6UPF) (dec_false Shared00.factQZRDTDLL4V54) (dec_true Shared00.fact4PN5RI3NJKO3) (dec_false factJP7LY356GHJB) (dec_false factPQRRIJBYJWYD) (dec_false Shared00.factSJG4UJBHQ2KT) (dec_false factNDSQAXMSKZHN) (dec_false fact4ZX742SLMHCW) (dec_false fact6XW4UKKJFLEA) (dec_false Shared00.fact5FT6GXFQN4VJ) (dec_false Shared00.factON2BFSPBVTW4) (dec_false Shared00.factF3KHRFMHUKSZ) (dec_false Shared00.factDUASD6BEM7PB) (dec_true Shared00.factGLC65P4EQPDW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1074495488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolCompactum), inferInstance, ⟨Shared00.factYBRF6IE54DFL, Shared00.factRXMC6EX56D6H⟩, realises56⟩
-- 0000010000011000000000000001111: sum(cantor-set, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity))) := ⟨fact7VDTZOEEZIW6, fact7S6YRI2XGJF2, factHGOFQ3SMJDTK, factWIBPLGBQ27JR, factRLQGHYQ56GXK, fact5B54BAEDYN3M, factMNEEDCVCQWL2, fact6W4JKKDEF4RC, factO7F6C5DLPTVK, factNR55KNGUGWX7, factPX5SG2376MYG, factWYXDI5H6XPTS, fact4KIQ5JDKXSNR, fact427H7T5FCK4M, factFU64LTCW2QNU, factVYV4VEWR7RA4, factBV3ODZBT7QOQ, factJ45X3OQBQSFM, fact5KNVGPZICB4E, factFY7ZR5ZJ5BLI, fact7AU3VINFYXIR, factBMWMDZN5CBEO, factDTL5ITLWELFS, factNQGRLAM6CPT6, fact566FNWQ6HBH4, factJBO5QF4THHSQ, factK3GZAXNOR7LD, fact4UZ3JM7QAYMG, factLSRTMDD4WJAT, factQ2U426D2ONHA, factBQJUN2IDFROR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  Core.mk_realises 2013272096 (dec_false fact7VDTZOEEZIW6) (dec_false fact7S6YRI2XGJF2) (dec_false factHGOFQ3SMJDTK) (dec_false factWIBPLGBQ27JR) (dec_false factRLQGHYQ56GXK) (dec_true fact5B54BAEDYN3M) (dec_false factMNEEDCVCQWL2) (dec_false fact6W4JKKDEF4RC) (dec_false factO7F6C5DLPTVK) (dec_false factNR55KNGUGWX7) (dec_false factPX5SG2376MYG) (dec_true factWYXDI5H6XPTS) (dec_true fact4KIQ5JDKXSNR) (dec_false fact427H7T5FCK4M) (dec_false factFU64LTCW2QNU) (dec_false factVYV4VEWR7RA4) (dec_false factBV3ODZBT7QOQ) (dec_false factJ45X3OQBQSFM) (dec_false fact5KNVGPZICB4E) (dec_false factFY7ZR5ZJ5BLI) (dec_false fact7AU3VINFYXIR) (dec_false factBMWMDZN5CBEO) (dec_false factDTL5ITLWELFS) (dec_false factNQGRLAM6CPT6) (dec_false fact566FNWQ6HBH4) (dec_false factJBO5QF4THHSQ) (dec_false factK3GZAXNOR7LD) (dec_true fact4UZ3JM7QAYMG) (dec_true factLSRTMDD4WJAT) (dec_true factQ2U426D2ONHA) (dec_true factBQJUN2IDFROR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013272096 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨factFA3SOI6GKT5A, factFITBOMLX3OLA⟩, realises105⟩
-- 0000000000000000110000000001111: sum(bucket-handle, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ContractibleSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨factPSR3RTYIWXLG, factRIFBP7IEHUG4, factXONP22BTLMZM, fact5QOQ3S4PKTOI, factALI5Z3MDFJQ2, factUXJBTSUFF32M, factOPRDNZAOCEYD, factDRGRPG2NWZRI, fact3DPF4RPK2S5H, factP6QCX2XFTKRN, factUJ35XR7CTVJQ, factRZT7YJIGS4FM, factBUGPJOI5ZGSD, fact2B66L4R4GEW6, factC55VIZMWMR5W, factN3GZBXUEKCRQ, factZWU4E74YOWUS, factOX5OM4TS5IX7, factDPDGOYHTYIPO, fact24YUAOXST6IZ, factCKDQJJIFIIUR, factNOKP4WBDUIME, factDIJP42BEKRMB, factN4A62BEO555K, factJOIPTCVJUYXS, factI5RH2TLDE4C6, factX4ABCAZ6CYKP, factOEKO5DUAVO22, fact27C3OOQDE7CI, factRNNSUAV2VQLP, factUXPJLETGMPR4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  Core.mk_realises 2013462528 (dec_false factPSR3RTYIWXLG) (dec_false factRIFBP7IEHUG4) (dec_false factXONP22BTLMZM) (dec_false fact5QOQ3S4PKTOI) (dec_false factALI5Z3MDFJQ2) (dec_false factUXJBTSUFF32M) (dec_false factOPRDNZAOCEYD) (dec_false factDRGRPG2NWZRI) (dec_false fact3DPF4RPK2S5H) (dec_false factP6QCX2XFTKRN) (dec_false factUJ35XR7CTVJQ) (dec_false factRZT7YJIGS4FM) (dec_false factBUGPJOI5ZGSD) (dec_false fact2B66L4R4GEW6) (dec_false factC55VIZMWMR5W) (dec_false factN3GZBXUEKCRQ) (dec_true factZWU4E74YOWUS) (dec_true factOX5OM4TS5IX7) (dec_false factDPDGOYHTYIPO) (dec_false fact24YUAOXST6IZ) (dec_false factCKDQJJIFIIUR) (dec_false factNOKP4WBDUIME) (dec_false factDIJP42BEKRMB) (dec_false factN4A62BEO555K) (dec_false factJOIPTCVJUYXS) (dec_false factI5RH2TLDE4C6) (dec_false factX4ABCAZ6CYKP) (dec_true factOEKO5DUAVO22) (dec_true fact27C3OOQDE7CI) (dec_true factRNNSUAV2VQLP) (dec_true factUXPJLETGMPR4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨factZMU3MD3LGSAK, factEZYOEBPGOC3T⟩, realises111⟩
-- 1000000000000011110000000001111: bucket-handle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(DiscreteTopology TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space)) ∧ (¬(ContractibleSpace TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space) ∧ (CompactSpace TopologyByExample.BucketHandle.Space) ∧ (LocallyCompactSpace TopologyByExample.BucketHandle.Space) ∧ (SigmaCompactSpace TopologyByExample.BucketHandle.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BucketHandle.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.BucketHandle.Space) := ⟨factB455A4ID6JH2, factOWZNM2W7PFWC, fact6W2JIJCMZYKB, factGHSKPKTAIOE7, factVYY7GGPSFKVL, factIKAOX4UUVOP3, factAQISRF3RO52I, factNXTPVST2JB5V, factUKZ4ZSRKKNH4, factRX3DR46FZQPO, factP4SQVZXYNWGZ, factAE65FQKQEHRY, factZ6LQ47EQJG3A, factZGIYXAVRZMB4, fact4VM65YVNSZMI, factEBSWG6JQ4BLC, fact2ECQH6CTDNBW, factEWY3T7GQ4STE, factGGSZMAXKOTT7, factH5IHT5YW72P4, factP6VF7SKVYNK2, factG6GQ5BEOZ4NC, factHCHBSJV7XT5M, factQXNP6VCR2BIA, factCHX55HJ7VZJG, factRL274OXG3ED2, factTF4NDC6NDH26, factPZCWK3GN4RT2, factF55XE356RJCA, factAPRM2AQU3ILF, factI42P56WHVK77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow (TopologyByExample.BucketHandle.Space) = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  Core.mk_realises 2013511681 (dec_true factB455A4ID6JH2) (dec_false factOWZNM2W7PFWC) (dec_false fact6W2JIJCMZYKB) (dec_false factGHSKPKTAIOE7) (dec_false factVYY7GGPSFKVL) (dec_false factIKAOX4UUVOP3) (dec_false factAQISRF3RO52I) (dec_false factNXTPVST2JB5V) (dec_false factUKZ4ZSRKKNH4) (dec_false factRX3DR46FZQPO) (dec_false factP4SQVZXYNWGZ) (dec_false factAE65FQKQEHRY) (dec_false factZ6LQ47EQJG3A) (dec_false factZGIYXAVRZMB4) (dec_true fact4VM65YVNSZMI) (dec_true factEBSWG6JQ4BLC) (dec_true fact2ECQH6CTDNBW) (dec_true factEWY3T7GQ4STE) (dec_false factGGSZMAXKOTT7) (dec_false factH5IHT5YW72P4) (dec_false factP6VF7SKVYNK2) (dec_false factG6GQ5BEOZ4NC) (dec_false factHCHBSJV7XT5M) (dec_false factQXNP6VCR2BIA) (dec_false factCHX55HJ7VZJG) (dec_false factRL274OXG3ED2) (dec_false factTF4NDC6NDH26) (dec_true factPZCWK3GN4RT2) (dec_true factF55XE356RJCA) (dec_true factAPRM2AQU3ILF) (dec_true factI42P56WHVK77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013511681 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BucketHandle.Space), inferInstance, ⟨factVNONWCOBIG5R, factSPWEUUAAIKAH⟩, realises121⟩
-- 0000010000011000001000000001111: product(discrete-naturals, complete-erdos-dispersion-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(SigmaCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.CompleteErdosInfinity)), @OrderTopology ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.CompleteErdosInfinity)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.CompleteErdosInfinity))) := ⟨factIIVXJCILL4ON, factBFVA6IPGYDYU, factHC6HYFSKXETY, factORGLQPE7GUMA, factSELBYZUAA2AI, fact6GOB65I6L7KP, factBBZO544SY6EB, factDCUL6SSCMUST, factJZZ27HPVHBLJ, factQIOGUGHQ6IW3, factH5PAOHSWK43I, fact6WNVBZ7VYEZP, factFWSYTTYDH5NA, factD76PRQJ3EBU3, factY6AWITSMEK24, factB35R75ZP56EV, factRO6MGYXYVWQQ, fact7HAVU7DMVYCP, factJA2LNXVFLDA2, factTNOBF2GK2VLX, factPFQY6TZCG4SD, factWGL3GN5MGXAF, factTVAIA7WJGJD3, factGLBADOUK33VQ, factV62GDKX6JEPJ, factPICL4SZZGXFK, factOD6NMLI4M76L, factA2B76EFA2JDS, factDN2BRSGXL63H, fact6DMG7OGCMRE7, factFBTOTT6EFI7G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((ℕ) × (TopologyByExample.CompleteErdosInfinity)) = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  Core.mk_realises 2013534240 (dec_false factIIVXJCILL4ON) (dec_false factBFVA6IPGYDYU) (dec_false factHC6HYFSKXETY) (dec_false factORGLQPE7GUMA) (dec_false factSELBYZUAA2AI) (dec_true fact6GOB65I6L7KP) (dec_false factBBZO544SY6EB) (dec_false factDCUL6SSCMUST) (dec_false factJZZ27HPVHBLJ) (dec_false factQIOGUGHQ6IW3) (dec_false factH5PAOHSWK43I) (dec_true fact6WNVBZ7VYEZP) (dec_true factFWSYTTYDH5NA) (dec_false factD76PRQJ3EBU3) (dec_false factY6AWITSMEK24) (dec_false factB35R75ZP56EV) (dec_false factRO6MGYXYVWQQ) (dec_false fact7HAVU7DMVYCP) (dec_true factJA2LNXVFLDA2) (dec_false factTNOBF2GK2VLX) (dec_false factPFQY6TZCG4SD) (dec_false factWGL3GN5MGXAF) (dec_false factTVAIA7WJGJD3) (dec_false factGLBADOUK33VQ) (dec_false factV62GDKX6JEPJ) (dec_false factPICL4SZZGXFK) (dec_false factOD6NMLI4M76L) (dec_true factA2B76EFA2JDS) (dec_true factDN2BRSGXL63H) (dec_true fact6DMG7OGCMRE7) (dec_true factFBTOTT6EFI7G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013534240 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.CompleteErdosInfinity)), inferInstance, ⟨factQ2AOSR5JX4JP, factO2KNUTDPXE3N⟩, realises125⟩
-- 0000000000001000110100100001111: sum(sum(circle, cantor-set), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(PreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(CompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (SigmaCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), @OrderTopology (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ))) := ⟨factMHR2UYYT2CIT, factZHLVKGK657CB, fact2F5427TG7BZS, factJKOV5MTDRLPQ, factSTFR2OEYHDCQ, fact5BMLXHQLACSH, fact3Y4OPPCYXI3Q, factG52RCOWALOZQ, fact4O4EVQXS5IHK, factRZVIW2CAO5PT, factBC647LU3GXHF, factIH6FTDSPBLSM, fact26DDWH2FFSRV, fact7OXKCRQS454Z, factUXX4SLO6UNCK, fact23MCHTRXXW3Y, factLKKKY6CX23FW, fact25ZDYWIY43UB, factD4KR62QXHW5E, factFGSTT23SD4H6, factLGHOWFVTZKJR, factQAZ7J7KP7QFN, factC7EL2TQ6NNM5, fact5L7EQ23HK2WG, factZVGHU2DXRLEN, factOTSY727PJ47L, factMNM3FFWXDTMU, factBVJAH3G55AKZ, fact5IGS3V37PSVA, factAKOY6ZIYYC2K, factUWDLOFHGZXH2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)) = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  Core.mk_realises 2018185216 (dec_false factMHR2UYYT2CIT) (dec_false factZHLVKGK657CB) (dec_false fact2F5427TG7BZS) (dec_false factJKOV5MTDRLPQ) (dec_false factSTFR2OEYHDCQ) (dec_false fact5BMLXHQLACSH) (dec_false fact3Y4OPPCYXI3Q) (dec_false factG52RCOWALOZQ) (dec_false fact4O4EVQXS5IHK) (dec_false factRZVIW2CAO5PT) (dec_false factBC647LU3GXHF) (dec_false factIH6FTDSPBLSM) (dec_true fact26DDWH2FFSRV) (dec_false fact7OXKCRQS454Z) (dec_false factUXX4SLO6UNCK) (dec_false fact23MCHTRXXW3Y) (dec_true factLKKKY6CX23FW) (dec_true fact25ZDYWIY43UB) (dec_false factD4KR62QXHW5E) (dec_true factFGSTT23SD4H6) (dec_false factLGHOWFVTZKJR) (dec_false factQAZ7J7KP7QFN) (dec_true factC7EL2TQ6NNM5) (dec_false fact5L7EQ23HK2WG) (dec_false factZVGHU2DXRLEN) (dec_false factOTSY727PJ47L) (dec_false factMNM3FFWXDTMU) (dec_true factBVJAH3G55AKZ) (dec_true fact5IGS3V37PSVA) (dec_true factAKOY6ZIYYC2K) (dec_true factUWDLOFHGZXH2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185216 : Nat).testBit i.val) :=
  ⟨(((Circle) ⊕ (ℕ → Bool)) ⊕ (ℕ)), inferInstance, ⟨factQBOJY6JLOU37, factYNTG7BJU5JN4⟩, realises146⟩
-- 0010000000001000110100100001111: sum(circle, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(PreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((Circle) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ)), @OrderTopology ((Circle) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ))) := ⟨factY5ISYHQSVL2P, factHQQFLDD6A2EN, fact5BX4GRAHTMMA, factNYWMIB5EZ2AF, factC7BFC3TM2BIS, fact5IGZVD7RGGNF, factEJOLAJXAFC7J, fact6OMDNYYMRLJM, factRRES6L3YJWKJ, fact42NVL47C5ZR4, factTHSNESXLDI2Q, factBW3KN4VXFM5A, factVIVP7SMUTXHK, factKB3DBS6QHCEI, fact7QFHYCLI5II3, fact7INNQT74Y4CF, fact645ZHVVDPVK5, factZ62J75CMFJ7E, factD3XVFXG4BYQI, factIBZUD7ZTJM5W, factWBZY4XBPBLUZ, factBO3RFZEP7QF4, factTNL7JTUIEZ3L, factQNHZFXAUV3AF, factIEROTUNGDYMC, factRUMX2AVY2MWH, factVKDQZT75UO4X, factYZJNLY7NODKT, factRHLRJEX34OD3, factAGPFHGWMFKJJ, factXM52LMC2KDAR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((Circle) ⊕ (ℕ)) = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  Core.mk_realises 2018185220 (dec_false factY5ISYHQSVL2P) (dec_false factHQQFLDD6A2EN) (dec_true fact5BX4GRAHTMMA) (dec_false factNYWMIB5EZ2AF) (dec_false factC7BFC3TM2BIS) (dec_false fact5IGZVD7RGGNF) (dec_false factEJOLAJXAFC7J) (dec_false fact6OMDNYYMRLJM) (dec_false factRRES6L3YJWKJ) (dec_false fact42NVL47C5ZR4) (dec_false factTHSNESXLDI2Q) (dec_false factBW3KN4VXFM5A) (dec_true factVIVP7SMUTXHK) (dec_false factKB3DBS6QHCEI) (dec_false fact7QFHYCLI5II3) (dec_false fact7INNQT74Y4CF) (dec_true fact645ZHVVDPVK5) (dec_true factZ62J75CMFJ7E) (dec_false factD3XVFXG4BYQI) (dec_true factIBZUD7ZTJM5W) (dec_false factWBZY4XBPBLUZ) (dec_false factBO3RFZEP7QF4) (dec_true factTNL7JTUIEZ3L) (dec_false factQNHZFXAUV3AF) (dec_false factIEROTUNGDYMC) (dec_false factRUMX2AVY2MWH) (dec_false factVKDQZT75UO4X) (dec_true factYZJNLY7NODKT) (dec_true factRHLRJEX34OD3) (dec_true factAGPFHGWMFKJJ) (dec_true factXM52LMC2KDAR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2018185220 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℕ)), inferInstance, ⟨factC5KYEXBFXWNL, factLA7W4SQ2XFVP⟩, realises147⟩
-- 0000010000011000000100000000000: sum(clopen-dispersion-tree, rsw-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(PreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(ContractibleSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), @OrderTopology ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)))) := ⟨factNGBMLF5AFSQY, factM7NWCEPALIHK, factKJOOKOKSJRH2, factLAKZI5OQUR5V, factUGCMZP5QQPBB, fact7ABDWAGHQSOM, factOTWPLTZARANA, factE34EVO27Q35S, factWLXD6VD5RMYP, factKGSRN2YCAYKA, factL7ER4UIV6BAW, factNLRZLIVM5VN6, factCFR5LYXJ7OH4, fact67BR4XMR4SYJ, factBSEJ5ET5EEGG, factBRH7SMMJP6SO, fact24R574WHTRUK, fact6B3JYCGBHM3G, factOHZGTSU2NLG7, factIEDPC6NJQ2M3, factQGJ3PBUFASEJ, factD6AU5HZRHFFE, fact36YVL7IAAAEQ, factDFTWXHPHX4Z6, factBA7PK6GCH4MD, factH2JR3Y5CR3UU, factI7R7ULRYC2CI, factOQ7HQ3GQWJJR, factCIFU22GIVLBK, factL4Z7NOD5LCTN, factH5FQT7MFDIEV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow ((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)) = (fun i ↦ (530464 : Nat).testBit i.val) :=
  Core.mk_realises 530464 (dec_false factNGBMLF5AFSQY) (dec_false factM7NWCEPALIHK) (dec_false factKJOOKOKSJRH2) (dec_false factLAKZI5OQUR5V) (dec_false factUGCMZP5QQPBB) (dec_true fact7ABDWAGHQSOM) (dec_false factOTWPLTZARANA) (dec_false factE34EVO27Q35S) (dec_false factWLXD6VD5RMYP) (dec_false factKGSRN2YCAYKA) (dec_false factL7ER4UIV6BAW) (dec_true factNLRZLIVM5VN6) (dec_true factCFR5LYXJ7OH4) (dec_false fact67BR4XMR4SYJ) (dec_false factBSEJ5ET5EEGG) (dec_false factBRH7SMMJP6SO) (dec_false fact24R574WHTRUK) (dec_false fact6B3JYCGBHM3G) (dec_false factOHZGTSU2NLG7) (dec_true factIEDPC6NJQ2M3) (dec_false factQGJ3PBUFASEJ) (dec_false factD6AU5HZRHFFE) (dec_false fact36YVL7IAAAEQ) (dec_false factDFTWXHPHX4Z6) (dec_false factBA7PK6GCH4MD) (dec_false factH2JR3Y5CR3UU) (dec_false factI7R7ULRYC2CI) (dec_false factOQ7HQ3GQWJJR) (dec_false factCIFU22GIVLBK) (dec_false factL4Z7NOD5LCTN) (dec_false factH5FQT7MFDIEV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClopenDispersionTree.Space) ⊕ (TopologyByExample.RSWSpace)), inferInstance, ⟨factNIXEY3KS66T3, factQSBISWW2WGXD⟩, realises204⟩
-- 0000000000001000110000000111111: sum(half-open-interval, product(cantor-set, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ)))) := ⟨factTQOWK4JDBLYW, factMYZAT6A3T3VW, factPZUH4EFP4ZNG, fact6OZ5OLALHK6D, fact4YEF2QOIOR2K, factIEUXB5CWB2QF, factZFNJH7H5GMJR, factKK2OEAI2KXNZ, factFAKT7AEMWSQS, factNUSGICX6NRUL, factDSQGIFYWQAZI, factCABJ7ERZU5JG, factLP6BQU5B5KDJ, factPHX5L76UXU47, fact463SVCBYLSL5, factSODW2VE4HHYU, factV2NISLNOK7Z6, factTTN37EYXUWBC, fact357YVXOLKWQF, factKFQGGSWBFHNX, fact54FC3CZD44XJ, factI4IXYDIWAU4D, factIVCVUM6JZRVI, factVZU67NHCIGV4, fact3Q4WC6K3MQS3, factPJL64NNNCUZN, factRYVFQUYTAJCP, fact3KAGRWYW7W4K, factN6M42KYK5Z2U, factYTHPHV72NIJH, factQAFXPVK67U6J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))) = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  Core.mk_realises 2114129920 (dec_false factTQOWK4JDBLYW) (dec_false factMYZAT6A3T3VW) (dec_false factPZUH4EFP4ZNG) (dec_false fact6OZ5OLALHK6D) (dec_false fact4YEF2QOIOR2K) (dec_false factIEUXB5CWB2QF) (dec_false factZFNJH7H5GMJR) (dec_false factKK2OEAI2KXNZ) (dec_false factFAKT7AEMWSQS) (dec_false factNUSGICX6NRUL) (dec_false factDSQGIFYWQAZI) (dec_false factCABJ7ERZU5JG) (dec_true factLP6BQU5B5KDJ) (dec_false factPHX5L76UXU47) (dec_false fact463SVCBYLSL5) (dec_false factSODW2VE4HHYU) (dec_true factV2NISLNOK7Z6) (dec_true factTTN37EYXUWBC) (dec_false fact357YVXOLKWQF) (dec_false factKFQGGSWBFHNX) (dec_false fact54FC3CZD44XJ) (dec_false factI4IXYDIWAU4D) (dec_false factIVCVUM6JZRVI) (dec_false factVZU67NHCIGV4) (dec_false fact3Q4WC6K3MQS3) (dec_true factPJL64NNNCUZN) (dec_true factRYVFQUYTAJCP) (dec_true fact3KAGRWYW7W4K) (dec_true factN6M42KYK5Z2U) (dec_true factYTHPHV72NIJH) (dec_true factQAFXPVK67U6J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114129920 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ ((ℕ → Bool) × (ℕ))), inferInstance, ⟨factCVTZXVUGV2GS, factPLLONRELF7YK⟩, realises224⟩
-- 0000000000001000000000000111111: sum(half-open-interval, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (¬(PreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)))) ∧ (∃ o : LinearOrder ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), @OrderTopology ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ))) := ⟨factM4EPKZYCGQXJ, factBA4PBHIRZBFY, fact3MEDLGIOQQ3O, factT6FT3XZZWY6G, factDPKAY23YVYB4, factV7XEXSAN5FEY, factV3LASLSLSXM4, factD4QYSEMWXZT5, factK2WEFV5BM4XZ, fact2UVU4C5XM6SY, factTFCGCWYTKU73, factKJNGGS2IMAXM, factNU3WG3CVHSMY, factLJKWQFPPDY6V, fact5O7A3RJLH5AR, fact3JEL6EKATGG4, factCWY4L3L6UCNM, fact5E23GFROEL6S, factGB5KRYPHPMWT, fact7HNXIM2EIM5H, fact7GVH4KNKKL6D, fact6M5LRJGSWWUJ, factMTOZS7CIYTIA, fact6MZ63FTV47YQ, fact7PEN2R6TPETN, factQB7WEW7FL3EZ, factK2IM53X4N7TD, fact5NQGWMYVMNEW, fact4K7STNGZJZ3F, factHSDYHOZXKNQI, factZT6WXRWKYF4Z⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow ((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)) = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  Core.mk_realises 2113933312 (dec_false factM4EPKZYCGQXJ) (dec_false factBA4PBHIRZBFY) (dec_false fact3MEDLGIOQQ3O) (dec_false factT6FT3XZZWY6G) (dec_false factDPKAY23YVYB4) (dec_false factV7XEXSAN5FEY) (dec_false factV3LASLSLSXM4) (dec_false factD4QYSEMWXZT5) (dec_false factK2WEFV5BM4XZ) (dec_false fact2UVU4C5XM6SY) (dec_false factTFCGCWYTKU73) (dec_false factKJNGGS2IMAXM) (dec_true factNU3WG3CVHSMY) (dec_false factLJKWQFPPDY6V) (dec_false fact5O7A3RJLH5AR) (dec_false fact3JEL6EKATGG4) (dec_false factCWY4L3L6UCNM) (dec_false fact5E23GFROEL6S) (dec_false factGB5KRYPHPMWT) (dec_false fact7HNXIM2EIM5H) (dec_false fact7GVH4KNKKL6D) (dec_false fact6M5LRJGSWWUJ) (dec_false factMTOZS7CIYTIA) (dec_false fact6MZ63FTV47YQ) (dec_false fact7PEN2R6TPETN) (dec_true factQB7WEW7FL3EZ) (dec_true factK2IM53X4N7TD) (dec_true fact5NQGWMYVMNEW) (dec_true fact4K7STNGZJZ3F) (dec_true factHSDYHOZXKNQI) (dec_true factZT6WXRWKYF4Z)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113933312 : Nat).testBit i.val) :=
  ⟨((Set.Ico (0 : ℝ) 1) ⊕ (ℕ → ℕ)), inferInstance, ⟨fact5OHCSKAU32KP, factWZMCG2ASNPJG⟩, realises225⟩
-- 0000000000000001110011010001111: product(cantor-set, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(PreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle)))) ∧ (CompactSpace ((ℕ → Bool) × (Circle))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (Circle))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle)), @OrderTopology ((ℕ → Bool) × (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle))) := ⟨fact24K3UFERBLMS, factHIN2ZQYAQFCO, factLAU3OP6BE3OU, fact6XKMQFYTX47P, factOPN6IXOB4KSZ, factCPLOEEASQLR6, fact4FPOVU2CXCY5, factNE23Q4ONYD7H, factLYMDALMCHRYV, factWDT7DWQBGRX3, factSBJ4Q4VBJGW3, fact6RPJ2WFEY2QT, factBUZYVVLHTDFX, factO3MNGCPMZYWF, factQVZLHCIIVFON, fact57XF4PFDP6MJ, factAS4DTTNQZ24T, factPST6QRGHZGCF, factYDV2U2UN2NZT, factAWAD4DGPXH5W, factDRZO5DRKR3WW, fact2USS53HAVY6A, factROKOWJ2YO4EQ, factL2JH5C5V5BA5, fact6G4LI3S2ZGD4, factPCWBMY7F7JJP, factLKTRA3WQGRQ2, factDVZ2R7HPPON4, factK26AJAUICNSW, factXKYNEU7L3AMH, factGIWSER2EO4QI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow ((ℕ → Bool) × (Circle)) = (fun i ↦ (2025029632 : Nat).testBit i.val) :=
  Core.mk_realises 2025029632 (dec_false fact24K3UFERBLMS) (dec_false factHIN2ZQYAQFCO) (dec_false factLAU3OP6BE3OU) (dec_false fact6XKMQFYTX47P) (dec_false factOPN6IXOB4KSZ) (dec_false factCPLOEEASQLR6) (dec_false fact4FPOVU2CXCY5) (dec_false factNE23Q4ONYD7H) (dec_false factLYMDALMCHRYV) (dec_false factWDT7DWQBGRX3) (dec_false factSBJ4Q4VBJGW3) (dec_false fact6RPJ2WFEY2QT) (dec_false factBUZYVVLHTDFX) (dec_false factO3MNGCPMZYWF) (dec_false factQVZLHCIIVFON) (dec_true fact57XF4PFDP6MJ) (dec_true factAS4DTTNQZ24T) (dec_true factPST6QRGHZGCF) (dec_false factYDV2U2UN2NZT) (dec_false factAWAD4DGPXH5W) (dec_true factDRZO5DRKR3WW) (dec_true fact2USS53HAVY6A) (dec_false factROKOWJ2YO4EQ) (dec_true factL2JH5C5V5BA5) (dec_false fact6G4LI3S2ZGD4) (dec_false factPCWBMY7F7JJP) (dec_false factLKTRA3WQGRQ2) (dec_true factDVZ2R7HPPON4) (dec_true factK26AJAUICNSW) (dec_true factXKYNEU7L3AMH) (dec_true factGIWSER2EO4QI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle)), inferInstance, ⟨factKJ7NU2Q6RXWD, factZ5IR5Q3YJ3LY⟩, realises241⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
