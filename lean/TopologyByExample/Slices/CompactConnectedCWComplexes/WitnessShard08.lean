/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.Presentation.Cells
import TopologyByExample.Spaces.Presentation.ConeHomology
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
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
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev spHSICOAJC5Z66 := TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2
private theorem factBDFNE2CYEAHW : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_aspherical
private theorem factVVVDIBLXNLQ3 : ¬(ContractibleSpace TopologyByExample.RP3Stick) :=
  propLogicBTI3WTX5LYSO _ _ factBDFNE2CYEAHW (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.RP3Stick)))
private theorem factKW5SROXQYGOU : ¬(SimplyConnectedSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_simplyConnected
private theorem factGG5DZ4NIXOYT : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_abelianFundamentalGroup
private theorem factNBDVQHUNMAXO : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finiteFundamentalGroup
private theorem factLXDOZQWXUOHZ : TopologyByExample.CWComplexSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_cwComplexSpace
private theorem factHEXGAVWLPUAS : PreconnectedSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_preconnectedSpace
private theorem factZZYNWNNOWKRV : ¬(Subsingleton TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_subsingleton
private theorem factOQ4Z5NR2K7JV : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick) :=
  propLogicMWNWLZLO273L _ _ _ _ _ _ factLXDOZQWXUOHZ factHEXGAVWLPUAS factNBDVQHUNMAXO factZZYNWNNOWKRV factKW5SROXQYGOU (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.RP3Stick)) (h5 := h5))
private theorem factHACJK5TBUU7R : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_admitsHSpaceStructure
private theorem factXWCUGFMA4QKV : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_eulerCharacteristicZero
private theorem fact5XPZUAPBHGII : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP3Stick) :=
  propLogicMWKKQGY7A2YT _ _ factXWCUGFMA4QKV (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RP3Stick)))
private theorem factPLPMRTBYJSM6 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RP3Stick) :=
  propLogicHSOW4744KAQM _ _ fact5XPZUAPBHGII (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.RP3Stick)))
private theorem factQOG37KNXU3VD : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP3Stick) :=
  propLogicAWY5DHRS6NP6 _ _ _ _ _ _ factLXDOZQWXUOHZ factHEXGAVWLPUAS factGG5DZ4NIXOYT factZZYNWNNOWKRV factKW5SROXQYGOU (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.RP3Stick)) (h5 := h5))
private theorem factW27AX6UZFBQE : TopologyByExample.PathPreconnectedSpace TopologyByExample.RP3Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factLXDOZQWXUOHZ factHEXGAVWLPUAS (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.RP3Stick)))
private theorem fact4JK3K3NRWX5W : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factW27AX6UZFBQE factGG5DZ4NIXOYT factOQ4Z5NR2K7JV (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RP3Stick)))
private theorem fact5NMWT3J6N3CV : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_fixedPointProperty
private theorem factC2BGLATEZPNR : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_dimAtMostOne
private theorem factYAQQHSBW7DL2 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick) := TopologyByExample.rp3Stick_not_homogeneous
private theorem factVHUPXCWTLNEZ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_homeomorphismFixedPointProperty
private theorem factIBW2DT653QMX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP3Stick) :=
  propLogicPO62FX7M2V75 _ _ _ factVHUPXCWTLNEZ factZZYNWNNOWKRV (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RP3Stick)))
private theorem factVKJLPHG5XW2E : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_finitelyManyOrbits
private theorem factTHYUJ2E3COQ3 : CompactSpace TopologyByExample.RP3Stick := TopologyByExample.rp3Stick_compactSpace
private theorem factIFH6ZA7VUMDP : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.notRational
private theorem factH5NAL2KDUTGZ : ¬(ContractibleSpace TopologyByExample.SphereStick) :=
  propLogicHSOW4744KAQM _ _ factIFH6ZA7VUMDP (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.SphereStick)))
