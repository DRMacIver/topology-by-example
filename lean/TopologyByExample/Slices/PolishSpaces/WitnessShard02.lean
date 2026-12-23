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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWOrderedRegions
import TopologyByExample.Theorems.Category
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
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.CutPoints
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
import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
import TopologyByExample.Theorems.LocalHomotopy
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
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.ReciprocalSubsets
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SineCurveArcs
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
private noncomputable abbrev spTCA7UT44Y2JB := (TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev spJ5UJHEKMPDJN := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private noncomputable abbrev spWYAM7VG4F7ID := TopologyByExample.PolishLineGap.Space ⊕ unitInterval
private noncomputable abbrev spCCZCC3BZ64RG := TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)
private noncomputable abbrev spRLAJKOBJGMDV := (ℕ) × (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev spS2YIAULR56CO := ℕ → (TopologyByExample.DyadicSolenoid.Space)
private theorem factTEU5WQUBZ5T6 : TopologyByExample.HasCutPoint TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.CutMore.extendedSine
private theorem factCRCF4RK7HBBM : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ factTEU5WQUBZ5T6 (fun _ ↦ «conditional_rule.has-cut-point-implies-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factOQWSWJIHXQQ2 : PreconnectedSpace (spTCA7UT44Y2JB) :=
  propLogicNA4FZDH3CX7X _ _ _ factCRCF4RK7HBBM Shared00.factZCGSKWEGSZHV (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factPINIII3M3OPO : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
private theorem factTUKVVLNDXHDT : TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factPINIII3M3OPO (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factMIXJVRTFYS6M : TopologyByExample.PathPreconnectedSpace (spTCA7UT44Y2JB) :=
  propLogicNA4FZDH3CX7X _ _ _ factTUKVVLNDXHDT Shared00.factYYUS5R4W7LF3 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factRG653U5ZAPM3 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTZSB3H4CNCSZ : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := by
  have h10 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h12 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h12
private theorem factKWCYPOVGN2CU : ¬(LocallyConnectedSpace (spTCA7UT44Y2JB)) :=
  have _h11 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h13 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factRG653U5ZAPM3 («conditional_rule.product-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3ANTDYDHCOBB : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
private theorem fact3NGTP3YZ5AQT : ¬(Subsingleton TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h18 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  propLogicBTI3WTX5LYSO _ _ fact3ANTDYDHCOBB (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factXJIS3OJUREN6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicYBXLQPAK6EFF _ _ _ factPINIII3M3OPO fact3NGTP3YZ5AQT (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factH6EUF6LNOV7B : ¬(TopologyByExample.BiconnectedSpace (spTCA7UT44Y2JB)) :=
  have _h21 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h22 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factXJIS3OJUREN6 («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2UFSBP4MMWFO : ¬(LocallyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factRG653U5ZAPM3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factQIZWYXWEWTBU : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
private theorem factJCZQXYIVLCLQ : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h29 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  propLogic35ABAMOZBBM3 _ _ _ factQIZWYXWEWTBU fact3ANTDYDHCOBB (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factAVCHDH6DWLKO : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicRNB542FS6ZTL _ _ _ _ factTUKVVLNDXHDT fact2UFSBP4MMWFO factJCZQXYIVLCLQ (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (h3 := h3))
private theorem factNMLF4ZHJEX6V : ¬(TopologyByExample.HasDispersionPoint (spTCA7UT44Y2JB)) :=
  propLogicNACS6WE5I6RT _ _ _ factAVCHDH6DWLKO («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3BVBSU5L2MDR : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicCEAWPNL42FWE _ _ _ factTUKVVLNDXHDT fact3NGTP3YZ5AQT (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factMZYTQOOSSJ7K : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spTCA7UT44Y2JB)) :=
  have _h36 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h37 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ fact3BVBSU5L2MDR («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLSQCFFZQEBBK : ¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factRG653U5ZAPM3 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact3VITVK3INOFI : ¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic35ABAMOZBBM3 _ _ _ factCRCF4RK7HBBM factLSQCFFZQEBBK (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factSMBOASYPDB3F : ¬(TotallyDisconnectedSpace (spTCA7UT44Y2JB)) :=
  have _h44 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h45 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ fact3VITVK3INOFI («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMFDDI35DL655 : ¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ fact3VITVK3INOFI (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factGRROQ65AVSQ4 : ¬(TotallySeparatedSpace (spTCA7UT44Y2JB)) :=
  have _h50 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h51 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factMFDDI35DL655 («conditional_rule.product-totally-separated» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factRBS4XCGDN342 : ¬(IndiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ fact2UFSBP4MMWFO (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factTONFJ5KNHEVR : ¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogic35ABAMOZBBM3 _ _ _ factCRCF4RK7HBBM factRBS4XCGDN342 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factYBSD6B64XA6N : ¬(ZeroDimensionalSpace (spTCA7UT44Y2JB)) :=
  have _h58 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h59 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factTONFJ5KNHEVR («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factYDXK5P4DH2X5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicZZGHTQPGM6GV _ _ _ factPINIII3M3OPO fact3NGTP3YZ5AQT (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factUE5M2HLUXOX5 : ¬(TopologyByExample.ScatteredSpace (spTCA7UT44Y2JB)) :=
  have _h64 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h65 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6X4LPGK4BAIJ _ _ _ factYDXK5P4DH2X5 («conditional_rule.product-scattered» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCVUS5NL2VGRA : ¬(DiscreteTopology (spTCA7UT44Y2JB)) :=
  have _h68 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFMFBO3QBI4TO _ _ factLSQCFFZQEBBK («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factV2NK6LJOSE6L : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ fact3BVBSU5L2MDR (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factCVJNXJCVYIKA : ¬(TopologyByExample.PunctiformSpace (spTCA7UT44Y2JB)) :=
  have _h73 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h74 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factV2NK6LJOSE6L («conditional_rule.product-punctiform-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3PK37CETQ3X4 : ¬(TopologyByExample.HasCountableDispersionSet (spTCA7UT44Y2JB)) :=
  have _h77 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h78 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMZSPRTTZQJQL («conditional_rule.product-has-countable-dispersion-set-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHYYXMC3JN54M : ¬(ContractibleSpace (spTCA7UT44Y2JB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3ANTDYDHCOBB («conditional_rule.product-contractible» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factQKNLNYRRUVJG : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
private theorem factWLJ67SHJBAYZ : ¬(TopologyByExample.FixedPointProperty (spTCA7UT44Y2JB)) :=
  propLogicNACS6WE5I6RT _ _ _ factQKNLNYRRUVJG («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factQKUSM4ZV5IXP : ¬(CompactSpace (spTCA7UT44Y2JB)) :=
  have _h85 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h86 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDV54MVCRK2QE («conditional_rule.product-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7ALIC324JTKS : ¬(LocallyCompactSpace (spTCA7UT44Y2JB)) :=
  have _h89 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h90 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOVEFNQJPGESP («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHRWVHKFXGELV : ¬(SigmaCompactSpace (spTCA7UT44Y2JB)) :=
  have _h93 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h94 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJM52IIQFXWEG («conditional_rule.product-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2QWG2YVREFF2 : WeaklyLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factQIZWYXWEWTBU (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact4BOBERLA3EXD : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  have _h100 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  propLogic27A7SAUGIGCQ _ _ fact2QWG2YVREFF2 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factHNKXIENXSADB : ¬(TopologyByExample.NowhereLocallyCompactSpace (spTCA7UT44Y2JB)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact4BOBERLA3EXD Shared00.factOFFJMPK4Z3FG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factJNPOV3EKVUS4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem factNHINDCXGWBAV : TopologicalSpace.MetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factJNPOV3EKVUS4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factMF5PDGHT7YUJ : T2Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factNHINDCXGWBAV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factEQBIDYQH6KME : T1Space TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ factMF5PDGHT7YUJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factP6QE4PJCGEGK : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factCRCF4RK7HBBM factEQBIDYQH6KME fact3NGTP3YZ5AQT (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem fact2EVPHGLXJI4G : ¬(TopologyByExample.HasIsolatedPoint (spTCA7UT44Y2JB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factP6QE4PJCGEGK («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factUWP43AGOAAUP : ¬(WeaklyLocallyCompactSpace (spTCA7UT44Y2JB)) :=
  have _h115 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h116 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEMFMCKBJEJV4 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTPAH3ISSJZIE : ¬(TopologyByExample.HomogeneousSpace (spTCA7UT44Y2JB)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factUWP43AGOAAUP factHNKXIENXSADB (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spTCA7UT44Y2JB)) (h2 := h2))
private theorem factAR3CW2JNAACX : ¬(TopologyByExample.BihomogeneousSpace (spTCA7UT44Y2JB)) :=
  propLogicHSOW4744KAQM _ _ factTPAH3ISSJZIE (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spTCA7UT44Y2JB)))
private theorem factVZVEXW3CFHPV : TopologyByExample.EuclideanEmbeddable TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem factEVDCO7DTGUJF : SecondCountableTopology TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factVZVEXW3CFHPV (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factZVRBFJ77DRPZ : SecondCountableTopology (spTCA7UT44Y2JB) :=
  propLogicNA4FZDH3CX7X _ _ _ factEVDCO7DTGUJF Shared00.fact6QZCIW6IW26G (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7LIDKG6ARWS7 : TopologicalSpace.IsCompletelyMetrizableSpace (spTCA7UT44Y2JB) :=
  propLogicNA4FZDH3CX7X _ _ _ factJNPOV3EKVUS4 Shared00.factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHFG355DEXNYN : BaireSpace (spTCA7UT44Y2JB) :=
  propLogicOVQ5B3QYRHE2 _ _ fact7LIDKG6ARWS7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spTCA7UT44Y2JB)))
private theorem factAD27ISLXK6K5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTCA7UT44Y2JB)) :=
  propLogicQOILV35227B2 _ _ _ _ _ factOQWSWJIHXQQ2 factZVRBFJ77DRPZ factHFG355DEXNYN factTPAH3ISSJZIE (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (spTCA7UT44Y2JB)))
private theorem factIOITP365OYEG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTCA7UT44Y2JB)) :=
  propLogicHSOW4744KAQM _ _ factAR3CW2JNAACX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spTCA7UT44Y2JB)))
private theorem factAV4MOGVI45KT : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
private theorem fact65AUEK2C2IVD : ¬(TopologyByExample.RigidSpace (spTCA7UT44Y2JB)) :=
  have _h134 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h135 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicNACS6WE5I6RT _ _ _ factAV4MOGVI45KT («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC2DWXDMYFRCW : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := by
  have h139 : (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ExtendedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)
  have h138 : ¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) factCRCF4RK7HBBM factRG653U5ZAPM3 h139
  exact h138
private theorem factFBAC4OBLOE65 : ¬(∃ o : LinearOrder (spTCA7UT44Y2JB), @OrderTopology (spTCA7UT44Y2JB) _ o.toPreorder) :=
  have _h140 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h141 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicUDR2UYFCEUGC _ _ _ _ _ factQIZWYXWEWTBU factC2DWXDMYFRCW («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factMBLPZGRZA5QG : ¬(TopologyByExample.EmbeddableInRealLine (spTCA7UT44Y2JB)) :=
  have _h144 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h145 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6XSIBGJM5SVG _ _ _ fact3BVBSU5L2MDR Shared00.factANPGXAWWUOK6 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact4KQYB2WSASOU : ¬(TopologyByExample.DimAtMostOneSpace (spTCA7UT44Y2JB)) :=
  have _h148 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h149 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRKSCUJ3OCL6O («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factQIKHIN44ESDH : ¬(TopologyByExample.FiniteDimensionalSpace (spTCA7UT44Y2JB)) :=
  have _h152 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h153 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5X32ZFH5WYPG («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7B4D47F5SVBI : ¬(TopologyByExample.CountableDimensionalSpace (spTCA7UT44Y2JB)) :=
  have _h156 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h157 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factXWM4BUK3ZI7A («conditional_rule.product-countable-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factJUFX4WBBXUOM : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spTCA7UT44Y2JB)) :=
  have _h160 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve := conditionTZSB3H4CNCSZ
  have _h161 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJBC4LEDDAR6J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact6XBZMUGTOSUJ : TopologicalSpace.SeparableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factEVDCO7DTGUJF (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factB6GNYAJO6NWK : TopologicalSpace.SeparableSpace (spTCA7UT44Y2JB) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6XBZMUGTOSUJ Shared00.factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ExtendedTopologistsSineCurve)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factQCYZOEKGCN45 : PreconnectedSpace (spS2YIAULR56CO) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factO5X6XJ6GJDOF («conditional_rule.countable-power-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZOSCLBZC7BZD : ¬(TopologyByExample.PathPreconnectedSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factO64FDBHVQW7D («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHKDDVNAREBMV : ¬(LocallyConnectedSpace (spS2YIAULR56CO)) :=
  propLogicVSZOQKSYJEAT _ _ _ Shared00.factQJ4LHUIIIZC5 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factY3A65GGSEAZ7 : ¬(TopologyByExample.BiconnectedSpace (spS2YIAULR56CO)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.factVZ6NZ625DHES («conditional_rule.countable-power-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZTJAJTGX5AYU : ¬(TopologyByExample.HasDispersionPoint (spS2YIAULR56CO)) :=
  propLogicIBBLHP4BUOTA _ _ _ Shared00.factXB27OBEESSPN («conditional_rule.countable-power-has-dispersion-point» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factVUDCDVXSE752 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factEWATEF2HCZK5 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZ3P3S3WVT7KG : ¬(TotallyDisconnectedSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact2JWGDBHIT6OK («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact7ED747K5NGQY : ¬(TotallySeparatedSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factQJ5HVBVL7IXZ : ¬(ZeroDimensionalSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.fact6Y6EU3P4MVYT («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factMO6RU47XPTCU : ¬(TopologyByExample.ScatteredSpace (spS2YIAULR56CO)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.factVZ6NZ625DHES («conditional_rule.countable-power-scattered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSRKJM6JQDJSO : ¬(DiscreteTopology (spS2YIAULR56CO)) :=
  propLogicQVVFWS6YJUX6 _ _ Shared00.factVZ6NZ625DHES («conditional_rule.countable-power-discrete» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factQ6YD3WMSL6ZC : ¬(TopologyByExample.PunctiformSpace (spS2YIAULR56CO)) :=
  propLogicAHLBXSEGHYIE _ _ Shared00.factCYV47U7HKWUL («conditional_rule.countable-power-punctiform-reflection» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factMD2362BDW2E2 : ¬(TopologyByExample.HasCountableDispersionSet (spS2YIAULR56CO)) :=
  propLogic44LXJA634E5O _ _ _ Shared00.fact2JWGDBHIT6OK («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factAHSEM4NC3S2L : ¬(ContractibleSpace (spS2YIAULR56CO)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factGCHUUDOQK63Y («conditional_rule.countable-power-contractible» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factAHYEVQMPTI67 : ¬(TopologyByExample.FixedPointProperty (spS2YIAULR56CO)) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ Shared00.factGQ73TLBJFTQH («conditional_rule.countable-power-polish-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factOUDAWU6I6G5Y : CompactSpace (spS2YIAULR56CO) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factXLRFNUYB2Q6F («conditional_rule.countable-power-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factJ3C6TJWIOMQI : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factL5ASPYUE5NW2 Shared00.factUQIWML6CSQI6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factNQXKLEU33VCM : LocallyCompactSpace (spS2YIAULR56CO) :=
  propLogicSKMTQBF5QEOJ _ _ _ factJ3C6TJWIOMQI Shared00.factXLRFNUYB2Q6F («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factU3GHRA3Q24JP : SigmaCompactSpace (spS2YIAULR56CO) :=
  propLogicLDO37SWA2XSL _ _ Shared00.factXLRFNUYB2Q6F («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPIPPDAYZEVIX : WeaklyLocallyCompactSpace (spS2YIAULR56CO) :=
  propLogicLDO37SWA2XSL _ _ Shared00.factXLRFNUYB2Q6F («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factTXJSS2U2IDWY : ¬(Subsingleton (spS2YIAULR56CO)) :=
  propLogicBTI3WTX5LYSO _ _ factSRKJM6JQDJSO (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spS2YIAULR56CO)))
private theorem factYYIK73CDCQTW : ¬(TopologyByExample.NowhereLocallyCompactSpace (spS2YIAULR56CO)) :=
  propLogicNDFIW4KYMVYV _ _ _ factPIPPDAYZEVIX factTXJSS2U2IDWY (fun _ _ ↦ «conditional_rule.weakly-locally-compact-nowhere-locally-compact-implies-subsingleton» (X := (spS2YIAULR56CO)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6DJC4W72KJFB : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h212 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h212
private theorem factZB2BRQ4TQ27B : ¬(TopologyByExample.HasIsolatedPoint (spS2YIAULR56CO)) :=
  have _h213 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicARDEPOENCL2G _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factJDRVBYQHMXTR : TopologyByExample.HomogeneousSpace (spS2YIAULR56CO) :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact54C2NL2RTFHL (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factBZ4JVABOCZQE : TopologyByExample.BihomogeneousSpace (spS2YIAULR56CO) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factGM427PHMRZVR (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPVATJL2CAYZR : TopologicalSpace.IsCompletelyMetrizableSpace (spS2YIAULR56CO) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.fact53A5U2KIMSCO («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSZ3XDGJF5MHB : TopologicalSpace.SeparableSpace (spS2YIAULR56CO) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factDR4IJU3JCRNP («conditional_rule.countable-power-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZIJRNHA7QMLB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spS2YIAULR56CO)) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factPVATJL2CAYZR factSZ3XDGJF5MHB factQCYZOEKGCN45 factNQXKLEU33VCM factHKDDVNAREBMV (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (spS2YIAULR56CO)))
private theorem factZVM2RIFROFLA : TopologyByExample.AdmitsTopologicalGroupStructure (spS2YIAULR56CO) :=
  propLogicDA662PRTXB2T _ _ Shared00.factLFXFDB237QQL («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXYSRAL3RJ7UX : ¬(TopologyByExample.RigidSpace (spS2YIAULR56CO)) :=
  have _h228 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP4TVMMQ3CGW6 : ¬(∃ o : LinearOrder (spS2YIAULR56CO), @OrderTopology (spS2YIAULR56CO) _ o.toPreorder) := by
  have h231 : (∃ o : LinearOrder (spS2YIAULR56CO), @OrderTopology (spS2YIAULR56CO) _ o.toPreorder) → (PreconnectedSpace (spS2YIAULR56CO)) → (LocallyConnectedSpace (spS2YIAULR56CO)) := by
    clear * -
    let X : Type _ := spS2YIAULR56CO
    intro h1 h2
    let : PreconnectedSpace (spS2YIAULR56CO) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (spS2YIAULR56CO))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (spS2YIAULR56CO))
  have h230 : ¬(∃ o : LinearOrder (spS2YIAULR56CO), @OrderTopology (spS2YIAULR56CO) _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace (spS2YIAULR56CO)) (∃ o : LinearOrder (spS2YIAULR56CO), @OrderTopology (spS2YIAULR56CO) _ o.toPreorder) (LocallyConnectedSpace (spS2YIAULR56CO)) factQCYZOEKGCN45 factHKDDVNAREBMV h231
  exact h230
private theorem factE62N23TWCMCV : ¬(TopologyByExample.EmbeddableInRealLine (spS2YIAULR56CO)) :=
  propLogicOQOI57QTEL7U _ _ _ Shared00.fact2JWGDBHIT6OK («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3KPPPI26LU4R : ¬(TopologyByExample.FiniteDimensionalSpace (spS2YIAULR56CO)) :=
  propLogicWSOL3WWAK5UO _ _ _ _ _ Shared00.factH734G6Z2BWRW Shared00.factEWATEF2HCZK5 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factADOW6T3O745D : ¬(TopologyByExample.DimAtMostOneSpace (spS2YIAULR56CO)) :=
  propLogicHSOW4744KAQM _ _ fact3KPPPI26LU4R (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (spS2YIAULR56CO)))
private theorem factRF7AQ6QMFBJR : ¬(TopologyByExample.CountableDimensionalSpace (spS2YIAULR56CO)) :=
  propLogicWCWUF5FBZ7WC _ _ _ _ _ Shared00.factH734G6Z2BWRW Shared00.factEWATEF2HCZK5 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6ZHWLKRYSEL5 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spS2YIAULR56CO)) :=
  propLogicCEPIKMFD6WTG _ _ _ _ _ Shared00.factH734G6Z2BWRW Shared00.factEWATEF2HCZK5 («conditional_rule.countable-power-closed-arc-dimension» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factS53QWKYS53J6 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_preconnectedSpace
private theorem fact3VC6BR3I6WEM : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ factS53QWKYS53J6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factIEZW6X5XS5YO : TopologyByExample.CWComplexSpace TopologyByExample.HyperbolicRegion := TopologyByExample.CWComplexes.hyperbolicRegion_cw
private theorem factSZKC6TMGJPQI : LocallyConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factIEZW6X5XS5YO (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factKD2LQPBSZLV4 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogicHSOW4744KAQM _ _ factS53QWKYS53J6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factC5QQSQC4VY3A : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
private theorem factUGHDACOHO5KB : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ factC5QQSQC4VY3A (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factUHDMTUTYMSHW : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem factG2K34QZMGRRK : LocallyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factUHDMTUTYMSHW (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factVJWABB3U3RJC : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
private theorem factRR4GPNAJAMP5 : ¬(DiscreteTopology TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ factVJWABB3U3RJC (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factHHCPEODCFMIU : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factG2K34QZMGRRK factRR4GPNAJAMP5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact5UUUBNPIZIRX : ¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ factC5QQSQC4VY3A (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact46HSIBXOAAZU : ¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ fact5UUUBNPIZIRX (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factULTPWILCYKSB : SecondCountableTopology TopologyByExample.HyperbolicRegion := inferInstance
private theorem factV5HP47Y772R6 : LindelofSpace TopologyByExample.HyperbolicRegion :=
  propLogicOVQ5B3QYRHE2 _ _ factULTPWILCYKSB (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact6O5KBTNISNHK : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
private theorem factGEH5Z64WDZJ2 : ¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion) :=
  propLogicHXGCY2TARWSJ _ _ _ factV5HP47Y772R6 fact6O5KBTNISNHK (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factD2BC7UD6DTZP : ¬(Countable TopologyByExample.HyperbolicRegion) :=
  propLogicHSOW4744KAQM _ _ factC5QQSQC4VY3A (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factY4OBDYVD4DEJ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion) :=
  propLogic7P4VMALEVM6E _ _ _ factULTPWILCYKSB factD2BC7UD6DTZP (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factL7MGNGX6DNQ3 : LocallyCompactSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
private theorem factNARGTNLW4DDE : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem factBXB3REE2CACY : T2Space TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factNARGTNLW4DDE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact4SVEDV7647QU : ¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factL7MGNGX6DNQ3 factBXB3REE2CACY fact5UUUBNPIZIRX (fun _ _ _ ↦ «conditional_rule.locally-compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factFOXHJKEWDR4T : ¬(ContractibleSpace TopologyByExample.HyperbolicRegion) :=
  propLogicHSOW4744KAQM _ _ fact3VC6BR3I6WEM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factU23TG2EUSFVJ : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion) :=
  propLogicBTI3WTX5LYSO _ _ factS53QWKYS53J6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact6GIALPITUUYX : ¬(CompactSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_compactSpace
private theorem factTNBOLPHRCACP : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion := inferInstance
private theorem factIC3EPULGRQIN : SigmaCompactSpace TopologyByExample.HyperbolicRegion :=
  propLogicB6XQEAJICZUX _ _ _ factV5HP47Y772R6 factTNBOLPHRCACP (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4QKFLEZFCNZZ : Nonempty TopologyByExample.HyperbolicRegion := by
  have h279 : Nonempty TopologyByExample.HyperbolicRegion := inferInstance
  exact h279
private theorem factVI5GZRZI5VAS : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion) :=
  have _h280 : Nonempty TopologyByExample.HyperbolicRegion := condition4QKFLEZFCNZZ
  propLogic27A7SAUGIGCQ _ _ factTNBOLPHRCACP (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factJ3AD2KOSVXGT : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) := TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
private theorem fact2M5BE2I77GME : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
private theorem factOBG6X2PVFMK4 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion) :=
  propLogicHSOW4744KAQM _ _ fact2M5BE2I77GME (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factD3FXOTADFVEI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion) :=
  propLogicHSOW4744KAQM _ _ factOBG6X2PVFMK4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factUCBYZBAKNJJT : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
private theorem factV5XYG4RNNC4A : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6MU3CWVUJAL5 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := by
  have h287 : (SecondCountableTopology TopologyByExample.HyperbolicRegion) → (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) := by
    clear * -
    let X : Type _ := TopologyByExample.HyperbolicRegion
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.HyperbolicRegion := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)
  have h286 : ¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) (∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder) (SecondCountableTopology TopologyByExample.HyperbolicRegion) factULTPWILCYKSB factV5XYG4RNNC4A h287
  exact h286
private theorem factJSIVGXH7ZKIA : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion := TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
private theorem fact4PGR2HDPQ3WZ : RegularSpace TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factNARGTNLW4DDE (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factZCCD34JD3ABF : TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factJSIVGXH7ZKIA factULTPWILCYKSB fact4PGR2HDPQ3WZ (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factLX6ZS2VS2XQO : ParacompactSpace TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factNARGTNLW4DDE (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factQLV3H37JB2GE : NormalSpace TopologyByExample.HyperbolicRegion :=
  propLogicNA4FZDH3CX7X _ _ _ factLX6ZS2VS2XQO factBXB3REE2CACY (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact6TMDMMVB3CUS : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
  propLogicIRMZMUXRMMDI _ _ _ factQLV3H37JB2GE factJSIVGXH7ZKIA (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.HyperbolicRegion)))
private theorem factEX4S32ULBPSP : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HyperbolicRegion :=
  propLogicNA4FZDH3CX7X _ _ _ factNARGTNLW4DDE factTNBOLPHRCACP (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.HyperbolicRegion)))
private theorem fact2PGPGXM73IS6 : TopologicalSpace.SeparableSpace TopologyByExample.HyperbolicRegion :=
  propLogic2ONNXVYZFURY _ _ factULTPWILCYKSB (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.HyperbolicRegion)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h303 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h303
private theorem factBH5D3YQPOGRP : ¬(PreconnectedSpace (spJ5UJHEKMPDJN)) :=
  have _h304 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h305 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factBUCCUVFITXV4 : ¬(TopologyByExample.PathPreconnectedSpace (spJ5UJHEKMPDJN)) :=
  have _h308 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h309 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factP4GEKBKPIQH4 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem factUU22GGAWU625 : LocallyConnectedSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factP4GEKBKPIQH4 factP4GEKBKPIQH4 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factYXVGRSGI3CHC : ¬(TopologyByExample.BiconnectedSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factBH5D3YQPOGRP (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spJ5UJHEKMPDJN)))
private theorem factGA2W32FWTYA4 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
private theorem factUQ752RRYFBVT : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factGA2W32FWTYA4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factRXJG7ITGY3Z3 : T1Space (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factUQ752RRYFBVT factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOPB4EI3TOZ66 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
private theorem factDE4FV4DAZ443 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factOPB4EI3TOZ66 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factUOF42N37FY5Z : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
private theorem factA32YXRXOM3BS : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h325 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicBTI3WTX5LYSO _ _ factUOF42N37FY5Z (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factDHMRKGDYTXMA : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicCEAWPNL42FWE _ _ _ factDE4FV4DAZ443 factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factW4TWLFB5JWZ2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factDHMRKGDYTXMA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factK7AYRADLWPGT : ¬(TopologyByExample.HasDispersionPoint (spJ5UJHEKMPDJN)) :=
  propLogicNXLAYIACK4BU _ _ _ factRXJG7ITGY3Z3 factW4TWLFB5JWZ2 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spJ5UJHEKMPDJN)))
private theorem factU3RVIWOTOW3R : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factDHMRKGDYTXMA (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factXHFNOTCRTWRK : ¬(TotallyDisconnectedSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factU3RVIWOTOW3R («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factHQPML37IAC7M : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.OpenRigidDendrite) :=
  propLogicOVQ5B3QYRHE2 _ _ factDE4FV4DAZ443 (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4WSYKLXBZIHL : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
private theorem factKBFQWTC7Y2IS : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
private theorem fact3NJMOD33LRSJ : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factIOEO3TVNVT5J : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicVDM227JSYIR7 _ _ _ _ fact4WSYKLXBZIHL fact3NJMOD33LRSJ factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factY42TUINYXXL3 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHXGCY2TARWSJ _ _ _ factHQPML37IAC7M factIOEO3TVNVT5J (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-countable-dense-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (h1 := h1))
private theorem fact7FJPP2K36AEV : ¬(TotallySeparatedSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factJUEEDXPLXSWP : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
private theorem factJEBD6GUYW6AQ : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factKBFQWTC7Y2IS factUQ752RRYFBVT factJUEEDXPLXSWP (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factPAD4RWXWG7ZR : ¬(ZeroDimensionalSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factJEBD6GUYW6AQ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXKGAJDMB4VGW : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factBOUAPUXFDJCB : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
private theorem factDT3LUYZLND3I : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factBOUAPUXFDJCB (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factUFX554VZWR46 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicRPXJ56LLA5CL _ _ _ _ factUQ752RRYFBVT factXKGAJDMB4VGW factDT3LUYZLND3I (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factEZQMPJWS3H5Y : ¬(TopologyByExample.ScatteredSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factUFX554VZWR46 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLTJYJWAOQKXH : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h359 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h358 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) factKBFQWTC7Y2IS factJUEEDXPLXSWP h359
  exact h358
private theorem factKQ7V5K6DEPVM : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factLTJYJWAOQKXH (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factBPV4O3URHZ57 : ¬(DiscreteTopology (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factMD4H4PJVTGBX : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factDHMRKGDYTXMA (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factL2CP5KBVEELA : ¬(TopologyByExample.PunctiformSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factMD4H4PJVTGBX («conditional_rule.sum-punctiform» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTRULF2ZH6VJU : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
private theorem factS74HZ4XCZ4EE : TopologyByExample.HasCountableDispersionSet (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factTRULF2ZH6VJU factTRULF2ZH6VJU («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVW2XLMCT5WFM : ¬(ContractibleSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factBUCCUVFITXV4 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spJ5UJHEKMPDJN)))
private theorem factSLBKGLD5EDAH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spJ5UJHEKMPDJN)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem factKFAPFVJ4RUJI : ¬(TopologyByExample.FixedPointProperty (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factSLBKGLD5EDAH (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (spJ5UJHEKMPDJN)))
private theorem factKFXTZGIDTIW2 : ¬(CompactSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVYSCROMUNY7X : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem factBKHFAX2NOJVE : LocallyCompactSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factVYSCROMUNY7X factVYSCROMUNY7X («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factBXD3CQ22MYYF : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factKBFQWTC7Y2IS (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factMOCE3NJAXYTV : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factVYSCROMUNY7X (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factE6FUZGPZFESN : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogicB6XQEAJICZUX _ _ _ factBXD3CQ22MYYF factMOCE3NJAXYTV (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factSN6EVQPMGEBW : SigmaCompactSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factE6FUZGPZFESN factE6FUZGPZFESN («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6FT3H7S7TATE : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  have _h386 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogic27A7SAUGIGCQ _ _ factMOCE3NJAXYTV (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factOY6MXMQGWRJN : ¬(TopologyByExample.NowhereLocallyCompactSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ fact6FT3H7S7TATE («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOWQD2UW4V7ER : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ factDE4FV4DAZ443 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6ZK5UQVYNU3M : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factOWQD2UW4V7ER factUQ752RRYFBVT factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2SUL7XWXYBGW : ¬(TopologyByExample.HasIsolatedPoint (spJ5UJHEKMPDJN)) :=
  propLogicUJMSL3HGKMLX _ _ fact6ZK5UQVYNU3M fact6ZK5UQVYNU3M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVJ6VAE4Z6IGO : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WSYKLXBZIHL factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factIWMNYTADLLJL : ¬(TopologyByExample.OpenOrbitsSpace (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factPYZ32XOWES6J : ¬(TopologyByExample.HomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factIWMNYTADLLJL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem factGCBL722XNJJG : ¬(TopologyByExample.BihomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factPYZ32XOWES6J (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJ5UJHEKMPDJN)))
private theorem factOWKRUNYQG3RS : SecondCountableTopology (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factKBFQWTC7Y2IS factKBFQWTC7Y2IS («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factT6JGZTUUMEIZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJ5UJHEKMPDJN)) :=
  propLogicNDFIW4KYMVYV _ _ _ factOWKRUNYQG3RS factIWMNYTADLLJL (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spJ5UJHEKMPDJN)))
private theorem fact3662VDRNYEPO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJ5UJHEKMPDJN)) :=
  propLogicHSOW4744KAQM _ _ factGCBL722XNJJG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJ5UJHEKMPDJN)))
private theorem factA52MWCRK26XW : ¬(TopologyByExample.RigidSpace (spJ5UJHEKMPDJN)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem factEE2FVOGWZKLW : ¬(TopologyByExample.EmbeddableInRealLine (spJ5UJHEKMPDJN)) :=
  propLogicZ3UQKDYSAYKN _ _ factJUEEDXPLXSWP («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGU7IASWV4FBV : ¬(∃ o : LinearOrder (spJ5UJHEKMPDJN), @OrderTopology (spJ5UJHEKMPDJN) _ o.toPreorder) := by
  have h412 : (SecondCountableTopology (spJ5UJHEKMPDJN)) → (∃ o : LinearOrder (spJ5UJHEKMPDJN), @OrderTopology (spJ5UJHEKMPDJN) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spJ5UJHEKMPDJN)) := by
    clear * -
    let X : Type _ := spJ5UJHEKMPDJN
    intro h1 h2
    let : SecondCountableTopology (spJ5UJHEKMPDJN) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spJ5UJHEKMPDJN))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spJ5UJHEKMPDJN))
  have h409 : ¬(∃ o : LinearOrder (spJ5UJHEKMPDJN), @OrderTopology (spJ5UJHEKMPDJN) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spJ5UJHEKMPDJN)) (∃ o : LinearOrder (spJ5UJHEKMPDJN), @OrderTopology (spJ5UJHEKMPDJN) _ o.toPreorder) (SecondCountableTopology (spJ5UJHEKMPDJN)) factOWKRUNYQG3RS factEE2FVOGWZKLW h412
  exact h409
private theorem factPVIOK2PCUB2S : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
private theorem factS64TRGGBJP6S : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factPVIOK2PCUB2S (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factVR2P2ZMASHTJ : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factS64TRGGBJP6S (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact44LDGT4JP3X7 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factE6FUZGPZFESN factVR2P2ZMASHTJ factUQ752RRYFBVT factTRULF2ZH6VJU (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factVF2REI2XTI52 : TopologyByExample.DimAtMostOneSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ fact44LDGT4JP3X7 fact44LDGT4JP3X7 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factM27MUY4A7XQX : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ fact44LDGT4JP3X7 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factGAFALCTXYAMM : TopologyByExample.FiniteDimensionalSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factM27MUY4A7XQX factM27MUY4A7XQX («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factBVOGPWDKN62W : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factM27MUY4A7XQX factKBFQWTC7Y2IS factVR2P2ZMASHTJ (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factWXBFFHJRTAOE : TopologyByExample.CountableDimensionalSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factBVOGPWDKN62W factBVOGPWDKN62W («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTYWT5F53IZ2E : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2ONNXVYZFURY _ _ factS64TRGGBJP6S (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factKP3F4EYLRPYF : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicNA4FZDH3CX7X _ _ _ factTYWT5F53IZ2E factGA2W32FWTYA4 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factVUJMG3N4YNPN : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogicIRMZMUXRMMDI _ _ _ factKP3F4EYLRPYF factM27MUY4A7XQX (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factUDO6RRKPYAVH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factVUJMG3N4YNPN factVUJMG3N4YNPN («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factYTPMR4VA5OA7 : TopologicalSpace.IsCompletelyMetrizableSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ factPVIOK2PCUB2S factPVIOK2PCUB2S («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5ZZPN34YUCYC : TopologicalSpace.SeparableSpace (spJ5UJHEKMPDJN) :=
  propLogicY4TS5ZRCONYK _ _ fact3NJMOD33LRSJ fact3NJMOD33LRSJ («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factNGODXABLRVBN : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve := TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
private theorem factNLS7BNOJLPPS : RegularSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factNHINDCXGWBAV (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factGYJHRJ5CCO75 : LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicNA4FZDH3CX7X _ _ _ factNLS7BNOJLPPS fact2QWG2YVREFF2 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factSGUWC73MZWDA : SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factQIZWYXWEWTBU (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factWU76WT6VL52X : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
private theorem factO7DJEONOR62S : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factWU76WT6VL52X (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factZFOHWS3NRZN5 : BaireSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ factJNPOV3EKVUS4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factJSEVC44NTUZV : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicQOILV35227B2 _ _ _ _ _ factCRCF4RK7HBBM factEVDCO7DTGUJF factZFOHWS3NRZN5 factWU76WT6VL52X (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factPFXXHDPG3LYJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factO7DJEONOR62S (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factZIWUIH2RAWLS : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) := TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
private theorem fact4EPTAMMDY5LI : TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factSGUWC73MZWDA factNLS7BNOJLPPS factEQBIDYQH6KME factNGODXABLRVBN (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factVV7TE7S3IEEU : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact4EPTAMMDY5LI (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factP6XPWCF2SH2M : TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factVV7TE7S3IEEU factEVDCO7DTGUJF factNLS7BNOJLPPS (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factXUSZNMTPHAZC : NormalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicB6XQEAJICZUX _ _ _ factQIZWYXWEWTBU factMF5PDGHT7YUJ (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factBRRNNGYNYHNQ : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve :=
  propLogicIRMZMUXRMMDI _ _ _ factXUSZNMTPHAZC factVV7TE7S3IEEU (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ExtendedTopologistsSineCurve)))
private theorem factFLFHNYHZBA7N : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.preconnectedSpace
private theorem factOXBLDWIH7ZZV : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_pathPreconnectedSpace
private theorem factGHOQX62IHBVE : ¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_locallyConnectedSpace
private theorem fact772J74EK4QDN : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
private theorem factSM67ZG2Y5LR6 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact772J74EK4QDN (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact7AGK3FLJ3D4H : T2Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factSM67ZG2Y5LR6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factEHUAMRRN2M73 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.ClosedTopologistsSineCurve.not_totallyPathDisconnectedSpace
private theorem factJIIWYX6OX6GO : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicPO62FX7M2V75 _ _ _ fact7AGK3FLJ3D4H factEHUAMRRN2M73 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact2OCV6CBYEXAC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factJIIWYX6OX6GO (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factSENC5XHNQ5EZ : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factEHUAMRRN2M73 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factT2A5X2A455T4 : ¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factSENC5XHNQ5EZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factHVC3UBHQFRU2 : ¬(IndiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factOXBLDWIH7ZZV (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factZ45VB5ZY2PAA : ¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogic35ABAMOZBBM3 _ _ _ factFLFHNYHZBA7N factHVC3UBHQFRU2 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factKM57J2Z3OGH3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicYBXLQPAK6EFF _ _ _ factSM67ZG2Y5LR6 factZ45VB5ZY2PAA (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factPLSNMJAQ5CXF : ¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factGHOQX62IHBVE (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factBVK2PHK6EFWT : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factEHUAMRRN2M73 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factUHJXBIL7QYNZ : TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_hasCountableDispersionSet
private theorem factQKWAYYVFQ4VX : ¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factOXBLDWIH7ZZV (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factJY6SOGUBET6P : TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.PolishSpaces.closedSineCurve_fixedPointProperty
private theorem fact4UUIUWUXDFBL : CompactSpace TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.ClosedTopologistsSineCurve.instCompactSpace
private theorem factG4HF5SOTAIYY : RegularSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factSM67ZG2Y5LR6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factN6ZQVE3NMYSB : WeaklyLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact4UUIUWUXDFBL (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact736KIERENERH : LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicNA4FZDH3CX7X _ _ _ factG4HF5SOTAIYY factN6ZQVE3NMYSB (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factUHR6V2QMLNWS : SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact4UUIUWUXDFBL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionEGC4ZCY7LXVG : Nonempty TopologyByExample.ClosedTopologistsSineCurve := by
  have h498 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := inferInstance
  exact h498
private theorem factSBUOFIVR6OSO : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  have _h499 : Nonempty TopologyByExample.ClosedTopologistsSineCurve := conditionEGC4ZCY7LXVG
  propLogic27A7SAUGIGCQ _ _ factN6ZQVE3NMYSB (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact7DTYJJWGNHO6 : T1Space TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicOVQ5B3QYRHE2 _ _ fact7AGK3FLJ3D4H (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factRRO2GBCNXMTG : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_rigid
private theorem factUFVRXTZRS2OW : ¬(Subsingleton TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicBTI3WTX5LYSO _ _ factRRO2GBCNXMTG (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factHKYV76E7EH25 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factFLFHNYHZBA7N fact7DTYJJWGNHO6 factUFVRXTZRS2OW (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem fact5VNCJXYTISOO : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_homogeneous
private theorem factGPOOV2JFD5M5 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ fact5VNCJXYTISOO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factVLNQ6SHE6V42 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedTopologistsSineCurve := TopologyByExample.EuclideanEmbeddable.planar
private theorem fact2LU7TZS6U43H : SecondCountableTopology TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ factVLNQ6SHE6V42 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factX2FRGGMHSK5J : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicCEAWPNL42FWE _ _ _ factFLFHNYHZBA7N fact5VNCJXYTISOO (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factB63QTWUZNF27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicNDFIW4KYMVYV _ _ _ fact2LU7TZS6U43H factX2FRGGMHSK5J (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factKD2HTAMSM67F : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve) :=
  propLogicHSOW4744KAQM _ _ factGPOOV2JFD5M5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFOTVBYUZJU5K : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := by
  have h518 : (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) → (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedTopologistsSineCurve
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)
  have h517 : ¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) (∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve) factFLFHNYHZBA7N factGHOQX62IHBVE h518
  exact h517
private theorem factRSD3DNU74BP3 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve) := TopologyByExample.PolishSpaces.closedSineCurve_not_embeddableInRealLine
private theorem fact66U5BQQD6RYG : TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicSLYEFKHLNEGT _ _ _ _ _ factUHR6V2QMLNWS factG4HF5SOTAIYY fact7DTYJJWGNHO6 factUHJXBIL7QYNZ (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factQPESVIDAFDJZ : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact66U5BQQD6RYG (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factNWRIRCIAP26O : TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factQPESVIDAFDJZ fact2LU7TZS6U43H factG4HF5SOTAIYY (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factPLLE3XE6F67U : NormalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicB6XQEAJICZUX _ _ _ fact4UUIUWUXDFBL fact7AGK3FLJ3D4H (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factT566YM3XYWMC : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogicIRMZMUXRMMDI _ _ _ factPLLE3XE6F67U factQPESVIDAFDJZ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factWC4CRPLRFIKG : TopologicalSpace.SeparableSpace TopologyByExample.ClosedTopologistsSineCurve :=
  propLogic2ONNXVYZFURY _ _ fact2LU7TZS6U43H (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedTopologistsSineCurve)))
private theorem factLEA6FYF5HLOM : SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factXLRFNUYB2Q6F (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL4T6INJ3IRQA : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h534 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h534
private theorem factZYGRJEHULI5G : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) :=
  have _h535 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogic27A7SAUGIGCQ _ _ Shared00.factUQIWML6CSQI6 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factMNA3O55LJPIY : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ Shared00.fact53A5U2KIMSCO Shared00.factDR4IJU3JCRNP Shared00.factO5X6XJ6GJDOF factJ3C6TJWIOMQI Shared00.factQJ4LHUIIIZC5 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factMZMPCG5ILSSS : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_embeddableInRealLine
private theorem fact5EKG4PKVQEQF : TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_dimAtMostOne
private theorem factSX367WUJSB4M : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ fact5EKG4PKVQEQF (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factQTWQBC6J6KKH : TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factSX367WUJSB4M Shared00.factBJJKD27O2K5H Shared00.factL5ASPYUE5NW2 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact76GNAISUQQK6 : NormalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factXLRFNUYB2Q6F Shared00.factH734G6Z2BWRW (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPD3IGQKRER4Y : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact76GNAISUQQK6 factSX367WUJSB4M (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factKPZAHT4FU3YX : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared00.factETMFB3GLU4DU Shared00.factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factLOKKYZ75Q5H2 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factKPZAHT4FU3YX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h552 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h552
private theorem factXS57GFZBJBBF : ContractibleSpace (Set.Ico (0 : ℝ) 1) :=
  have _h553 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact3L6H6WHKYNVI Shared00.factCZ72Q7INLM26 (fun _ _ ↦ «conditional_rule.connected-nonempty-embeddable-in-real-line-implies-contractible» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factZQP3QOZDY2IH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ Shared00.fact2W7GEV4TXFLB (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h559 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h559
  have h558 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h559
    exact (inferInstance))
  exact h558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h561 : Nonempty unitInterval := inferInstance
  exact h561
private theorem factLMKQKRTVCIJ3 : ¬(PreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h560 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h562 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem factBKJ5ZENRHJ7B : ¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval)) :=
  have _h565 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h566 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem factHCRCYCBV4Z5X : LocallyConnectedSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.fact276S4DMEXZMQ Shared00.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (unitInterval)))
private theorem factLAUXRJYD7T3F : ¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factLMKQKRTVCIJ3 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact7GKH5ER5KIOP : T1Space (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factJLP57V5TYRIU Shared00.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (ℕ)) (Y := (unitInterval)))
private theorem factLOQKICHNO6O2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.fact7IVDMND56V3Z («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem factDC34Q2EXSGSA : ¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7GKH5ER5KIOP factLOQKICHNO6O2 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℕ ⊕ unitInterval)))
private theorem factDUSJ63PZZKWC : ¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factV37E7SMVNWYK («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2LYVUGL6KBKU : ¬(TotallySeparatedSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (unitInterval)))
private theorem factYWR44MT5RNTF : ¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem factA2G37SZNGACV : ¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact7LOM2OBW47EW : ¬(DiscreteTopology (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (unitInterval)))
private theorem factHEP3MJFT77CA : ¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval)) :=
  propLogic7WTFSRG6QWBW _ _ _ Shared00.fact525DNL55A5AQ («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (unitInterval)))
private theorem factKOWSITUM4V5G : TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factMFQIINNMXBMT Shared00.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact7NDEV73HIYFY : ¬(ContractibleSpace (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factBKJ5ZENRHJ7B (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact7ZQZHRR5PNNL : ¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factLMKQKRTVCIJ3 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℕ ⊕ unitInterval)))
private theorem fact26ZB4I7DBMXB : ¬(CompactSpace (ℕ ⊕ unitInterval)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem factE5IY7OGZXTR5 : LocallyCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factD6VHW4RVWGLK Shared00.fact2EQETW5VIBJO («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact4HYFONKICI3R : SigmaCompactSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factSEID3ZHK6EUD Shared00.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem factWPEJ6LGJAH5P : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (unitInterval)))
private theorem factEXHJCOBMHYZA : TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval) :=
  propLogicEMBYA57MVYBX _ _ _ Shared00.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem factR7CJN4JG7M3B : ¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval)) :=
  have _h607 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h608 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factV37E7SMVNWYK («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (unitInterval)))
private theorem factKOVG3CLMMEZW : ¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factR7CJN4JG7M3B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem factYRXFCWRMGXLJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval)) :=
  propLogic5PTYPNIQKF54 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factT7JRU7IEPCOS Shared00.factRSWT63ZE73VV Shared00.factJWK5HB6SLX2M Shared00.factUN2MJVDYFL6M («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (unitInterval)))
private theorem factBXNIXEHWKHO7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factKOVG3CLMMEZW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ ⊕ unitInterval)))
private theorem factUVJGLPYNO6TF : ¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (unitInterval)))
private theorem fact2UOFCAKDVGZV : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder := TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
private theorem factT5KSVFNETOUX : TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factBT6N3LDMDCVD Shared00.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (unitInterval)))
private theorem factB52QGBD7VUDM : TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factGVG62FCSBBWY Shared00.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (unitInterval)))
private theorem factWF75LEQJ2U7E : TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factKKXKMMLHL6XY Shared00.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem factAVH5S4D5BXXV : TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factVHFYU5U3RL45 Shared00.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem factUGSWSYKMTA7F : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factZSJIJK5E2GUL Shared00.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (unitInterval)))
private theorem factSY6RPV42BEKX : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factAYT723KE6FN7 Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (unitInterval)))
private theorem factQCH6HCYQDQGI : TopologicalSpace.SeparableSpace (ℕ ⊕ unitInterval) :=
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (ℕ)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h633 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h633
private theorem factLVEMYTBIQ26Y : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h634 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h635 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem factMONSZJHGBEOX : ¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h638 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h639 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem factOLNGXO54CL67 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact7DCE5OJAYXNO Shared00.fact7DCE5OJAYXNO («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem factYBANSSSQ33GI : ¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogicHSOW4744KAQM _ _ factLVEMYTBIQ26Y (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem factJZIJUXSEBSHH : T1Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factX7E4JT5B7UY7 Shared00.factX7E4JT5B7UY7 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem factP4MANO2CO77F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factIQWNMHFFMTDV : ¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ factJZIJUXSEBSHH factP4MANO2CO77F (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (ℝ ⊕ ℝ)))
private theorem factITIRB3QC5GHT : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factA5FABNR5EQOZ : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem factYNJNNXC22XXO : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factWF5AZWLM6LXD : ¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact42CRUXESDCYZ («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (ℝ)))
private theorem factX2OEBAQOSGBN : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem factPJ2HNWC4DC27 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem factQENS2XQHWNJP : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factELSCXGGM4ND5 Shared00.factELSCXGGM4ND5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem fact4LC46U7NFJ3E : ¬(ContractibleSpace (ℝ ⊕ ℝ)) :=
  propLogicHSOW4744KAQM _ _ factMONSZJHGBEOX (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℝ ⊕ ℝ)))
private theorem factML2RQAB77ZQQ : ¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factLVEMYTBIQ26Y (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (ℝ ⊕ ℝ)))
private theorem factTYFTCGADRKQ6 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3EEKCIEUHQH6 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factR2WCL74NM3XT Shared00.factR2WCL74NM3XT («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factUM5VNQ3SMBPI : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factEFEUQ6U46UPG Shared00.factEFEUQ6U46UPG («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factEOD4W4AP4NV2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factJWW6BRAAP4DW : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogicUJMSL3HGKMLX _ _ Shared00.factFH3OWNN27C3T Shared00.factFH3OWNN27C3T («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem factSMHWKAWIE5FM : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem factHJI7UOLWHZW5 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic2ONNXVYZFURY _ _ factSMHWKAWIE5FM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem factW6TS4AXLKZ7I : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic2ONNXVYZFURY _ _ factHJI7UOLWHZW5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
private theorem factVIFHJ2UV4YAL : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem factQXGHOHG7QR2S : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCUNFSQXLTEWA : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h686 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h685 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogicJMYG4YPBWV2Q (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) Shared00.factMJN5IHBHX6WV Shared00.factMJN5IHBHX6WV Shared00.factORBRTPO755C3 Shared00.factORBRTPO755C3 h686
    exact h685
private theorem factWHDVOZJDJSIB : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact3HSLZOPX4KLE Shared00.fact3HSLZOPX4KLE («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem factV6XW5YGRO2BY : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factOL5GHQGFV5EW Shared00.factOL5GHQGFV5EW («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem fact7SI6YET6EVA4 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factSER6WPROXDCR Shared00.factSER6WPROXDCR («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factOIRHZ5GUQ523 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factEHKAO3LN3XCQ Shared00.factEHKAO3LN3XCQ («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factVSEJDQS2U3HU : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factJ25XQY3ORFHA Shared00.factJ25XQY3ORFHA («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factJ66L5U4IV22G : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factEBUKQLY4W6LC Shared00.factEBUKQLY4W6LC («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem factHDV4EWMKY2RJ : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factYCIQSXHZHR55 Shared00.factYCIQSXHZHR55 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem factZXPK3ODLJRV2 : Subsingleton Empty := inferInstance
private theorem fact7KR5ETIWFP2Z : TopologyByExample.BiconnectedSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact446MT3KNFPDZ : PreconnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ fact7KR5ETIWFP2Z (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact2345AONK7LLR : TopologyByExample.ArcConnectedSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (Empty)))
private theorem factIPJOOULR7C7X : TopologyByExample.PathPreconnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ fact2345AONK7LLR (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Empty)))
private theorem factLBZSSLFZFEEO : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem factIO7OBSX32TDS : LocallyConnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factLBZSSLFZFEEO (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Empty)))
private theorem fact4QBSN77MCMV4 : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
private theorem factCM3WUN7MXNWK : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
private theorem fact6HTRILYVU7NS : TopologyByExample.TotallyPathDisconnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factCM3WUN7MXNWK (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Empty)))
private theorem factYN235X3CUN62 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact5Y2P4WCE7JEC : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem factOIJLIO5VY4YO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem factPJG27JPF2W22 : TotallyDisconnectedSpace Empty :=
  propLogicPPLKANKFO6LT _ _ _ _ factYN235X3CUN62 fact5Y2P4WCE7JEC factOIJLIO5VY4YO (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem factYS45AFQ7GT7I : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
private theorem factJJJGCTDSFOYH : ZeroDimensionalSpace Empty :=
  propLogicVXPYTCAQVOBL _ _ _ factYN235X3CUN62 factYS45AFQ7GT7I (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (Empty)))
private theorem fact4QBIXPC4FX2K : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem factNBS4HH4MGIOT : T0Space Empty :=
  propLogic2ONNXVYZFURY _ _ fact4QBIXPC4FX2K (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
private theorem factKHZUZTZGFYTW : TotallySeparatedSpace Empty :=
  propLogicILAKSUV5ZV37 _ _ _ factJJJGCTDSFOYH factNBS4HH4MGIOT (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Empty)))
private theorem factK6OMSBUQEZPY : DiscreteTopology Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact4Z7QPQFI5O6P : TopologyByExample.ScatteredSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factK6OMSBUQEZPY (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Empty)))
private theorem fact5XTVFDJMPB2S : TopologyByExample.HasCountableDispersionSet Empty :=
  propLogic2ONNXVYZFURY _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Empty)))
private theorem factHIS6RGG7P47G : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact4OSVBRJZ3GUC : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem factMFA5B72KH4CY : Finite Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem factMPG5YROZ3UGD : CompactSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factMFA5B72KH4CY (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem factMBARHYC5MD2X : LocallyCompactSpace Empty :=
  propLogicILAKSUV5ZV37 _ _ _ factIO7OBSX32TDS factYN235X3CUN62 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (Empty)))
private theorem factCINIBL4LCTEP : SigmaCompactSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factMPG5YROZ3UGD (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Empty)))
private theorem factNW7CH6NV24NJ : ¬(¬ IsMeagre (Set.univ : Set Empty)) := TopologyByExample.EmptySpace.not_not_isMeagre_univ
private theorem fact2WWLCJR3WOH4 : ¬(TopologyByExample.HasIsolatedPoint Empty) :=
  propLogicHSOW4744KAQM _ _ factNW7CH6NV24NJ (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Empty)))
private theorem fact5EIQ76JSYJBX : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem factE2R7GAD6V63K : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factK6OMSBUQEZPY (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factACBWI53XB5FR : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h740 : (DiscreteTopology Empty) → (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) := by
      clear * -
      let X : Type _ := Empty
      intro h1
      let : DiscreteTopology Empty := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have h739 : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology Empty) (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) factK6OMSBUQEZPY h740
    exact h739
private theorem factYKGETDFLVPHN : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact6Z6LST4OLQFE : TopologyByExample.FiniteDimensionalSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factYKGETDFLVPHN (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Empty)))
private theorem factZCXD6Q2AYNXM : TopologyByExample.CountableDimensionalSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Empty)))
private theorem factBKPTESZ643DK : ParacompactSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factLBZSSLFZFEEO (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (Empty)))
private theorem factBUDPSC5TLGS2 : T2Space Empty :=
  propLogic2ONNXVYZFURY _ _ factLBZSSLFZFEEO (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact76HAVT62I76G : NormalSpace Empty :=
  propLogicNA4FZDH3CX7X _ _ _ factBKPTESZ643DK factBUDPSC5TLGS2 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (Empty)))
private theorem factKLEF3ATVJ7UV : TopologyByExample.WeaklyInfiniteDimensionalSpace Empty :=
  propLogicIRMZMUXRMMDI _ _ _ fact76HAVT62I76G fact6Z6LST4OLQFE (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Empty)))
private theorem factEQSG62R6TUD2 : TopologicalSpace.IsCompletelyMetrizableSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factK6OMSBUQEZPY (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Empty)))
private theorem factHK3RPXWNUK3U : SecondCountableTopology Empty :=
  propLogic2ONNXVYZFURY _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Empty)))
private theorem factDRKKOZH2DM64 : TopologicalSpace.SeparableSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factHK3RPXWNUK3U (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Empty)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTCMDR3GVDOCP : Nonempty TopologyByExample.PolishLineGap.Space := by
  have h762 : Nonempty TopologyByExample.PolishLineGap.Space := TopologyByExample.PolishLineGap.nonempty
  exact h762
private theorem factNMGAOLZ6OQPK : ¬(PreconnectedSpace (spWYAM7VG4F7ID)) :=
  have _h763 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h764 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact37LIIJXHJLMR : ¬(TopologyByExample.PathPreconnectedSpace (spWYAM7VG4F7ID)) :=
  have _h767 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h768 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factUHHHC2Y72GC7 : ¬(LocallyConnectedSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factI4VU4PAKGLRQ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factCIPZ2VBGK4PM : ¬(TopologyByExample.BiconnectedSpace (spWYAM7VG4F7ID)) :=
  propLogicHSOW4744KAQM _ _ factNMGAOLZ6OQPK (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spWYAM7VG4F7ID)))
private theorem factHGKOVVS4AYCY : T1Space (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.fact2LEAAROZZY5H Shared00.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factUO43IQKT2GXZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factGPDM7EXH4IYO («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factVNY3PQDNVSNS : ¬(TopologyByExample.HasDispersionPoint (spWYAM7VG4F7ID)) :=
  propLogicNXLAYIACK4BU _ _ _ factHGKOVVS4AYCY factUO43IQKT2GXZ (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spWYAM7VG4F7ID)))
private theorem factXSJ66SQCAWMM : ¬(TotallyDisconnectedSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMEXDZTHWFH25 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factDMMEIV5FNYOO : ¬(TotallySeparatedSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factGKNMWR6AHPAD («conditional_rule.sum-totally-separated» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factRF3K2F3ZU22A : ¬(ZeroDimensionalSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factAW7QQOHTJIQG («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact3V2I7PO2CBTB : ¬(TopologyByExample.ScatteredSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMEJPFJPMJ2OG («conditional_rule.sum-scattered» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact4CJ23JNKHUXE : ¬(DiscreteTopology (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factAL3MN2U5COSN («conditional_rule.sum-discrete» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factGR32G4VUC3JU : ¬(TopologyByExample.PunctiformSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factG4I3D4TPIC4F («conditional_rule.sum-punctiform» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factW3PH7TWQGXR5 : TopologyByExample.HasCountableDispersionSet (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJW5NDMFPZHIK Shared00.fact3KRTAGDIALHW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factAGEI77SOSWZR : ¬(ContractibleSpace (spWYAM7VG4F7ID)) :=
  propLogicHSOW4744KAQM _ _ fact37LIIJXHJLMR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spWYAM7VG4F7ID)))
private theorem fact46CSIC6FXFJX : ¬(TopologyByExample.FixedPointProperty (spWYAM7VG4F7ID)) :=
  propLogicBTI3WTX5LYSO _ _ factNMGAOLZ6OQPK (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spWYAM7VG4F7ID)))
private theorem factPKENMZMKR3TV : ¬(CompactSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factHNQ6NA5JVVIV («conditional_rule.sum-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factNHQYJPBJ4HEG : ¬(LocallyCompactSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factVNCAHRHHM5SJ («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factPOADAUPJHI5U : SigmaCompactSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factZ3QJPBEYCP2J Shared00.factC36UFTQHDI3D («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact57VAV6VWPSWW : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.PolishLineGap.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared00.factJUFWAKSWUEUX Shared00.factAW7QQOHTJIQG (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.PolishLineGap.Space)))
private theorem fact5QANSDPON6BO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spWYAM7VG4F7ID)) :=
  propLogic5AHXCUDKUIYD _ _ _ fact57VAV6VWPSWW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factWGMZRDTAQSYL : ¬(TopologyByExample.HasIsolatedPoint (spWYAM7VG4F7ID)) :=
  propLogicRHGOBAVQJMDQ _ _ _ Shared00.factP5FTKM7LQ4SR Shared00.factJWK5HB6SLX2M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factJJTFUA3MMVCW : ¬(TopologyByExample.HomogeneousSpace (spWYAM7VG4F7ID)) :=
  have _h811 : Nonempty TopologyByExample.PolishLineGap.Space := conditionTCMDR3GVDOCP
  have _h812 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicTFPEMK7M3Q2Y _ _ _ Shared00.factI4VU4PAKGLRQ Shared00.factMXZWGAOPM7Z6 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factPPWXZOQAPNSK : ¬(TopologyByExample.BihomogeneousSpace (spWYAM7VG4F7ID)) :=
  propLogicHSOW4744KAQM _ _ factJJTFUA3MMVCW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWYAM7VG4F7ID)))
private theorem fact6777PBSWYPNT : SecondCountableTopology (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.fact3F4H5ZNWUJQL Shared00.factMKMWRJW6O4OG («conditional_rule.sum-second-countable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factK25YOMJH2XZX : T2Space (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factACS4Y4VZI2NR Shared00.factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factW4OWQS4RY4NM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWYAM7VG4F7ID)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factPOADAUPJHI5U fact6777PBSWYPNT factK25YOMJH2XZX factNHQYJPBJ4HEG (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spWYAM7VG4F7ID)))
private theorem factPJ47AMEOZV2U : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWYAM7VG4F7ID)) :=
  propLogicHSOW4744KAQM _ _ factPPWXZOQAPNSK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWYAM7VG4F7ID)))
private theorem factURRLDQ3XGGFO : ¬(TopologyByExample.RigidSpace (spWYAM7VG4F7ID)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factSFT2JNXVBAWQ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factGWIVAACKJGHK : ¬(∃ o : LinearOrder (spWYAM7VG4F7ID), @OrderTopology (spWYAM7VG4F7ID) _ o.toPreorder) := TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
private theorem factSBB4RKPCWVUY : TopologyByExample.EmbeddableInRealLine (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJUFWAKSWUEUX Shared00.factCXLT2KSOIZ5H («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factOEDTTJDQXAVA : TopologyByExample.DimAtMostOneSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factVOUADKOVWGHI Shared00.factDQ6VXZR7LGYD («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factLQZIQAGUVS62 : TopologyByExample.FiniteDimensionalSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factKQFMCQGZHR7K Shared00.factA3VAMV4VKWC2 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factVPUPBHKAFOBJ : TopologyByExample.CountableDimensionalSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factS4YLZPQBBQMN Shared00.factNRKZDHSKALHY («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact7D5BHMNULIPU : TopologyByExample.WeaklyInfiniteDimensionalSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factSSECWSBONLEA Shared00.factQERQMLTT6EXC («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem factHTJYYKCIMTLC : TopologicalSpace.IsCompletelyMetrizableSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factTXJJR5DHJM6Q Shared00.factDRIPGJVWVZKG («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
private theorem fact3S6NFLHXGZ5U : TopologicalSpace.SeparableSpace (spWYAM7VG4F7ID) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factMTAIDHU6JRFV Shared00.factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (TopologyByExample.PolishLineGap.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQOFB5G26IOPK : Nonempty TopologyByExample.PolishInterlace.Space := by
  have h841 : Nonempty TopologyByExample.PolishInterlace.Space := TopologyByExample.PolishInterlace.nonempty
  exact h841
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h843 : Nonempty (ℕ → ℕ) := inferInstance
  exact h843
private theorem factQZDOQ7ZVKAZU : ¬(PreconnectedSpace (spCCZCC3BZ64RG)) :=
  have _h842 : Nonempty TopologyByExample.PolishInterlace.Space := conditionQOFB5G26IOPK
  have _h844 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem factO3J6MR2OSSOX : ¬(TopologyByExample.PathPreconnectedSpace (spCCZCC3BZ64RG)) :=
  have _h847 : Nonempty TopologyByExample.PolishInterlace.Space := conditionQOFB5G26IOPK
  have _h848 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem fact446XVJGBI2RD : ¬(TopologyByExample.BiconnectedSpace (spCCZCC3BZ64RG)) :=
  propLogicHSOW4744KAQM _ _ factQZDOQ7ZVKAZU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spCCZCC3BZ64RG)))
private theorem factMRW7S5SXDBMG : ¬(TopologyByExample.HasDispersionPoint (spCCZCC3BZ64RG)) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factLF2CSBS4XK7V Shared00.factYTM7FQCS5A6K (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spCCZCC3BZ64RG)))
private theorem factIHHZ6CRPB7SJ : ¬(ContractibleSpace (spCCZCC3BZ64RG)) :=
  propLogicHSOW4744KAQM _ _ factO3J6MR2OSSOX (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spCCZCC3BZ64RG)))
private theorem factQ37RZ2MUIR4T : ¬(TopologyByExample.FixedPointProperty (spCCZCC3BZ64RG)) :=
  propLogicBTI3WTX5LYSO _ _ factQZDOQ7ZVKAZU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spCCZCC3BZ64RG)))
private theorem factTEVBHCEHE63S : ¬(TopologyByExample.HomogeneousSpace (spCCZCC3BZ64RG)) :=
  have _h859 : Nonempty TopologyByExample.PolishInterlace.Space := conditionQOFB5G26IOPK
  have _h860 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared00.factEKCBP5OVQFS4 Shared00.factV7XBV4C2KWCK («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.PolishInterlace.Space)) (Y := (ℕ → ℕ)))
private theorem factRKUJH46GWN3L : ¬(TopologyByExample.BihomogeneousSpace (spCCZCC3BZ64RG)) :=
  propLogicHSOW4744KAQM _ _ factTEVBHCEHE63S (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCCZCC3BZ64RG)))
private theorem factGFVYHKWCGTQR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCCZCC3BZ64RG)) :=
  propLogicHSOW4744KAQM _ _ factRKUJH46GWN3L (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCCZCC3BZ64RG)))
private theorem factYGTAPXIRX7AC : ¬(PreconnectedSpace (spRLAJKOBJGMDV)) :=
  have _h867 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h868 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factNH5GZKSDORXK : ¬(TopologyByExample.PathPreconnectedSpace (spRLAJKOBJGMDV)) :=
  have _h871 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h872 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factA6NQOSH5SEDR : ¬(LocallyConnectedSpace (spRLAJKOBJGMDV)) :=
  have _h875 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h876 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.factQJ4LHUIIIZC5 («conditional_rule.product-locally-connected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3PRMMSXACC46 : ¬(TopologyByExample.BiconnectedSpace (spRLAJKOBJGMDV)) :=
  have _h879 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h880 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicAQEP42RROULG _ _ _ Shared00.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factF3VR5WX6GDOB : ¬(TopologyByExample.HasDispersionPoint (spRLAJKOBJGMDV)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXQ34OBROSKNZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spRLAJKOBJGMDV)) :=
  have _h885 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h886 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEWATEF2HCZK5 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5ML5ZPZFCNIY : ¬(TotallyDisconnectedSpace (spRLAJKOBJGMDV)) :=
  have _h889 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h890 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2JWGDBHIT6OK («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factK75NONWNBSSP : ¬(TotallySeparatedSpace (spRLAJKOBJGMDV)) :=
  have _h893 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h894 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact7D4WJVWALECT : ¬(ZeroDimensionalSpace (spRLAJKOBJGMDV)) :=
  have _h897 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h898 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact6Y6EU3P4MVYT («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact24XJUULHAJT3 : ¬(TopologyByExample.ScatteredSpace (spRLAJKOBJGMDV)) :=
  have _h901 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h902 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicEORSNBC7IGRK _ _ _ Shared00.factJD5JT2XTI5NX («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factG7FYXPRS56EB : ¬(DiscreteTopology (spRLAJKOBJGMDV)) :=
  have _h905 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared00.factNYP6UA476ECZ («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factGBOLFQTORGNA : ¬(TopologyByExample.PunctiformSpace (spRLAJKOBJGMDV)) :=
  have _h908 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h909 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factCYV47U7HKWUL («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factUR3KHNEG7W4X : ¬(TopologyByExample.HasCountableDispersionSet (spRLAJKOBJGMDV)) :=
  have _h912 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h913 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factKVOTFIS4NV56 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factAU4ETCTYWW7U : ¬(ContractibleSpace (spRLAJKOBJGMDV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSMBDSXYGEP7F : ¬(TopologyByExample.FixedPointProperty (spRLAJKOBJGMDV)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHYGWJCXSRQ6X : ¬(CompactSpace (spRLAJKOBJGMDV)) :=
  have _h920 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h921 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22XGVVTEKXEH : LocallyCompactSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD6VHW4RVWGLK factJ3C6TJWIOMQI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYI23YPLF5IUU : SigmaCompactSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factSEID3ZHK6EUD factLEA6FYF5HLOM (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYVIAE2D7LBUH : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRLAJKOBJGMDV)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared00.factDT647Q4HHE2V factZYGRJEHULI5G («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZPE7GXE3RYMQ : ¬(TopologyByExample.HasIsolatedPoint (spRLAJKOBJGMDV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKIQ4W7IIG2NV («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factRJQBS3WXKTWN : TopologyByExample.HomogeneousSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factHGPMQ6ALBPPA Shared00.fact54C2NL2RTFHL (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factRKLOP5IT3NHU : TopologyByExample.BihomogeneousSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDK2VU2T23QOX Shared00.factGM427PHMRZVR (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXXKTMSACLZ7Y : T2Space (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factSKNEE3JBF5W7 Shared00.factH734G6Z2BWRW (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factL7HKDX6URV34 : SecondCountableTopology (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQKYQHGSQS6WJ Shared00.factBJJKD27O2K5H (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSFVZ3AHQD3EF : RegularSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact64RFBAA7DS3F Shared00.factL5ASPYUE5NW2 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factNGETYOPN4KMB : TopologyByExample.WellFilteredSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factL5ASPYUE5NW2 (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3BPGTOWHEHI3 : BaireSpace (spRLAJKOBJGMDV) :=
  have _h945 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h946 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicG2J6RBBCFYJZ _ _ _ _ _ _ _ Shared00.fact5VFSHOWHY74B factJ3C6TJWIOMQI factNGETYOPN4KMB («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYGU5MKD3VTBW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRLAJKOBJGMDV)) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factXXKTMSACLZ7Y factL7HKDX6URV34 factRJQBS3WXKTWN factSFVZ3AHQD3EF fact3BPGTOWHEHI3 factGBOLFQTORGNA factA6NQOSH5SEDR (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (spRLAJKOBJGMDV)) (h7 := h7))
private theorem fact7S7ZNKH4GLJG : TopologyByExample.AdmitsTopologicalGroupStructure (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factXOBO2ILNO2ST Shared00.factLFXFDB237QQL (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factPXZOFV3VWOQU : ¬(TopologyByExample.RigidSpace (spRLAJKOBJGMDV)) :=
  have _h952 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h953 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factDEJUNFTCKNUD : ¬(∃ o : LinearOrder (spRLAJKOBJGMDV), @OrderTopology (spRLAJKOBJGMDV) _ o.toPreorder) :=
  have _h956 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h957 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared00.factXLRFNUYB2Q6F Shared00.factD35MTLQN3HHG («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5P6I4W2S5OSO : ¬(TopologyByExample.EmbeddableInRealLine (spRLAJKOBJGMDV)) :=
  have _h960 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h961 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicYVBQRYXDBRBZ _ _ _ factMZMPCG5ILSSS («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factHTD3BWVTJYQ5 : TopologyByExample.DimAtMostOneSpace (spRLAJKOBJGMDV) :=
  propLogicUBSD4IKVECTK _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV fact5EKG4PKVQEQF («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factBAUEFSFGAXQS : TopologyByExample.FiniteDimensionalSpace (spRLAJKOBJGMDV) :=
  propLogicLLY5JY722KXE _ _ _ _ _ _ _ _ Shared00.factRSWT63ZE73VV factSX367WUJSB4M («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact7EKJZPPPNVRX : TopologyByExample.CountableDimensionalSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHFYU5U3RL45 factQTWQBC6J6KKH (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factSU2FRPU25TV5 : NormalSpace (spRLAJKOBJGMDV) :=
  have _h971 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic4OFN7ABRPNTA _ _ _ Shared00.factRSWT63ZE73VV fact76GNAISUQQK6 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6F5C7XBH4FFV : TopologyByExample.WeaklyInfiniteDimensionalSpace (spRLAJKOBJGMDV) :=
  propLogicIRMZMUXRMMDI _ _ _ factSU2FRPU25TV5 factBAUEFSFGAXQS (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spRLAJKOBJGMDV)))
private theorem factNZLGHJ24SNJF : TopologicalSpace.IsCompletelyMetrizableSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factAYT723KE6FN7 Shared00.fact53A5U2KIMSCO (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factC5VBCPLCLGUE : TopologicalSpace.SeparableSpace (spRLAJKOBJGMDV) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factDA5EWWZ2Q4L7 Shared00.factDR4IJU3JCRNP (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factII6J7JR4YNY2 : PreconnectedSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.connected
private theorem factJUQTYDUBVDFE : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.rat
private theorem factJ5Z3SJK62SVN : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP2 :=
  propLogicOVQ5B3QYRHE2 _ _ factJUQTYDUBVDFE (fun _ ↦ «conditional_rule.rationally-acyclic-implies-path-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factUP5ROO62UMYC : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.cw
private theorem factYNLDUNYVK4KQ : LocallyConnectedSpace TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factUP5ROO62UMYC (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factOQJIAUWMTNSG : CompactSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.compact
private theorem factCTQOHK3JT5WD : T2Space TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factUP5ROO62UMYC (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.Wild.WRP2)))
private theorem factU2FBSQLQOLPC : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.orbits
private theorem fact756VQHIWYTAY : ¬(Subsingleton TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factU2FBSQLQOLPC (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factKJQGTFURKO3H : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Wild.WRP2) :=
  propLogicYIQJGPURAYZR _ _ _ _ factOQJIAUWMTNSG factCTQOHK3JT5WD fact756VQHIWYTAY (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.Wild.WRP2)))
private theorem factDI6FBTHSA47X : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factKJQGTFURKO3H (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factITN77WPWPA4N : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Wild.WRP2) :=
  propLogicCEAWPNL42FWE _ _ _ factJ5Z3SJK62SVN fact756VQHIWYTAY (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Wild.WRP2)))
private theorem factDYBRPM6CTZIN : ¬(TotallyDisconnectedSpace TopologyByExample.Wild.WRP2) :=
  propLogic35ABAMOZBBM3 _ _ _ factII6J7JR4YNY2 fact756VQHIWYTAY (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Wild.WRP2)))
private theorem factVQFCBDSN4PVX : ¬(TotallySeparatedSpace TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factDYBRPM6CTZIN (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact4C5IKISZKJZH : SigmaCompactSpace TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factOQJIAUWMTNSG (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Wild.WRP2)))
private theorem factISTPNC6WXHVC : LindelofSpace TopologyByExample.Wild.WRP2 :=
  propLogicOVQ5B3QYRHE2 _ _ fact4C5IKISZKJZH (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact55LXN2QJ4KY6 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG factU2FBSQLQOLPC (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factDT37QQVR6NEF : ¬(ZeroDimensionalSpace TopologyByExample.Wild.WRP2) :=
  propLogicHXGCY2TARWSJ _ _ _ factISTPNC6WXHVC fact55LXN2QJ4KY6 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.Wild.WRP2)))
private theorem factNO5TR446CEMS : T1Space TopologyByExample.Wild.WRP2 :=
  propLogicOVQ5B3QYRHE2 _ _ factCTQOHK3JT5WD (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Wild.WRP2)))
private theorem factTOTTTUM7OIM3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Wild.WRP2) :=
  propLogicPO62FX7M2V75 _ _ _ factNO5TR446CEMS factDYBRPM6CTZIN (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factNVDWMCS74DB4 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.hspace
private theorem fact7LEIVYQDAZDM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ factNVDWMCS74DB4 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WRP2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7NJQTJW52RSD : Nonempty TopologyByExample.Wild.WRP2 := by
  have h1011 : Nonempty TopologyByExample.Wild.WRP2 := inferInstance
  exact h1011
private theorem fact3O4AB5SGERYL : ¬(DiscreteTopology TopologyByExample.Wild.WRP2) :=
  have _h1012 : Nonempty TopologyByExample.Wild.WRP2 := condition7NJQTJW52RSD
  propLogicBTI3WTX5LYSO _ _ fact7LEIVYQDAZDM (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.Wild.WRP2)))
private theorem factAIE7BTMEJI2Q : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ factITN77WPWPA4N (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factORELED55P5XT : TopologicalSpace.MetrizableSpace TopologyByExample.Wild.WRP2 :=
  propLogicIRMZMUXRMMDI _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-metrizable» (X := (TopologyByExample.Wild.WRP2)))
private theorem factPHASH7F2VQOY : RegularSpace TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factORELED55P5XT (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.Wild.WRP2)))
private theorem factWT2ZB2JS6TBO : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Wild.WRP2) :=
  propLogicADI6QUMU4O5H _ _ _ _ _ fact4C5IKISZKJZH factPHASH7F2VQOY factNO5TR446CEMS fact55LXN2QJ4KY6 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact4V7IPQJR2ZK2 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.simply
private theorem factBQQ5RTBTHNRW : ¬(ContractibleSpace TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ fact4V7IPQJR2ZK2 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factG3CZSS4IKPQ2 : TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2 :=
  propLogicHKH22KNUGCMR _ _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG factJUQTYDUBVDFE (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WRP2)))
private theorem factWI3KG5DPSXYQ : LocallyCompactSpace TopologyByExample.Wild.WRP2 :=
  propLogicIRMZMUXRMMDI _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact2GFN2HM7OIUE : WeaklyLocallyCompactSpace TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factOQJIAUWMTNSG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Wild.WRP2)))
private theorem factTZ2V4FGAIYAM : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Wild.WRP2) :=
  have _h1031 : Nonempty TopologyByExample.Wild.WRP2 := condition7NJQTJW52RSD
  propLogic27A7SAUGIGCQ _ _ fact2GFN2HM7OIUE (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.Wild.WRP2)))
private theorem factBJYLOGTTE3XT : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Wild.WRP2) :=
  propLogic7P4VMALEVM6E _ _ _ factNO5TR446CEMS factNVDWMCS74DB4 (fun _ _ ↦ «conditional_rule.t1-isolated-implies-h-space» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact67VXAV73FAI6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factU2FBSQLQOLPC (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factZMG54KPQILST : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ fact67VXAV73FAI6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.WRP2)))
private theorem factM7S3H5W7ZUWH : TopologicalSpace.SeparableSpace TopologyByExample.Wild.WRP2 :=
  propLogicIRMZMUXRMMDI _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.Wild.WRP2)))
private theorem factBM2GTJLZ6N53 : SecondCountableTopology TopologyByExample.Wild.WRP2 :=
  propLogicB6XQEAJICZUX _ _ _ factORELED55P5XT factM7S3H5W7ZUWH (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Wild.WRP2)))
private theorem factJ46X7GUPKXP4 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Wild.WRP2) :=
  propLogicCEAWPNL42FWE _ _ _ factOQJIAUWMTNSG factU2FBSQLQOLPC (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factQZH7VJBYQRPO : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Wild.WRP2) :=
  propLogicNDFIW4KYMVYV _ _ _ factBM2GTJLZ6N53 factJ46X7GUPKXP4 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factVDBGEXBMYO5U : TopologyByExample.FiniteDimensionalSpace TopologyByExample.Wild.WRP2 :=
  propLogicIRMZMUXRMMDI _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (TopologyByExample.Wild.WRP2)))
private theorem factC4JCJGXFFORQ : ¬(TopologyByExample.RigidSpace TopologyByExample.Wild.WRP2) :=
  propLogicG4VBY5XOSE7O _ _ _ _ _ factUP5ROO62UMYC factII6J7JR4YNY2 factVDBGEXBMYO5U fact756VQHIWYTAY (fun _ _ _ h4 ↦ «conditional_rule.cw-complex-connected-finite-dimensional-not-subsingleton-implies-not-rigid» (X := (TopologyByExample.Wild.WRP2)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRNT6BACKCYNJ : ¬(∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) := by
  have h1053 : (∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) → (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) := by
    clear * -
    let X : Type _ := TopologyByExample.Wild.WRP2
    intro h1
    first
    | exact («conditional_rule.complete-linearly-orderable-implies-h-space» (X := X) (h1 := h1) : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2)
    | exact («conditional_rule.complete-linearly-orderable-implies-h-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2)
  have h1052 : ¬(∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) := propLogicHSOW4744KAQM (∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) factNVDWMCS74DB4 h1053
  exact h1052
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDN2V4BSNV4WA : ¬(∃ o : LinearOrder TopologyByExample.Wild.WRP2, @OrderTopology TopologyByExample.Wild.WRP2 _ o.toPreorder) := by
  have h1054 : Nonempty TopologyByExample.Wild.WRP2 := condition7NJQTJW52RSD
  have h1055 : (CompactSpace TopologyByExample.Wild.WRP2) → (∃ o : LinearOrder TopologyByExample.Wild.WRP2, @OrderTopology TopologyByExample.Wild.WRP2 _ o.toPreorder) → (∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) := by
    clear * - h1054
    let X : Type _ := TopologyByExample.Wild.WRP2
    let : Nonempty TopologyByExample.Wild.WRP2 := h1054
    intro h1 h2
    let : CompactSpace TopologyByExample.Wild.WRP2 := h1
    first
    | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := h2) : ∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2)
    | exact («conditional_rule.compact-linearly-orderable-implies-complete-linearly-orderable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : ∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2)
  have h1051 : ¬(∃ o : LinearOrder TopologyByExample.Wild.WRP2, @OrderTopology TopologyByExample.Wild.WRP2 _ o.toPreorder) := propLogic35ABAMOZBBM3 (CompactSpace TopologyByExample.Wild.WRP2) (∃ o : CompleteLinearOrder TopologyByExample.Wild.WRP2, letI := o; OrderTopology TopologyByExample.Wild.WRP2) (∃ o : LinearOrder TopologyByExample.Wild.WRP2, @OrderTopology TopologyByExample.Wild.WRP2 _ o.toPreorder) factOQJIAUWMTNSG factRNT6BACKCYNJ h1055
  exact h1051
private theorem factZA5V5QDSQT4V : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ fact55LXN2QJ4KY6 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (TopologyByExample.Wild.WRP2)))
private theorem factLZJWSP6FMKPB : TopologyByExample.CountableDimensionalSpace TopologyByExample.Wild.WRP2 :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factVDBGEXBMYO5U factBM2GTJLZ6N53 factPHASH7F2VQOY (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.Wild.WRP2)))
private theorem factGR5JKKYLBUHR : NormalSpace TopologyByExample.Wild.WRP2 :=
  propLogicB6XQEAJICZUX _ _ _ factOQJIAUWMTNSG factCTQOHK3JT5WD (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact3GJRUI27AJS2 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Wild.WRP2 :=
  propLogicIRMZMUXRMMDI _ _ _ factGR5JKKYLBUHR factVDBGEXBMYO5U (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.Wild.WRP2)))
private theorem factDXDEJYOVEALI : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Wild.WRP2 :=
  propLogicNA4FZDH3CX7X _ _ _ factORELED55P5XT fact2GFN2HM7OIUE (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.Wild.WRP2)))
-- 1100000000000000000000000000000: product(extended-topologists-sine-curve, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (PreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ContractibleSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), @OrderTopology ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)))) := ⟨factOQWSWJIHXQQ2, factMIXJVRTFYS6M, factKWCYPOVGN2CU, factH6EUF6LNOV7B, factNMLF4ZHJEX6V, factMZYTQOOSSJ7K, factSMBOASYPDB3F, factGRROQ65AVSQ4, factYBSD6B64XA6N, factUE5M2HLUXOX5, factCVUS5NL2VGRA, factCVJNXJCVYIKA, fact3PK37CETQ3X4, factHYYXMC3JN54M, factWLJ67SHJBAYZ, factQKUSM4ZV5IXP, fact7ALIC324JTKS, factHRWVHKFXGELV, factHNKXIENXSADB, fact2EVPHGLXJI4G, factTPAH3ISSJZIE, factAR3CW2JNAACX, factAD27ISLXK6K5, factIOITP365OYEG, fact65AUEK2C2IVD, factFBAC4OBLOE65, factMBLPZGRZA5QG, fact4KQYB2WSASOU, factQIKHIN44ESDH, fact7B4D47F5SVBI, factJUFX4WBBXUOM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (3 : Nat).testBit i.val) :=
  Core.mk_realises 3 (dec_true factOQWSWJIHXQQ2) (dec_true factMIXJVRTFYS6M) (dec_false factKWCYPOVGN2CU) (dec_false factH6EUF6LNOV7B) (dec_false factNMLF4ZHJEX6V) (dec_false factMZYTQOOSSJ7K) (dec_false factSMBOASYPDB3F) (dec_false factGRROQ65AVSQ4) (dec_false factYBSD6B64XA6N) (dec_false factUE5M2HLUXOX5) (dec_false factCVUS5NL2VGRA) (dec_false factCVJNXJCVYIKA) (dec_false fact3PK37CETQ3X4) (dec_false factHYYXMC3JN54M) (dec_false factWLJ67SHJBAYZ) (dec_false factQKUSM4ZV5IXP) (dec_false fact7ALIC324JTKS) (dec_false factHRWVHKFXGELV) (dec_false factHNKXIENXSADB) (dec_false fact2EVPHGLXJI4G) (dec_false factTPAH3ISSJZIE) (dec_false factAR3CW2JNAACX) (dec_false factAD27ISLXK6K5) (dec_false factIOITP365OYEG) (dec_false fact65AUEK2C2IVD) (dec_false factFBAC4OBLOE65) (dec_false factMBLPZGRZA5QG) (dec_false fact4KQYB2WSASOU) (dec_false factQIKHIN44ESDH) (dec_false fact7B4D47F5SVBI) (dec_false factJUFX4WBBXUOM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ExtendedTopologistsSineCurve) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨fact7LIDKG6ARWS7, factB6GNYAJO6NWK⟩, realises2⟩
-- 1000000000000001110011010000000: countable-power(dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (PreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (CompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (LocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder (ℕ → (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology (ℕ → (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → (TopologyByExample.DyadicSolenoid.Space)))) := ⟨factQCYZOEKGCN45, factZOSCLBZC7BZD, factHKDDVNAREBMV, factY3A65GGSEAZ7, factZTJAJTGX5AYU, factVUDCDVXSE752, factZ3P3S3WVT7KG, fact7ED747K5NGQY, factQJ5HVBVL7IXZ, factMO6RU47XPTCU, factSRKJM6JQDJSO, factQ6YD3WMSL6ZC, factMD2362BDW2E2, factAHSEM4NC3S2L, factAHYEVQMPTI67, factOUDAWU6I6G5Y, factNQXKLEU33VCM, factU3GHRA3Q24JP, factYYIK73CDCQTW, factZB2BRQ4TQ27B, factJDRVBYQHMXTR, factBZ4JVABOCZQE, factZIJRNHA7QMLB, factZVM2RIFROFLA, factXYSRAL3RJ7UX, factP4TVMMQ3CGW6, factE62N23TWCMCV, factADOW6T3O745D, fact3KPPPI26LU4R, factRF7AQ6QMFBJR, fact6ZHWLKRYSEL5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (ℕ → (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  Core.mk_realises 11763713 (dec_true factQCYZOEKGCN45) (dec_false factZOSCLBZC7BZD) (dec_false factHKDDVNAREBMV) (dec_false factY3A65GGSEAZ7) (dec_false factZTJAJTGX5AYU) (dec_false factVUDCDVXSE752) (dec_false factZ3P3S3WVT7KG) (dec_false fact7ED747K5NGQY) (dec_false factQJ5HVBVL7IXZ) (dec_false factMO6RU47XPTCU) (dec_false factSRKJM6JQDJSO) (dec_false factQ6YD3WMSL6ZC) (dec_false factMD2362BDW2E2) (dec_false factAHSEM4NC3S2L) (dec_false factAHYEVQMPTI67) (dec_true factOUDAWU6I6G5Y) (dec_true factNQXKLEU33VCM) (dec_true factU3GHRA3Q24JP) (dec_false factYYIK73CDCQTW) (dec_false factZB2BRQ4TQ27B) (dec_true factJDRVBYQHMXTR) (dec_true factBZ4JVABOCZQE) (dec_false factZIJRNHA7QMLB) (dec_true factZVM2RIFROFLA) (dec_false factXYSRAL3RJ7UX) (dec_false factP4TVMMQ3CGW6) (dec_false factE62N23TWCMCV) (dec_false factADOW6T3O745D) (dec_false fact3KPPPI26LU4R) (dec_false factRF7AQ6QMFBJR) (dec_false fact6ZHWLKRYSEL5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11763713 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨factPVATJL2CAYZR, factSZ3XDGJF5MHB⟩, realises47⟩
-- 0010000000000000110000000000111: hyperbolic-region
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(PreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyConnectedSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TotallySeparatedSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(DiscreteTopology TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion)) ∧ (¬(ContractibleSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.HyperbolicRegion)) ∧ (¬(CompactSpace TopologyByExample.HyperbolicRegion)) ∧ (LocallyCompactSpace TopologyByExample.HyperbolicRegion) ∧ (SigmaCompactSpace TopologyByExample.HyperbolicRegion) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HyperbolicRegion, @OrderTopology TopologyByExample.HyperbolicRegion _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.HyperbolicRegion) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HyperbolicRegion) := ⟨factS53QWKYS53J6, fact3VC6BR3I6WEM, factSZKC6TMGJPQI, factKD2LQPBSZLV4, factUGHDACOHO5KB, factHHCPEODCFMIU, fact5UUUBNPIZIRX, fact46HSIBXOAAZU, factGEH5Z64WDZJ2, factY4OBDYVD4DEJ, factRR4GPNAJAMP5, fact4SVEDV7647QU, factC5QQSQC4VY3A, factFOXHJKEWDR4T, factU23TG2EUSFVJ, fact6GIALPITUUYX, factL7MGNGX6DNQ3, factIC3EPULGRQIN, factVI5GZRZI5VAS, factJ3AD2KOSVXGT, fact2M5BE2I77GME, factOBG6X2PVFMK4, factVJWABB3U3RJC, factD3FXOTADFVEI, factUCBYZBAKNJJT, fact6MU3CWVUJAL5, factV5XYG4RNNC4A, fact6O5KBTNISNHK, factJSIVGXH7ZKIA, factZCCD34JD3ABF, fact6TMDMMVB3CUS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.HyperbolicRegion) = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  Core.mk_realises 1879244804 (dec_false factS53QWKYS53J6) (dec_false fact3VC6BR3I6WEM) (dec_true factSZKC6TMGJPQI) (dec_false factKD2LQPBSZLV4) (dec_false factUGHDACOHO5KB) (dec_false factHHCPEODCFMIU) (dec_false fact5UUUBNPIZIRX) (dec_false fact46HSIBXOAAZU) (dec_false factGEH5Z64WDZJ2) (dec_false factY4OBDYVD4DEJ) (dec_false factRR4GPNAJAMP5) (dec_false fact4SVEDV7647QU) (dec_false factC5QQSQC4VY3A) (dec_false factFOXHJKEWDR4T) (dec_false factU23TG2EUSFVJ) (dec_false fact6GIALPITUUYX) (dec_true factL7MGNGX6DNQ3) (dec_true factIC3EPULGRQIN) (dec_false factVI5GZRZI5VAS) (dec_false factJ3AD2KOSVXGT) (dec_false fact2M5BE2I77GME) (dec_false factOBG6X2PVFMK4) (dec_false factVJWABB3U3RJC) (dec_false factD3FXOTADFVEI) (dec_false factUCBYZBAKNJJT) (dec_false fact6MU3CWVUJAL5) (dec_false factV5XYG4RNNC4A) (dec_false fact6O5KBTNISNHK) (dec_true factJSIVGXH7ZKIA) (dec_true factZCCD34JD3ABF) (dec_true fact6TMDMMVB3CUS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879244804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HyperbolicRegion), inferInstance, ⟨factEX4S32ULBPSP, fact2PGPGXM73IS6⟩, realises75⟩
-- 0010000000001000110000000001111: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyConnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(ContractibleSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (LocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (SigmaCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), @OrderTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := ⟨factBH5D3YQPOGRP, factBUCCUVFITXV4, factUU22GGAWU625, factYXVGRSGI3CHC, factK7AYRADLWPGT, factW4TWLFB5JWZ2, factXHFNOTCRTWRK, fact7FJPP2K36AEV, factPAD4RWXWG7ZR, factEZQMPJWS3H5Y, factBPV4O3URHZ57, factL2CP5KBVEELA, factS74HZ4XCZ4EE, factVW2XLMCT5WFM, factKFAPFVJ4RUJI, factKFXTZGIDTIW2, factBKHFAX2NOJVE, factSN6EVQPMGEBW, factOY6MXMQGWRJN, fact2SUL7XWXYBGW, factPYZ32XOWES6J, factGCBL722XNJJG, factT6JGZTUUMEIZ, fact3662VDRNYEPO, factA52MWCRK26XW, factGU7IASWV4FBV, factEE2FVOGWZKLW, factVF2REI2XTI52, factGAFALCTXYAMM, factWXBFFHJRTAOE, factUDO6RRKPYAVH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  Core.mk_realises 2013466628 (dec_false factBH5D3YQPOGRP) (dec_false factBUCCUVFITXV4) (dec_true factUU22GGAWU625) (dec_false factYXVGRSGI3CHC) (dec_false factK7AYRADLWPGT) (dec_false factW4TWLFB5JWZ2) (dec_false factXHFNOTCRTWRK) (dec_false fact7FJPP2K36AEV) (dec_false factPAD4RWXWG7ZR) (dec_false factEZQMPJWS3H5Y) (dec_false factBPV4O3URHZ57) (dec_false factL2CP5KBVEELA) (dec_true factS74HZ4XCZ4EE) (dec_false factVW2XLMCT5WFM) (dec_false factKFAPFVJ4RUJI) (dec_false factKFXTZGIDTIW2) (dec_true factBKHFAX2NOJVE) (dec_true factSN6EVQPMGEBW) (dec_false factOY6MXMQGWRJN) (dec_false fact2SUL7XWXYBGW) (dec_false factPYZ32XOWES6J) (dec_false factGCBL722XNJJG) (dec_false factT6JGZTUUMEIZ) (dec_false fact3662VDRNYEPO) (dec_false factA52MWCRK26XW) (dec_false factGU7IASWV4FBV) (dec_false factEE2FVOGWZKLW) (dec_true factVF2REI2XTI52) (dec_true factGAFALCTXYAMM) (dec_true factWXBFFHJRTAOE) (dec_true factUDO6RRKPYAVH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466628 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, ⟨factYTPMR4VA5OA7, fact5ZZPN34YUCYC⟩, realises114⟩
-- 1100000000001001110000000001111: extended-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (PreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (CompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ExtendedTopologistsSineCurve, @OrderTopology TopologyByExample.ExtendedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ExtendedTopologistsSineCurve) := ⟨factCRCF4RK7HBBM, factTUKVVLNDXHDT, factRG653U5ZAPM3, factXJIS3OJUREN6, factAVCHDH6DWLKO, fact3BVBSU5L2MDR, fact3VITVK3INOFI, factMFDDI35DL655, factTONFJ5KNHEVR, factYDXK5P4DH2X5, factLSQCFFZQEBBK, factV2NK6LJOSE6L, factNGODXABLRVBN, fact3ANTDYDHCOBB, factQKNLNYRRUVJG, factQIZWYXWEWTBU, factGYJHRJ5CCO75, factSGUWC73MZWDA, fact4BOBERLA3EXD, factP6QE4PJCGEGK, factWU76WT6VL52X, factO7DJEONOR62S, factJSEVC44NTUZV, factPFXXHDPG3LYJ, factAV4MOGVI45KT, factC2DWXDMYFRCW, factZIWUIH2RAWLS, fact4EPTAMMDY5LI, factVV7TE7S3IEEU, factP6XPWCF2SH2M, factBRRNNGYNYHNQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow (TopologyByExample.ExtendedTopologistsSineCurve) = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  Core.mk_realises 2013499395 (dec_true factCRCF4RK7HBBM) (dec_true factTUKVVLNDXHDT) (dec_false factRG653U5ZAPM3) (dec_false factXJIS3OJUREN6) (dec_false factAVCHDH6DWLKO) (dec_false fact3BVBSU5L2MDR) (dec_false fact3VITVK3INOFI) (dec_false factMFDDI35DL655) (dec_false factTONFJ5KNHEVR) (dec_false factYDXK5P4DH2X5) (dec_false factLSQCFFZQEBBK) (dec_false factV2NK6LJOSE6L) (dec_true factNGODXABLRVBN) (dec_false fact3ANTDYDHCOBB) (dec_false factQKNLNYRRUVJG) (dec_true factQIZWYXWEWTBU) (dec_true factGYJHRJ5CCO75) (dec_true factSGUWC73MZWDA) (dec_false fact4BOBERLA3EXD) (dec_false factP6QE4PJCGEGK) (dec_false factWU76WT6VL52X) (dec_false factO7DJEONOR62S) (dec_false factJSEVC44NTUZV) (dec_false factPFXXHDPG3LYJ) (dec_false factAV4MOGVI45KT) (dec_false factC2DWXDMYFRCW) (dec_false factZIWUIH2RAWLS) (dec_true fact4EPTAMMDY5LI) (dec_true factVV7TE7S3IEEU) (dec_true factP6XPWCF2SH2M) (dec_true factBRRNNGYNYHNQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013499395 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ExtendedTopologistsSineCurve), inferInstance, ⟨factJNPOV3EKVUS4, fact6XBZMUGTOSUJ⟩, realises118⟩
-- 1000000000001011110000000001111: closed-topologists-sine-curve
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (PreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(DiscreteTopology TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(ContractibleSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ClosedTopologistsSineCurve) ∧ (CompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (LocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (SigmaCompactSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ClosedTopologistsSineCurve)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ClosedTopologistsSineCurve, @OrderTopology TopologyByExample.ClosedTopologistsSineCurve _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosedTopologistsSineCurve)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ClosedTopologistsSineCurve) := ⟨factFLFHNYHZBA7N, factOXBLDWIH7ZZV, factGHOQX62IHBVE, factJIIWYX6OX6GO, fact2OCV6CBYEXAC, factEHUAMRRN2M73, factSENC5XHNQ5EZ, factT2A5X2A455T4, factZ45VB5ZY2PAA, factKM57J2Z3OGH3, factPLSNMJAQ5CXF, factBVK2PHK6EFWT, factUHJXBIL7QYNZ, factQKWAYYVFQ4VX, factJY6SOGUBET6P, fact4UUIUWUXDFBL, fact736KIERENERH, factUHR6V2QMLNWS, factSBUOFIVR6OSO, factHKYV76E7EH25, fact5VNCJXYTISOO, factGPOOV2JFD5M5, factB63QTWUZNF27, factKD2HTAMSM67F, factRRO2GBCNXMTG, factFOTVBYUZJU5K, factRSD3DNU74BP3, fact66U5BQQD6RYG, factQPESVIDAFDJZ, factNWRIRCIAP26O, factT566YM3XYWMC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow (TopologyByExample.ClosedTopologistsSineCurve) = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  Core.mk_realises 2013515777 (dec_true factFLFHNYHZBA7N) (dec_false factOXBLDWIH7ZZV) (dec_false factGHOQX62IHBVE) (dec_false factJIIWYX6OX6GO) (dec_false fact2OCV6CBYEXAC) (dec_false factEHUAMRRN2M73) (dec_false factSENC5XHNQ5EZ) (dec_false factT2A5X2A455T4) (dec_false factZ45VB5ZY2PAA) (dec_false factKM57J2Z3OGH3) (dec_false factPLSNMJAQ5CXF) (dec_false factBVK2PHK6EFWT) (dec_true factUHJXBIL7QYNZ) (dec_false factQKWAYYVFQ4VX) (dec_true factJY6SOGUBET6P) (dec_true fact4UUIUWUXDFBL) (dec_true fact736KIERENERH) (dec_true factUHR6V2QMLNWS) (dec_false factSBUOFIVR6OSO) (dec_false factHKYV76E7EH25) (dec_false fact5VNCJXYTISOO) (dec_false factGPOOV2JFD5M5) (dec_false factB63QTWUZNF27) (dec_false factKD2HTAMSM67F) (dec_false factRRO2GBCNXMTG) (dec_false factFOTVBYUZJU5K) (dec_false factRSD3DNU74BP3) (dec_true fact66U5BQQD6RYG) (dec_true factQPESVIDAFDJZ) (dec_true factNWRIRCIAP26O) (dec_true factT566YM3XYWMC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013515777 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedTopologistsSineCurve), inferInstance, ⟨fact772J74EK4QDN, factWC4CRPLRFIKG⟩, realises122⟩
-- 1000000000000001110011010001111: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(ContractibleSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (SigmaCompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DyadicSolenoid.Space, @OrderTopology TopologyByExample.DyadicSolenoid.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DyadicSolenoid.Space) := ⟨Shared00.factO5X6XJ6GJDOF, Shared00.factO64FDBHVQW7D, Shared00.factQJ4LHUIIIZC5, Shared00.factGR4LQJNUTVAW, Shared00.factXB27OBEESSPN, Shared00.factEWATEF2HCZK5, Shared00.fact2JWGDBHIT6OK, Shared00.fact5YVVCS5Y5E6L, Shared00.fact6Y6EU3P4MVYT, Shared00.factJD5JT2XTI5NX, Shared00.factNYP6UA476ECZ, Shared00.factCYV47U7HKWUL, Shared00.factKVOTFIS4NV56, Shared00.factGCHUUDOQK63Y, Shared00.factGQ73TLBJFTQH, Shared00.factXLRFNUYB2Q6F, factJ3C6TJWIOMQI, factLEA6FYF5HLOM, factZYGRJEHULI5G, Shared00.factKIQ4W7IIG2NV, Shared00.fact54C2NL2RTFHL, Shared00.factGM427PHMRZVR, factMNA3O55LJPIY, Shared00.factLFXFDB237QQL, Shared00.factGGSE5TACYWXR, Shared00.factD35MTLQN3HHG, factMZMPCG5ILSSS, fact5EKG4PKVQEQF, factSX367WUJSB4M, factQTWQBC6J6KKH, factPD3IGQKRER4Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  Core.mk_realises 2025029633 (dec_true Shared00.factO5X6XJ6GJDOF) (dec_false Shared00.factO64FDBHVQW7D) (dec_false Shared00.factQJ4LHUIIIZC5) (dec_false Shared00.factGR4LQJNUTVAW) (dec_false Shared00.factXB27OBEESSPN) (dec_false Shared00.factEWATEF2HCZK5) (dec_false Shared00.fact2JWGDBHIT6OK) (dec_false Shared00.fact5YVVCS5Y5E6L) (dec_false Shared00.fact6Y6EU3P4MVYT) (dec_false Shared00.factJD5JT2XTI5NX) (dec_false Shared00.factNYP6UA476ECZ) (dec_false Shared00.factCYV47U7HKWUL) (dec_false Shared00.factKVOTFIS4NV56) (dec_false Shared00.factGCHUUDOQK63Y) (dec_false Shared00.factGQ73TLBJFTQH) (dec_true Shared00.factXLRFNUYB2Q6F) (dec_true factJ3C6TJWIOMQI) (dec_true factLEA6FYF5HLOM) (dec_false factZYGRJEHULI5G) (dec_false Shared00.factKIQ4W7IIG2NV) (dec_true Shared00.fact54C2NL2RTFHL) (dec_true Shared00.factGM427PHMRZVR) (dec_false factMNA3O55LJPIY) (dec_true Shared00.factLFXFDB237QQL) (dec_false Shared00.factGGSE5TACYWXR) (dec_false Shared00.factD35MTLQN3HHG) (dec_false factMZMPCG5ILSSS) (dec_true fact5EKG4PKVQEQF) (dec_true factSX367WUJSB4M) (dec_true factQTWQBC6J6KKH) (dec_true factPD3IGQKRER4Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2025029633 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, ⟨Shared00.fact53A5U2KIMSCO, Shared00.factDR4IJU3JCRNP⟩, realises150⟩
-- 1110000000001100110000000111111: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HasCountableDispersionSet (Set.Ico (0 : ℝ) 1)) ∧ (ContractibleSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.DimAtMostOneSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.FiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (Set.Ico (0 : ℝ) 1)) := ⟨Shared00.fact3L6H6WHKYNVI, Shared00.factM3M7SFLNNL4D, Shared00.factL3SHIYNEOITV, factKPZAHT4FU3YX, factLOKKYZ75Q5H2, Shared00.fact5FE27C2HDAY3, Shared00.factC5YUUAMOYNAQ, Shared00.factMDCVDWSWHDWX, Shared00.fact2UPJVHSH2MDN, Shared00.factA6FEQK2X7C3L, Shared00.factSWEKIUFRWEIB, Shared00.factI2UAASIIP3MN, Shared00.factXJ2SWJVUYCIL, factXS57GFZBJBBF, Shared00.factEI6OMLV4HYPQ, Shared00.factUDBW52A4RULK, Shared00.factQAQGCL5UB5RH, Shared00.fact2CRRK2V44S2R, Shared00.factTUP2ARYO5GNJ, Shared00.factB2OSXMXX27C5, Shared00.factW7YH2WZ4QIHJ, Shared00.fact2W7GEV4TXFLB, Shared00.factZOWNJIZNXCIA, factZQP3QOZDY2IH, Shared00.factATWLAYESSI2X, Shared00.factZRAYCV5DZFYL, Shared00.factCZ72Q7INLM26, Shared00.factKJRK375G3GW4, Shared00.factBAW2HY7PURIN, Shared00.factLWWZ5N7IBWEL, Shared00.fact2N6RJ44S452P⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  Core.mk_realises 2114138119 (dec_true Shared00.fact3L6H6WHKYNVI) (dec_true Shared00.factM3M7SFLNNL4D) (dec_true Shared00.factL3SHIYNEOITV) (dec_false factKPZAHT4FU3YX) (dec_false factLOKKYZ75Q5H2) (dec_false Shared00.fact5FE27C2HDAY3) (dec_false Shared00.factC5YUUAMOYNAQ) (dec_false Shared00.factMDCVDWSWHDWX) (dec_false Shared00.fact2UPJVHSH2MDN) (dec_false Shared00.factA6FEQK2X7C3L) (dec_false Shared00.factSWEKIUFRWEIB) (dec_false Shared00.factI2UAASIIP3MN) (dec_true Shared00.factXJ2SWJVUYCIL) (dec_true factXS57GFZBJBBF) (dec_false Shared00.factEI6OMLV4HYPQ) (dec_false Shared00.factUDBW52A4RULK) (dec_true Shared00.factQAQGCL5UB5RH) (dec_true Shared00.fact2CRRK2V44S2R) (dec_false Shared00.factTUP2ARYO5GNJ) (dec_false Shared00.factB2OSXMXX27C5) (dec_false Shared00.factW7YH2WZ4QIHJ) (dec_false Shared00.fact2W7GEV4TXFLB) (dec_false Shared00.factZOWNJIZNXCIA) (dec_false factZQP3QOZDY2IH) (dec_false Shared00.factATWLAYESSI2X) (dec_true Shared00.factZRAYCV5DZFYL) (dec_true Shared00.factCZ72Q7INLM26) (dec_true Shared00.factKJRK375G3GW4) (dec_true Shared00.factBAW2HY7PURIN) (dec_true Shared00.factLWWZ5N7IBWEL) (dec_true Shared00.fact2N6RJ44S452P)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114138119 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared00.factREV4H6YGSS2R, Shared00.factLQTRWRZX3WAM⟩, realises162⟩
-- 0010000000001000110100000111111: reciprocal-sequence-and-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(PreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ ⊕ unitInterval))) ∧ (LocallyConnectedSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (ℕ ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (ℕ ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ ⊕ unitInterval))) ∧ (¬(DiscreteTopology (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ ⊕ unitInterval)) ∧ (¬(ContractibleSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ ⊕ unitInterval))) ∧ (¬(CompactSpace (ℕ ⊕ unitInterval))) ∧ (LocallyCompactSpace (ℕ ⊕ unitInterval)) ∧ (SigmaCompactSpace (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ ⊕ unitInterval))) ∧ (TopologyByExample.HasIsolatedPoint (ℕ ⊕ unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (ℕ ⊕ unitInterval))) ∧ (∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ ⊕ unitInterval)) := ⟨factLMKQKRTVCIJ3, factBKJ5ZENRHJ7B, factHCRCYCBV4Z5X, factLAUXRJYD7T3F, factDC34Q2EXSGSA, factLOQKICHNO6O2, factDUSJ63PZZKWC, fact2LYVUGL6KBKU, factYWR44MT5RNTF, factA2G37SZNGACV, fact7LOM2OBW47EW, factHEP3MJFT77CA, factKOWSITUM4V5G, fact7NDEV73HIYFY, fact7ZQZHRR5PNNL, fact26ZB4I7DBMXB, factE5IY7OGZXTR5, fact4HYFONKICI3R, factWPEJ6LGJAH5P, factEXHJCOBMHYZA, factR7CJN4JG7M3B, factKOVG3CLMMEZW, factYRXFCWRMGXLJ, factBXNIXEHWKHO7, factUVJGLPYNO6TF, fact2UOFCAKDVGZV, factT5KSVFNETOUX, factB52QGBD7VUDM, factWF75LEQJ2U7E, factAVH5S4D5BXXV, factUGSWSYKMTA7F⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (ℕ ⊕ unitInterval) = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  Core.mk_realises 2114654212 (dec_false factLMKQKRTVCIJ3) (dec_false factBKJ5ZENRHJ7B) (dec_true factHCRCYCBV4Z5X) (dec_false factLAUXRJYD7T3F) (dec_false factDC34Q2EXSGSA) (dec_false factLOQKICHNO6O2) (dec_false factDUSJ63PZZKWC) (dec_false fact2LYVUGL6KBKU) (dec_false factYWR44MT5RNTF) (dec_false factA2G37SZNGACV) (dec_false fact7LOM2OBW47EW) (dec_false factHEP3MJFT77CA) (dec_true factKOWSITUM4V5G) (dec_false fact7NDEV73HIYFY) (dec_false fact7ZQZHRR5PNNL) (dec_false fact26ZB4I7DBMXB) (dec_true factE5IY7OGZXTR5) (dec_true fact4HYFONKICI3R) (dec_false factWPEJ6LGJAH5P) (dec_true factEXHJCOBMHYZA) (dec_false factR7CJN4JG7M3B) (dec_false factKOVG3CLMMEZW) (dec_false factYRXFCWRMGXLJ) (dec_false factBXNIXEHWKHO7) (dec_false factUVJGLPYNO6TF) (dec_true fact2UOFCAKDVGZV) (dec_true factT5KSVFNETOUX) (dec_true factB52QGBD7VUDM) (dec_true factWF75LEQJ2U7E) (dec_true factAVH5S4D5BXXV) (dec_true factUGSWSYKMTA7F)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114654212 : Nat).testBit i.val) :=
  ⟨(ℕ ⊕ unitInterval), inferInstance, ⟨factSY6RPV42BEKX, factQCH6HCYQDQGI⟩, realises169⟩
-- 0010000000001000110011110111111: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℝ ⊕ ℝ))) ∧ (LocallyConnectedSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ))) ∧ (¬(TotallySeparatedSpace (ℝ ⊕ ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ ⊕ ℝ))) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ)) ∧ (¬(ContractibleSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ ⊕ ℝ))) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (LocallyCompactSpace (ℝ ⊕ ℝ)) ∧ (SigmaCompactSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ))) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ)) := ⟨factLVEMYTBIQ26Y, factMONSZJHGBEOX, factOLNGXO54CL67, factYBANSSSQ33GI, factIQWNMHFFMTDV, factP4MANO2CO77F, factITIRB3QC5GHT, factA5FABNR5EQOZ, factYNJNNXC22XXO, factWF5AZWLM6LXD, factX2OEBAQOSGBN, factPJ2HNWC4DC27, factQENS2XQHWNJP, fact4LC46U7NFJ3E, factML2RQAB77ZQQ, factTYFTCGADRKQ6, fact3EEKCIEUHQH6, factUM5VNQ3SMBPI, factEOD4W4AP4NV2, factJWW6BRAAP4DW, factW6TS4AXLKZ7I, factHJI7UOLWHZW5, factVIFHJ2UV4YAL, factSMHWKAWIE5FM, factQXGHOHG7QR2S, factCUNFSQXLTEWA, factWHDVOZJDJSIB, factV6XW5YGRO2BY, fact7SI6YET6EVA4, factOIRHZ5GUQ523, factVSEJDQS2U3HU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  Core.mk_realises 2129858564 (dec_false factLVEMYTBIQ26Y) (dec_false factMONSZJHGBEOX) (dec_true factOLNGXO54CL67) (dec_false factYBANSSSQ33GI) (dec_false factIQWNMHFFMTDV) (dec_false factP4MANO2CO77F) (dec_false factITIRB3QC5GHT) (dec_false factA5FABNR5EQOZ) (dec_false factYNJNNXC22XXO) (dec_false factWF5AZWLM6LXD) (dec_false factX2OEBAQOSGBN) (dec_false factPJ2HNWC4DC27) (dec_true factQENS2XQHWNJP) (dec_false fact4LC46U7NFJ3E) (dec_false factML2RQAB77ZQQ) (dec_false factTYFTCGADRKQ6) (dec_true fact3EEKCIEUHQH6) (dec_true factUM5VNQ3SMBPI) (dec_false factEOD4W4AP4NV2) (dec_false factJWW6BRAAP4DW) (dec_true factW6TS4AXLKZ7I) (dec_true factHJI7UOLWHZW5) (dec_true factVIFHJ2UV4YAL) (dec_true factSMHWKAWIE5FM) (dec_false factQXGHOHG7QR2S) (dec_true factCUNFSQXLTEWA) (dec_true factWHDVOZJDJSIB) (dec_true factV6XW5YGRO2BY) (dec_true fact7SI6YET6EVA4) (dec_true factOIRHZ5GUQ523) (dec_true factVSEJDQS2U3HU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129858564 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, ⟨factJ66L5U4IV22G, factHDV4EWMKY2RJ⟩, realises182⟩
-- 1111011111111001111011101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness189 : (PreconnectedSpace Empty) ∧ (TopologyByExample.PathPreconnectedSpace Empty) ∧ (LocallyConnectedSpace Empty) ∧ (TopologyByExample.BiconnectedSpace Empty) ∧ (¬(TopologyByExample.HasDispersionPoint Empty)) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Empty) ∧ (TotallyDisconnectedSpace Empty) ∧ (TotallySeparatedSpace Empty) ∧ (ZeroDimensionalSpace Empty) ∧ (TopologyByExample.ScatteredSpace Empty) ∧ (DiscreteTopology Empty) ∧ (TopologyByExample.PunctiformSpace Empty) ∧ (TopologyByExample.HasCountableDispersionSet Empty) ∧ (¬(ContractibleSpace Empty)) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (CompactSpace Empty) ∧ (LocallyCompactSpace Empty) ∧ (SigmaCompactSpace Empty) ∧ (TopologyByExample.NowhereLocallyCompactSpace Empty) ∧ (¬(TopologyByExample.HasIsolatedPoint Empty)) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.RigidSpace Empty) ∧ (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.FiniteDimensionalSpace Empty) ∧ (TopologyByExample.CountableDimensionalSpace Empty) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Empty) := ⟨fact446MT3KNFPDZ, factIPJOOULR7C7X, factIO7OBSX32TDS, fact7KR5ETIWFP2Z, fact4QBSN77MCMV4, fact6HTRILYVU7NS, factPJG27JPF2W22, factKHZUZTZGFYTW, factJJJGCTDSFOYH, fact4Z7QPQFI5O6P, factK6OMSBUQEZPY, factCM3WUN7MXNWK, fact5XTVFDJMPB2S, factHIS6RGG7P47G, fact4OSVBRJZ3GUC, factMPG5YROZ3UGD, factMBARHYC5MD2X, factCINIBL4LCTEP, factYS45AFQ7GT7I, fact2WWLCJR3WOH4, fact5Y2P4WCE7JEC, fact5EIQ76JSYJBX, factE2R7GAD6V63K, factOIJLIO5VY4YO, fact4QBIXPC4FX2K, factACBWI53XB5FR, factYN235X3CUN62, factYKGETDFLVPHN, fact6Z6LST4OLQFE, factZCXD6Q2AYNXM, factKLEF3ATVJ7UV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises189 : Core.studyRow (Empty) = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  Core.mk_realises 2138546159 (dec_true fact446MT3KNFPDZ) (dec_true factIPJOOULR7C7X) (dec_true factIO7OBSX32TDS) (dec_true fact7KR5ETIWFP2Z) (dec_false fact4QBSN77MCMV4) (dec_true fact6HTRILYVU7NS) (dec_true factPJG27JPF2W22) (dec_true factKHZUZTZGFYTW) (dec_true factJJJGCTDSFOYH) (dec_true fact4Z7QPQFI5O6P) (dec_true factK6OMSBUQEZPY) (dec_true factCM3WUN7MXNWK) (dec_true fact5XTVFDJMPB2S) (dec_false factHIS6RGG7P47G) (dec_false fact4OSVBRJZ3GUC) (dec_true factMPG5YROZ3UGD) (dec_true factMBARHYC5MD2X) (dec_true factCINIBL4LCTEP) (dec_true factYS45AFQ7GT7I) (dec_false fact2WWLCJR3WOH4) (dec_true fact5Y2P4WCE7JEC) (dec_true fact5EIQ76JSYJBX) (dec_true factE2R7GAD6V63K) (dec_false factOIJLIO5VY4YO) (dec_true fact4QBIXPC4FX2K) (dec_true factACBWI53XB5FR) (dec_true factYN235X3CUN62) (dec_true factYKGETDFLVPHN) (dec_true fact6Z6LST4OLQFE) (dec_true factZCXD6Q2AYNXM) (dec_true factKLEF3ATVJ7UV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow189 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2138546159 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, ⟨factEQSG62R6TUD2, factDRKKOZH2DM64⟩, realises189⟩
-- 0000000000001000010000000011111: reciprocal-deletion-plus-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness226 : (¬(PreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(ContractibleSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(CompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (SigmaCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval)) := ⟨factNMGAOLZ6OQPK, fact37LIIJXHJLMR, factUHHHC2Y72GC7, factCIPZ2VBGK4PM, factVNY3PQDNVSNS, factUO43IQKT2GXZ, factXSJ66SQCAWMM, factDMMEIV5FNYOO, factRF3K2F3ZU22A, fact3V2I7PO2CBTB, fact4CJ23JNKHUXE, factGR32G4VUC3JU, factW3PH7TWQGXR5, factAGEI77SOSWZR, fact46CSIC6FXFJX, factPKENMZMKR3TV, factNHQYJPBJ4HEG, factPOADAUPJHI5U, fact5QANSDPON6BO, factWGMZRDTAQSYL, factJJTFUA3MMVCW, factPPWXZOQAPNSK, factW4OWQS4RY4NM, factPJ47AMEOZV2U, factURRLDQ3XGGFO, factGWIVAACKJGHK, factSBB4RKPCWVUY, factOEDTTJDQXAVA, factLQZIQAGUVS62, factVPUPBHKAFOBJ, fact7D5BHMNULIPU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises226 : Core.studyRow (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  Core.mk_realises 2080509952 (dec_false factNMGAOLZ6OQPK) (dec_false fact37LIIJXHJLMR) (dec_false factUHHHC2Y72GC7) (dec_false factCIPZ2VBGK4PM) (dec_false factVNY3PQDNVSNS) (dec_false factUO43IQKT2GXZ) (dec_false factXSJ66SQCAWMM) (dec_false factDMMEIV5FNYOO) (dec_false factRF3K2F3ZU22A) (dec_false fact3V2I7PO2CBTB) (dec_false fact4CJ23JNKHUXE) (dec_false factGR32G4VUC3JU) (dec_true factW3PH7TWQGXR5) (dec_false factAGEI77SOSWZR) (dec_false fact46CSIC6FXFJX) (dec_false factPKENMZMKR3TV) (dec_false factNHQYJPBJ4HEG) (dec_true factPOADAUPJHI5U) (dec_false fact5QANSDPON6BO) (dec_false factWGMZRDTAQSYL) (dec_false factJJTFUA3MMVCW) (dec_false factPPWXZOQAPNSK) (dec_false factW4OWQS4RY4NM) (dec_false factPJ47AMEOZV2U) (dec_false factURRLDQ3XGGFO) (dec_false factGWIVAACKJGHK) (dec_true factSBB4RKPCWVUY) (dec_true factOEDTTJDQXAVA) (dec_true factLQZIQAGUVS62) (dec_true factVPUPBHKAFOBJ) (dec_true fact7D5BHMNULIPU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow226 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080509952 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishLineGap.Space ⊕ unitInterval), inferInstance, ⟨factHTJYYKCIMTLC, fact3S6NFLHXGZ5U⟩, realises226⟩
-- 0000000000001000000000000011111: interlaced-intervals-plus-baire
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (¬(PreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ))) := ⟨factQZDOQ7ZVKAZU, factO3J6MR2OSSOX, Shared00.factUV3TOEB6KLUL, fact446XVJGBI2RD, factMRW7S5SXDBMG, Shared00.factYTM7FQCS5A6K, Shared00.factHTG33LM6VMRO, Shared00.factK5V4R56LG2FC, Shared00.factSASMRXT6UKFH, Shared00.factSO6JIPERWG2T, Shared00.fact75PHURLT57VU, Shared00.factBFQHTGTXRL6P, Shared00.factCUCH2GSIAJCO, factIHHZ6CRPB7SJ, factQ37RZ2MUIR4T, Shared00.fact7B7T2TW7IBI2, Shared00.factYOHC5NEGOTZE, Shared00.factFSQNXF5PMDDY, Shared00.fact27KK2WTTAGCQ, Shared00.factLGGORL2LBYP6, factTEVBHCEHE63S, factRKUJH46GWN3L, Shared00.factMKBSTIOS4VAT, factGFVYHKWCGTQR, Shared00.factCZ2D7T724YXS, Shared00.factBU7RQL6FC3YB, Shared00.factTASCH7RM6CQX, Shared00.factSJBT243W7U5S, Shared00.fact2IW6XF76QA2K, Shared00.factHGYRIR5G5GA5, Shared00.factD6PHOVLEOKQ3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  Core.mk_realises 2080378880 (dec_false factQZDOQ7ZVKAZU) (dec_false factO3J6MR2OSSOX) (dec_false Shared00.factUV3TOEB6KLUL) (dec_false fact446XVJGBI2RD) (dec_false factMRW7S5SXDBMG) (dec_false Shared00.factYTM7FQCS5A6K) (dec_false Shared00.factHTG33LM6VMRO) (dec_false Shared00.factK5V4R56LG2FC) (dec_false Shared00.factSASMRXT6UKFH) (dec_false Shared00.factSO6JIPERWG2T) (dec_false Shared00.fact75PHURLT57VU) (dec_false Shared00.factBFQHTGTXRL6P) (dec_true Shared00.factCUCH2GSIAJCO) (dec_false factIHHZ6CRPB7SJ) (dec_false factQ37RZ2MUIR4T) (dec_false Shared00.fact7B7T2TW7IBI2) (dec_false Shared00.factYOHC5NEGOTZE) (dec_false Shared00.factFSQNXF5PMDDY) (dec_false Shared00.fact27KK2WTTAGCQ) (dec_false Shared00.factLGGORL2LBYP6) (dec_false factTEVBHCEHE63S) (dec_false factRKUJH46GWN3L) (dec_false Shared00.factMKBSTIOS4VAT) (dec_false factGFVYHKWCGTQR) (dec_false Shared00.factCZ2D7T724YXS) (dec_false Shared00.factBU7RQL6FC3YB) (dec_true Shared00.factTASCH7RM6CQX) (dec_true Shared00.factSJBT243W7U5S) (dec_true Shared00.fact2IW6XF76QA2K) (dec_true Shared00.factHGYRIR5G5GA5) (dec_true Shared00.factD6PHOVLEOKQ3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2080378880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), inferInstance, ⟨Shared00.fact4ZFWHAZGZ4AJ, Shared00.fact2YLYLZOSKWJW⟩, realises228⟩
-- 0000000000000000110011010001111: product(discrete-naturals, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (LocallyCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)), @OrderTopology ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.DyadicSolenoid.Space))) := ⟨factYGTAPXIRX7AC, factNH5GZKSDORXK, factA6NQOSH5SEDR, fact3PRMMSXACC46, factF3VR5WX6GDOB, factXQ34OBROSKNZ, fact5ML5ZPZFCNIY, factK75NONWNBSSP, fact7D4WJVWALECT, fact24XJUULHAJT3, factG7FYXPRS56EB, factGBOLFQTORGNA, factUR3KHNEG7W4X, factAU4ETCTYWW7U, factSMBDSXYGEP7F, factHYGWJCXSRQ6X, fact22XGVVTEKXEH, factYI23YPLF5IUU, factYVIAE2D7LBUH, factZPE7GXE3RYMQ, factRJQBS3WXKTWN, factRKLOP5IT3NHU, factYGU5MKD3VTBW, fact7S7ZNKH4GLJG, factPXZOFV3VWOQU, factDEJUNFTCKNUD, fact5P6I4W2S5OSO, factHTD3BWVTJYQ5, factBAUEFSFGAXQS, fact7EKJZPPPNVRX, fact6F5C7XBH4FFV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((ℕ) × (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (2024996864 : Nat).testBit i.val) :=
  Core.mk_realises 2024996864 (dec_false factYGTAPXIRX7AC) (dec_false factNH5GZKSDORXK) (dec_false factA6NQOSH5SEDR) (dec_false fact3PRMMSXACC46) (dec_false factF3VR5WX6GDOB) (dec_false factXQ34OBROSKNZ) (dec_false fact5ML5ZPZFCNIY) (dec_false factK75NONWNBSSP) (dec_false fact7D4WJVWALECT) (dec_false fact24XJUULHAJT3) (dec_false factG7FYXPRS56EB) (dec_false factGBOLFQTORGNA) (dec_false factUR3KHNEG7W4X) (dec_false factAU4ETCTYWW7U) (dec_false factSMBDSXYGEP7F) (dec_false factHYGWJCXSRQ6X) (dec_true fact22XGVVTEKXEH) (dec_true factYI23YPLF5IUU) (dec_false factYVIAE2D7LBUH) (dec_false factZPE7GXE3RYMQ) (dec_true factRJQBS3WXKTWN) (dec_true factRKLOP5IT3NHU) (dec_false factYGU5MKD3VTBW) (dec_true fact7S7ZNKH4GLJG) (dec_false factPXZOFV3VWOQU) (dec_false factDEJUNFTCKNUD) (dec_false fact5P6I4W2S5OSO) (dec_true factHTD3BWVTJYQ5) (dec_true factBAUEFSFGAXQS) (dec_true fact7EKJZPPPNVRX) (dec_true fact6F5C7XBH4FFV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2024996864 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.DyadicSolenoid.Space)), inferInstance, ⟨factNZLGHJ24SNJF, factC5VBCPLCLGUE⟩, realises239⟩
-- 1110000000000011110000000000111: real-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (PreconnectedSpace TopologyByExample.Wild.WRP2) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP2) ∧ (LocallyConnectedSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TotallySeparatedSpace TopologyByExample.Wild.WRP2)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Wild.WRP2)) ∧ (¬(DiscreteTopology TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Wild.WRP2)) ∧ (¬(ContractibleSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2) ∧ (CompactSpace TopologyByExample.Wild.WRP2) ∧ (LocallyCompactSpace TopologyByExample.Wild.WRP2) ∧ (SigmaCompactSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.Wild.WRP2)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Wild.WRP2, @OrderTopology TopologyByExample.Wild.WRP2 _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.Wild.WRP2) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.Wild.WRP2) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Wild.WRP2) := ⟨factII6J7JR4YNY2, factJ5Z3SJK62SVN, factYNLDUNYVK4KQ, factKJQGTFURKO3H, factDI6FBTHSA47X, factITN77WPWPA4N, factDYBRPM6CTZIN, factVQFCBDSN4PVX, factDT37QQVR6NEF, factTOTTTUM7OIM3, fact3O4AB5SGERYL, factAIE7BTMEJI2Q, factWT2ZB2JS6TBO, factBQQ5RTBTHNRW, factG3CZSS4IKPQ2, factOQJIAUWMTNSG, factWI3KG5DPSXYQ, fact4C5IKISZKJZH, factTZ2V4FGAIYAM, factBJYLOGTTE3XT, fact67VXAV73FAI6, factZMG54KPQILST, factQZH7VJBYQRPO, fact7LEIVYQDAZDM, factC4JCJGXFFORQ, factDN2V4BSNV4WA, factZA5V5QDSQT4V, fact55LXN2QJ4KY6, factVDBGEXBMYO5U, factLZJWSP6FMKPB, fact3GJRUI27AJS2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow (TopologyByExample.Wild.WRP2) = (fun i ↦ (1879293959 : Nat).testBit i.val) :=
  Core.mk_realises 1879293959 (dec_true factII6J7JR4YNY2) (dec_true factJ5Z3SJK62SVN) (dec_true factYNLDUNYVK4KQ) (dec_false factKJQGTFURKO3H) (dec_false factDI6FBTHSA47X) (dec_false factITN77WPWPA4N) (dec_false factDYBRPM6CTZIN) (dec_false factVQFCBDSN4PVX) (dec_false factDT37QQVR6NEF) (dec_false factTOTTTUM7OIM3) (dec_false fact3O4AB5SGERYL) (dec_false factAIE7BTMEJI2Q) (dec_false factWT2ZB2JS6TBO) (dec_false factBQQ5RTBTHNRW) (dec_true factG3CZSS4IKPQ2) (dec_true factOQJIAUWMTNSG) (dec_true factWI3KG5DPSXYQ) (dec_true fact4C5IKISZKJZH) (dec_false factTZ2V4FGAIYAM) (dec_false factBJYLOGTTE3XT) (dec_false fact67VXAV73FAI6) (dec_false factZMG54KPQILST) (dec_false factQZH7VJBYQRPO) (dec_false fact7LEIVYQDAZDM) (dec_false factC4JCJGXFFORQ) (dec_false factDN2V4BSNV4WA) (dec_false factZA5V5QDSQT4V) (dec_false fact55LXN2QJ4KY6) (dec_true factVDBGEXBMYO5U) (dec_true factLZJWSP6FMKPB) (dec_true fact3GJRUI27AJS2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879293959 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Wild.WRP2), inferInstance, ⟨factDXDEJYOVEALI, factM7S3H5W7ZUWH⟩, realises262⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