private theorem factRX6UGXCXML5Y : SimplyConnectedSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.simply
private theorem factY7PKQM4EDFR6 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogicOVQ5B3QYRHE2 _ _ factRX6UGXCXML5Y (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem factXEOUCR3ENFD5 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogicOVQ5B3QYRHE2 _ _ factRX6UGXCXML5Y (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem factFHPR2FO6TBPG : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereStick :=
  propLogic2ONNXVYZFURY _ _ factRX6UGXCXML5Y (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereStick)))
private theorem fact2EOCV4XWZRQ6 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereStick) :=
  propLogicHSOW4744KAQM _ _ factIFH6ZA7VUMDP (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereStick)))
private theorem factGHRBIASJ6JSG : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereStick) :=
  propLogic7P4VMALEVM6E _ _ _ factRX6UGXCXML5Y fact2EOCV4XWZRQ6 (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-acyclic» (X := (TopologyByExample.SphereStick)))
private theorem factU6L2AXA2TLFB : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick) := TopologyByExample.SphereStick.noHSpace
private theorem factQYYCX46XU3GR : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereStick :=
  propLogic2ONNXVYZFURY _ _ factRX6UGXCXML5Y (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SphereStick)))
private theorem factDVTHHKHJWGGS : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.torsionFree
private theorem factEXMKHMOJGIIV : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.euler
private theorem factPMWQRIHDJSKN : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick) := TopologyByExample.SphereStick.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYNBJEJHFJ6J6 : Nonempty TopologyByExample.SphereStick := by
  have h32 : Nonempty TopologyByExample.SphereStick := inferInstance
  exact h32
private theorem factVNKFAXMVQK4P : ¬(Subsingleton TopologyByExample.SphereStick) :=
  have _h33 : Nonempty TopologyByExample.SphereStick := conditionYNBJEJHFJ6J6
  propLogicBTI3WTX5LYSO _ _ factPMWQRIHDJSKN (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereStick)))
private theorem factRZPYNTSJ52UV : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.dimension
private theorem factBLHTBKI5F4WW : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick) := TopologyByExample.SphereStick.nonhomogeneous
private theorem factFRJZEYCYPQHZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereStick) :=
  propLogicHSOW4744KAQM _ _ factU6L2AXA2TLFB (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereStick)))
private theorem fact4LYI2ZLF4HMK : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.finitelyManyOrbits
private theorem factBQHAIIMU6HVJ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick := TopologyByExample.SphereStick.hfpp
private theorem factDYV7CVZBNMN3 : TopologyByExample.CWComplexSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.cw
private theorem factT2IASDMWO2NT : PreconnectedSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.connected
private theorem factEJH46M6ULUA3 : CompactSpace TopologyByExample.SphereStick := TopologyByExample.SphereStick.compact
private theorem factKQTMLCFOI2AC : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.first
private theorem factY3DWYYNRR2GH : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTheta) :=
  propLogicHSOW4744KAQM _ _ factKQTMLCFOI2AC (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WTheta)))
private theorem factNI2TUYQJSMG4 : ¬(ContractibleSpace TopologyByExample.Wild.WTheta) :=
  propLogicBTI3WTX5LYSO _ _ factY3DWYYNRR2GH (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WTheta)))
private theorem factTLHXT3DZTKBW : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.abelian
private theorem factZE3PANNRJNBS : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTheta) :=
  propLogicBTI3WTX5LYSO _ _ factTLHXT3DZTKBW (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem factPJRBO4ODWSEQ : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.torsion
private theorem factJKTJBD4CQ7NP : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTheta) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPJRBO4ODWSEQ factTLHXT3DZTKBW (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem fact7PIY4KQY2XRE : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.asph
private theorem factFT3JEATJITUK : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.cw
private theorem factO52T3BP6P7PC : PreconnectedSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.connected
private theorem factVEFSBC6UHHRO : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTheta :=
  propLogicIRMZMUXRMMDI _ _ _ factFT3JEATJITUK factO52T3BP6P7PC (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTheta)))
private theorem factYYHOQ7ST2M2L : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTheta) :=
  propLogic7P4VMALEVM6E _ _ _ factVEFSBC6UHHRO factTLHXT3DZTKBW (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem factPLYML6CX3E3W : CompactSpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.compact
private theorem factCEUHCW3M47EF : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.fpp
private theorem factRACYJSZECIRR : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTheta) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factFT3JEATJITUK factPLYML6CX3E3W factCEUHCW3M47EF (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTheta)))
private theorem factCXNEBDTTM2YT : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.hom
private theorem fact7J6GGY3GHSFO : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.euler
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7DONW3UGKURH : Nonempty TopologyByExample.Wild.WTheta := by
  have h52 : Nonempty TopologyByExample.Wild.WTheta := inferInstance
  exact h52
private theorem factE6IMGLL6ED7L : ¬(Subsingleton TopologyByExample.Wild.WTheta) :=
  have _h53 : Nonempty TopologyByExample.Wild.WTheta := condition7DONW3UGKURH
  propLogicBTI3WTX5LYSO _ _ factCEUHCW3M47EF (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTheta)))
private theorem factM6HOQA4BLQPT : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta) := TopologyByExample.Wild.WTheta.orbits
private theorem factWPVDE27AAUWP : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTheta) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factFT3JEATJITUK factPLYML6CX3E3W factM6HOQA4BLQPT (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTheta)))
private theorem factAXVY6PMTWNG3 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTheta) :=
  propLogicBTI3WTX5LYSO _ _ factM6HOQA4BLQPT (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTheta)))
private theorem factOOXZTUSW5KX7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTheta) :=
  propLogicBTI3WTX5LYSO _ _ factTLHXT3DZTKBW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTheta)))
private theorem factJXVZ4QC7R6ZK : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta := TopologyByExample.Wild.WTheta.hfpp
private theorem factZSUTYGEBZDLD : ¬(ContractibleSpace (spHSICOAJC5Z66)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared01.factWC53HGOZJB66 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factZNKK2I6LOL5T : ¬(SimplyConnectedSpace (spHSICOAJC5Z66)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared01.factBSQKWAX7RABN («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSYGSTPTDF54Q : Nonempty TopologyByExample.FigureEight := by
  have h66 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h68 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h68
private theorem factEGBNPGB74BLH : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spHSICOAJC5Z66)) :=
  have _h67 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h69 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ Shared01.factALYPEDYDN2GA («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factB5K4GESBPMES : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spHSICOAJC5Z66)) :=
  have _h72 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h73 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ Shared01.factV723UHJSJHBQ («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factBGV7V4F62W3Q : TopologyByExample.TorsionFreeFundamentalGroupSpace (spHSICOAJC5Z66) :=
  have _h76 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h77 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic4VMYNYUZUSO5 _ _ _ Shared01.factHDK3M54VYGXE Shared01.factEZ4JDBSYYZBE («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factZOBWFU3IWHPY : ¬(TopologyByExample.AsphericalSpace (spHSICOAJC5Z66)) :=
  have _h80 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h81 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact7JDPEYYGLJOH : ¬(TopologyByExample.AdmitsHSpaceStructure (spHSICOAJC5Z66)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared01.factS7FW6IVVS4OJ («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factO66PSI2B6IK2 : ¬(TopologyByExample.TrivialFirstHomologySpace (spHSICOAJC5Z66)) := TopologyByExample.GraphProducts.Sphere.firstHomology
private theorem factPHECDTLKG6DZ : ¬(TopologyByExample.AcyclicSpace (spHSICOAJC5Z66)) :=
  propLogicHSOW4744KAQM _ _ factO66PSI2B6IK2 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (spHSICOAJC5Z66)))
private theorem fact7QIVTTYRVDRK : ¬(TopologyByExample.RationallyAcyclicSpace (spHSICOAJC5Z66)) :=
  have _h88 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h89 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.fact3EHPIHFNVQMT («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factKDUFQ352FHIF : TopologyByExample.TorsionFreeHomologySpace (spHSICOAJC5Z66) := TopologyByExample.GraphProducts.Sphere.homology
private theorem factNSBUKKMXESDE : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spHSICOAJC5Z66)) := TopologyByExample.GraphProducts.Sphere.euler
private theorem factAAT3HEK6MOU7 : ¬(TopologyByExample.FixedPointProperty (spHSICOAJC5Z66)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factLFLAOEM6L7OI («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factMZ42N6Y2Z77C : ¬(Subsingleton (spHSICOAJC5Z66)) :=
  propLogicHSOW4744KAQM _ _ factO66PSI2B6IK2 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (spHSICOAJC5Z66)))
private theorem factFLCHLJDOB5AV : ¬(TopologyByExample.DimAtMostOneSpace (spHSICOAJC5Z66)) :=
  have _h96 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h97 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factYUMXA3DUVLW4 : ¬(TopologyByExample.HomogeneousSpace (spHSICOAJC5Z66)) := TopologyByExample.GraphProducts.Sphere.nonhomogeneous
private theorem factN3BUH42GO4NH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHSICOAJC5Z66)) :=
  propLogicHSOW4744KAQM _ _ fact7JDPEYYGLJOH (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spHSICOAJC5Z66)))
private theorem fact7HGJFJQSAL5O : TopologyByExample.FinitelyManyOrbitsSpace (spHSICOAJC5Z66) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factZSCHLDHA7DCB Shared01.fact25C676OUATZB (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factU6OBSQN5DMMA : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHSICOAJC5Z66)) :=
  have _h104 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h105 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicOPB6HJ3EFHA4 _ _ _ Shared01.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factVJYFDEPS7RSR : TopologyByExample.CWComplexSpace (spHSICOAJC5Z66) :=
  propLogic7DAQD2SPIM6P _ _ _ _ _ Shared01.factBCQQABHE4A3O Shared01.factUT65C33GL4JN Shared01.factECWPPFPCGGGA («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factIYN5EK64BFJ4 : PreconnectedSpace (spHSICOAJC5Z66) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factFOHRTKCH4RWN Shared01.factTFDWUWKYC2IF (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factWTPMYOMS6M5Q : CompactSpace (spHSICOAJC5Z66) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factENDJHKQMTT5H Shared01.factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factQVD3PNTNW6IO : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.asph
private theorem factLZPMQMY32N5H : ¬(ContractibleSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factQVD3PNTNW6IO (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact66O2PLBTNAZO : SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.simply
private theorem factE3T4T336XLWX : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogicOVQ5B3QYRHE2 _ _ fact66O2PLBTNAZO (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem factFCSBKDBBKGX2 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogicOVQ5B3QYRHE2 _ _ fact66O2PLBTNAZO (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact3SQTKTPPO7TW : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic2ONNXVYZFURY _ _ fact66O2PLBTNAZO (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact5IMDFDU3QZ6U : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.hspace
private theorem fact5NQ7PUUMOHRP : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact66O2PLBTNAZO factQVD3PNTNW6IO (fun _ _ ↦ «conditional_rule.acyclic-simply-connected-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact4WKGPPWJW6XR : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.euler
private theorem factAAXXNN4HA3VI : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogicMWKKQGY7A2YT _ _ fact4WKGPPWJW6XR (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem factRO2IN7RGG6XO : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick :=
  propLogic2ONNXVYZFURY _ _ fact66O2PLBTNAZO (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem factX7B2SUE4RRW3 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.homology
private theorem factHC4MZ6MG4JEL : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVTUXFUJEKAIA : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := by
  have h128 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := inferInstance
  exact h128
private theorem factMFWDQIQUE6G6 : ¬(Subsingleton TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  have _h129 : Nonempty TopologyByExample.SphereManifolds.ThreeSphere.Stick := conditionVTUXFUJEKAIA
  propLogicBTI3WTX5LYSO _ _ factHC4MZ6MG4JEL (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem factUUPNLJCDSRXA : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.cw
private theorem factWGKL3EJX3QKB : PreconnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.connected
private theorem factJFXL477QHVLK : CompactSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.compact
private theorem factDTEIR3IPI2DA : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogicO44TQQB2FZ6L _ _ _ _ _ factUUPNLJCDSRXA factWGKL3EJX3QKB factJFXL477QHVLK factQVD3PNTNW6IO (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem fact3OAUYDLNYEU4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) := TopologyByExample.SphereManifolds.ThreeSphere.nonhomogeneous
private theorem fact5AT44MN7H5RX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick) :=
  propLogicHSOW4744KAQM _ _ fact5IMDFDU3QZ6U (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.ThreeSphere.Stick)))
private theorem factF3CDQGZQ7NLG : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.orbits
private theorem fact2OXBJHC5ZUEK : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick := TopologyByExample.SphereManifolds.ThreeSphere.hfpp
-- 0011001000010000011: rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(ContractibleSpace TopologyByExample.RP3Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP3Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP3Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP3Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RP3Stick)) ∧ (¬(Subsingleton TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP3Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP3Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP3Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP3Stick) := ⟨factVVVDIBLXNLQ3, factKW5SROXQYGOU, factGG5DZ4NIXOYT, factNBDVQHUNMAXO, factOQ4Z5NR2K7JV, factBDFNE2CYEAHW, factHACJK5TBUU7R, factPLPMRTBYJSM6, fact5XPZUAPBHGII, factQOG37KNXU3VD, fact4JK3K3NRWX5W, factXWCUGFMA4QKV, fact5NMWT3J6N3CV, factZZYNWNNOWKRV, factC2BGLATEZPNR, factYAQQHSBW7DL2, factIBW2DT653QMX, factVKJLPHG5XW2E, factVHUPXCWTLNEZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.RP3Stick) = (fun i ↦ (395340 : Nat).testBit i.val) :=
  Core.mk_realises 395340 (dec_false factVVVDIBLXNLQ3) (dec_false factKW5SROXQYGOU) (dec_true factGG5DZ4NIXOYT) (dec_true factNBDVQHUNMAXO) (dec_false factOQ4Z5NR2K7JV) (dec_false factBDFNE2CYEAHW) (dec_true factHACJK5TBUU7R) (dec_false factPLPMRTBYJSM6) (dec_false fact5XPZUAPBHGII) (dec_false factQOG37KNXU3VD) (dec_false fact4JK3K3NRWX5W) (dec_true factXWCUGFMA4QKV) (dec_false fact5NMWT3J6N3CV) (dec_false factZZYNWNNOWKRV) (dec_false factC2BGLATEZPNR) (dec_false factYAQQHSBW7DL2) (dec_false factIBW2DT653QMX) (dec_true factVKJLPHG5XW2E) (dec_true factVHUPXCWTLNEZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395340 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RP3Stick), inferInstance, ⟨factLXDOZQWXUOHZ, factHEXGAVWLPUAS, factTHYUJ2E3COQ3⟩, realises8⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RP3Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RP3Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factLXDOZQWXUOHZ), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factHEXGAVWLPUAS), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factTHYUJ2E3COQ3)⟩, Core.mk_realises 395340 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factVVVDIBLXNLQ3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factKW5SROXQYGOU)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factGG5DZ4NIXOYT)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factNBDVQHUNMAXO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factOQ4Z5NR2K7JV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factBDFNE2CYEAHW)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factHACJK5TBUU7R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factPLPMRTBYJSM6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact5XPZUAPBHGII)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factQOG37KNXU3VD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact4JK3K3NRWX5W)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factXWCUGFMA4QKV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5NMWT3J6N3CV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factZZYNWNNOWKRV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factC2BGLATEZPNR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factYAQQHSBW7DL2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factIBW2DT653QMX)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factVKJLPHG5XW2E)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factVHUPXCWTLNEZ))⟩
-- 0111100001100000011: sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(ContractibleSpace TopologyByExample.SphereStick)) ∧ (SimplyConnectedSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereStick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereStick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereStick) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereStick)) ∧ (¬(Subsingleton TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereStick) := ⟨factH5NAL2KDUTGZ, factRX6UGXCXML5Y, factY7PKQM4EDFR6, factXEOUCR3ENFD5, factFHPR2FO6TBPG, factGHRBIASJ6JSG, factU6L2AXA2TLFB, fact2EOCV4XWZRQ6, factIFH6ZA7VUMDP, factQYYCX46XU3GR, factDVTHHKHJWGGS, factEXMKHMOJGIIV, factPMWQRIHDJSKN, factVNKFAXMVQK4P, factRZPYNTSJ52UV, factBLHTBKI5F4WW, factFRJZEYCYPQHZ, fact4LYI2ZLF4HMK, factBQHAIIMU6HVJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow (TopologyByExample.SphereStick) = (fun i ↦ (394782 : Nat).testBit i.val) :=
  Core.mk_realises 394782 (dec_false factH5NAL2KDUTGZ) (dec_true factRX6UGXCXML5Y) (dec_true factY7PKQM4EDFR6) (dec_true factXEOUCR3ENFD5) (dec_true factFHPR2FO6TBPG) (dec_false factGHRBIASJ6JSG) (dec_false factU6L2AXA2TLFB) (dec_false fact2EOCV4XWZRQ6) (dec_false factIFH6ZA7VUMDP) (dec_true factQYYCX46XU3GR) (dec_true factDVTHHKHJWGGS) (dec_false factEXMKHMOJGIIV) (dec_false factPMWQRIHDJSKN) (dec_false factVNKFAXMVQK4P) (dec_false factRZPYNTSJ52UV) (dec_false factBLHTBKI5F4WW) (dec_false factFRJZEYCYPQHZ) (dec_true fact4LYI2ZLF4HMK) (dec_true factBQHAIIMU6HVJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394782 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereStick), inferInstance, ⟨factDYV7CVZBNMN3, factT2IASDMWO2NT, factEJH46M6ULUA3⟩, realises24⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factDYV7CVZBNMN3), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factT2IASDMWO2NT), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factEJH46M6ULUA3)⟩, Core.mk_realises 394782 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factH5NAL2KDUTGZ)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factRX6UGXCXML5Y)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factY7PKQM4EDFR6)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factXEOUCR3ENFD5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factFHPR2FO6TBPG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factGHRBIASJ6JSG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factU6L2AXA2TLFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact2EOCV4XWZRQ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factIFH6ZA7VUMDP)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factQYYCX46XU3GR)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factDVTHHKHJWGGS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factEXMKHMOJGIIV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factPMWQRIHDJSKN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factVNKFAXMVQK4P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factRZPYNTSJ52UV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factBLHTBKI5F4WW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFRJZEYCYPQHZ)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact4LYI2ZLF4HMK)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factBQHAIIMU6HVJ))⟩
-- 0000110000100000001: theta-cylinder-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(ContractibleSpace TopologyByExample.Wild.WTheta)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTheta)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta) := ⟨factNI2TUYQJSMG4, factZE3PANNRJNBS, factTLHXT3DZTKBW, factJKTJBD4CQ7NP, factPJRBO4ODWSEQ, fact7PIY4KQY2XRE, factYYHOQ7ST2M2L, factY3DWYYNRR2GH, factRACYJSZECIRR, factKQTMLCFOI2AC, factCXNEBDTTM2YT, fact7J6GGY3GHSFO, factCEUHCW3M47EF, factE6IMGLL6ED7L, factWPVDE27AAUWP, factAXVY6PMTWNG3, factOOXZTUSW5KX7, factM6HOQA4BLQPT, factJXVZ4QC7R6ZK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.Wild.WTheta) = (fun i ↦ (263216 : Nat).testBit i.val) :=
  Core.mk_realises 263216 (dec_false factNI2TUYQJSMG4) (dec_false factZE3PANNRJNBS) (dec_false factTLHXT3DZTKBW) (dec_false factJKTJBD4CQ7NP) (dec_true factPJRBO4ODWSEQ) (dec_true fact7PIY4KQY2XRE) (dec_false factYYHOQ7ST2M2L) (dec_false factY3DWYYNRR2GH) (dec_false factRACYJSZECIRR) (dec_false factKQTMLCFOI2AC) (dec_true factCXNEBDTTM2YT) (dec_false fact7J6GGY3GHSFO) (dec_false factCEUHCW3M47EF) (dec_false factE6IMGLL6ED7L) (dec_false factWPVDE27AAUWP) (dec_false factAXVY6PMTWNG3) (dec_false factOOXZTUSW5KX7) (dec_false factM6HOQA4BLQPT) (dec_true factJXVZ4QC7R6ZK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263216 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTheta), inferInstance, ⟨factFT3JEATJITUK, factO52T3BP6P7PC, factPLYML6CX3E3W⟩, realises40⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTheta)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTheta), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factFT3JEATJITUK), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factO52T3BP6P7PC), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factPLYML6CX3E3W)⟩, Core.mk_realises 263216 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factNI2TUYQJSMG4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factZE3PANNRJNBS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factTLHXT3DZTKBW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factJKTJBD4CQ7NP)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factPJRBO4ODWSEQ)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact7PIY4KQY2XRE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factYYHOQ7ST2M2L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factY3DWYYNRR2GH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factRACYJSZECIRR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factKQTMLCFOI2AC)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factCXNEBDTTM2YT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact7J6GGY3GHSFO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factCEUHCW3M47EF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factE6IMGLL6ED7L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factWPVDE27AAUWP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factAXVY6PMTWNG3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factOOXZTUSW5KX7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factM6HOQA4BLQPT)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factJXVZ4QC7R6ZK))⟩
-- 0000100000100000010: figure-eight-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2))) := ⟨factZSUTYGEBZDLD, factZNKK2I6LOL5T, factEGBNPGB74BLH, factB5K4GESBPMES, factBGV7V4F62W3Q, factZOBWFU3IWHPY, fact7JDPEYYGLJOH, factPHECDTLKG6DZ, fact7QIVTTYRVDRK, factO66PSI2B6IK2, factKDUFQ352FHIF, factNSBUKKMXESDE, factAAT3HEK6MOU7, factMZ42N6Y2Z77C, factFLCHLJDOB5AV, factYUMXA3DUVLW4, factN3BUH42GO4NH, fact7HGJFJQSAL5O, factU6OBSQN5DMMA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2) = (fun i ↦ (132112 : Nat).testBit i.val) :=
  Core.mk_realises 132112 (dec_false factZSUTYGEBZDLD) (dec_false factZNKK2I6LOL5T) (dec_false factEGBNPGB74BLH) (dec_false factB5K4GESBPMES) (dec_true factBGV7V4F62W3Q) (dec_false factZOBWFU3IWHPY) (dec_false fact7JDPEYYGLJOH) (dec_false factPHECDTLKG6DZ) (dec_false fact7QIVTTYRVDRK) (dec_false factO66PSI2B6IK2) (dec_true factKDUFQ352FHIF) (dec_false factNSBUKKMXESDE) (dec_false factAAT3HEK6MOU7) (dec_false factMZ42N6Y2Z77C) (dec_false factFLCHLJDOB5AV) (dec_false factYUMXA3DUVLW4) (dec_false factN3BUH42GO4NH) (dec_true fact7HGJFJQSAL5O) (dec_false factU6OBSQN5DMMA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132112 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2), inferInstance, ⟨factVJYFDEPS7RSR, factIYN5EK64BFJ4, factWTPMYOMS6M5Q⟩, realises56⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factVJYFDEPS7RSR), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factIYN5EK64BFJ4), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factWTPMYOMS6M5Q)⟩, Core.mk_realises 132112 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factZSUTYGEBZDLD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factZNKK2I6LOL5T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factEGBNPGB74BLH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factB5K4GESBPMES)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factBGV7V4F62W3Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factZOBWFU3IWHPY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact7JDPEYYGLJOH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factPHECDTLKG6DZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact7QIVTTYRVDRK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factO66PSI2B6IK2)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factKDUFQ352FHIF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factNSBUKKMXESDE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factAAT3HEK6MOU7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factMZ42N6Y2Z77C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factFLCHLJDOB5AV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factYUMXA3DUVLW4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factN3BUH42GO4NH)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact7HGJFJQSAL5O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factU6OBSQN5DMMA))⟩
-- 0111100001110000011: sphere-cross-three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (SimplyConnectedSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.ThreeSphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.ThreeSphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.ThreeSphere.Stick) := ⟨factLZPMQMY32N5H, fact66O2PLBTNAZO, factE3T4T336XLWX, factFCSBKDBBKGX2, fact3SQTKTPPO7TW, factQVD3PNTNW6IO, fact5IMDFDU3QZ6U, fact5NQ7PUUMOHRP, factAAXXNN4HA3VI, factRO2IN7RGG6XO, factX7B2SUE4RRW3, fact4WKGPPWJW6XR, factHC4MZ6MG4JEL, factMFWDQIQUE6G6, factDTEIR3IPI2DA, fact3OAUYDLNYEU4, fact5AT44MN7H5RX, factF3CDQGZQ7NLG, fact2OXBJHC5ZUEK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.SphereManifolds.ThreeSphere.Stick) = (fun i ↦ (396830 : Nat).testBit i.val) :=
  Core.mk_realises 396830 (dec_false factLZPMQMY32N5H) (dec_true fact66O2PLBTNAZO) (dec_true factE3T4T336XLWX) (dec_true factFCSBKDBBKGX2) (dec_true fact3SQTKTPPO7TW) (dec_false factQVD3PNTNW6IO) (dec_false fact5IMDFDU3QZ6U) (dec_false fact5NQ7PUUMOHRP) (dec_false factAAXXNN4HA3VI) (dec_true factRO2IN7RGG6XO) (dec_true factX7B2SUE4RRW3) (dec_true fact4WKGPPWJW6XR) (dec_false factHC4MZ6MG4JEL) (dec_false factMFWDQIQUE6G6) (dec_false factDTEIR3IPI2DA) (dec_false fact3OAUYDLNYEU4) (dec_false fact5AT44MN7H5RX) (dec_true factF3CDQGZQ7NLG) (dec_true fact2OXBJHC5ZUEK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396830 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.ThreeSphere.Stick), inferInstance, ⟨factUUPNLJCDSRXA, factWGKL3EJX3QKB, factJFXL477QHVLK⟩, realises72⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.ThreeSphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.ThreeSphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factUUPNLJCDSRXA), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factWGKL3EJX3QKB), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJFXL477QHVLK)⟩, Core.mk_realises 396830 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factLZPMQMY32N5H)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact66O2PLBTNAZO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factE3T4T336XLWX)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factFCSBKDBBKGX2)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3SQTKTPPO7TW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factQVD3PNTNW6IO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact5IMDFDU3QZ6U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact5NQ7PUUMOHRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factAAXXNN4HA3VI)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factRO2IN7RGG6XO)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factX7B2SUE4RRW3)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact4WKGPPWJW6XR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factHC4MZ6MG4JEL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factMFWDQIQUE6G6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factDTEIR3IPI2DA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact3OAUYDLNYEU4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact5AT44MN7H5RX)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factF3CDQGZQ7NLG)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact2OXBJHC5ZUEK))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
