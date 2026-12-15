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
public import TopologyByExample.Spaces.AntipodalSequences
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Spaces.WheelAdditionalProperties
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev spZ3WKLGI6ARCV := (Circle × TopologyByExample.ThreeSphere) × unitInterval
private noncomputable abbrev spCNPADW64L4V7 := Circle × TopologyByExample.EuclSphere 2
private theorem factMN5FBD3SECFQ : ¬(Subsingleton TopologyByExample.ThreeSphere) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factTCAIVQYU4M7A (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.ThreeSphere)))
private theorem fact7WIP3FM56S2Q : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact6S47UOZTHMHZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreeSphere)))
private theorem fact73DG5AJBGHEG : TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ fact7WIP3FM56S2Q (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreeSphere)))
private theorem fact7ICYZMOG2IAN : ¬(ContractibleSpace (spCNPADW64L4V7)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCYVBDRQPGC6U : ¬(SimplyConnectedSpace (spCNPADW64L4V7)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h12 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h14 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h14
private theorem factU3NG2CZBGJEY : TopologyByExample.AbelianFundamentalGroupSpace (spCNPADW64L4V7) :=
  have _h13 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h15 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicDQ53D6FEWALC _ _ _ Shared01.factYLJMLOZTVLK4 Shared01.factXXIHMHEQH7LN («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factARRKSWO5OP3V : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spCNPADW64L4V7)) :=
  have _h18 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h19 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factUPOOCH7WGC35 : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
private theorem factCMACJOLYFMKU : TopologyByExample.TorsionFreeFundamentalGroupSpace (spCNPADW64L4V7) :=
  have _h22 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h23 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicDQ53D6FEWALC _ _ _ factUPOOCH7WGC35 Shared01.factEZ4JDBSYYZBE («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factBXCSRMRZ6GSB : ¬(TopologyByExample.AsphericalSpace (spCNPADW64L4V7)) :=
  have _h26 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h27 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicOANGXDX5MQHV _ _ _ Shared01.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factODCHR5XYT7OJ : ¬(TopologyByExample.AdmitsHSpaceStructure (spCNPADW64L4V7)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared01.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact53PFREEVYKND : ¬(TopologyByExample.AcyclicSpace (spCNPADW64L4V7)) :=
  have _h32 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h33 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact3CRPV7TX6EO2 («conditional_rule.product-acyclic-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factPL6X6S77VN4Q : ¬(TopologyByExample.RationallyAcyclicSpace (spCNPADW64L4V7)) :=
  have _h36 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h37 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factUGMMGBQD2JSP : ¬(TopologyByExample.TrivialFirstHomologySpace (spCNPADW64L4V7)) :=
  have _h40 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h41 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factAMSSUAZOVNVE : TopologyByExample.TorsionFreeHomologySpace (spCNPADW64L4V7) := TopologyByExample.CircleSphereStick.torsionFreeProduct
private theorem factIJPYHLDU4L3D : TopologyByExample.EulerCharacteristicZeroSpace (spCNPADW64L4V7) := TopologyByExample.CircleSphereStick.eulerProduct
private theorem fact5RJVU77PUF6Y : ¬(TopologyByExample.FixedPointProperty (spCNPADW64L4V7)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factR4CRAGUGGJC6 : ¬(DiscreteTopology (spCNPADW64L4V7)) :=
  have _h47 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicAHLBXSEGHYIE _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factW64ZKMLFU4ZQ : ¬(Subsingleton (spCNPADW64L4V7)) :=
  propLogicBTI3WTX5LYSO _ _ factR4CRAGUGGJC6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spCNPADW64L4V7)))
private theorem factZFZDASNXEAZS : ¬(TopologyByExample.DimAtMostOneSpace (spCNPADW64L4V7)) :=
  have _h51 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h52 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact4W3EAKXNLJRU : TopologyByExample.HomogeneousSpace (spCNPADW64L4V7) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact3YBNUIIUYUH2 Shared01.factVO23UFJMPULX (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact2XJ3NWERS3QD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCNPADW64L4V7)) :=
  propLogicHSOW4744KAQM _ _ factODCHR5XYT7OJ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spCNPADW64L4V7)))
private theorem factIOEAE7EKUNVP : TopologyByExample.FinitelyManyOrbitsSpace (spCNPADW64L4V7) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factMPOZHKJOSQ6I Shared01.fact25C676OUATZB (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factSISXLLDA6MEW : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spCNPADW64L4V7)) :=
  have _h61 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h62 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factTHILGOQUXWGO : TopologyByExample.CWComplexSpace (spCNPADW64L4V7) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factBWDBZK2R3JOV Shared01.factUT65C33GL4JN Shared01.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factIFT6THZPNUML : PreconnectedSpace (spCNPADW64L4V7) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact7IOEVKABKI3D Shared01.factTFDWUWKYC2IF (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCR3DHJQJOB4X : CompactSpace (spCNPADW64L4V7) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factKRQWSW6VGRNI : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere)) := TopologyByExample.circleCrossThreeSphere_not_rationallyAcyclic
private theorem fact5G5Q5BED2J5P : ¬(ContractibleSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogicHSOW4744KAQM _ _ factKRQWSW6VGRNI (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Circle × TopologyByExample.ThreeSphere)))
private theorem fact7MKFT6MBVXHU : ¬(ContractibleSpace (spZ3WKLGI6ARCV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5G5Q5BED2J5P («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factD2FY5WWKQH53 : ¬(SimplyConnectedSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factK7KFH7WGXDSO : ¬(SimplyConnectedSpace (spZ3WKLGI6ARCV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factD2FY5WWKQH53 («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h81 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h81
private theorem factSWSHR6XASBUL : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere) :=
  have _h80 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h82 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared01.factYLJMLOZTVLK4 Shared01.factS5ABM5IMBJXH («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6MCDZVONZ4NQ : Nonempty (Circle × TopologyByExample.ThreeSphere) := by
  have h85 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h85
  have h86 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  let : Nonempty TopologyByExample.ThreeSphere := h86
  have h84 : Nonempty (Circle × TopologyByExample.ThreeSphere) := inferInstance
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h88 : Nonempty unitInterval := inferInstance
  exact h88
private theorem factWBFBMSBKIYJR : TopologyByExample.AbelianFundamentalGroupSpace (spZ3WKLGI6ARCV) :=
  have _h87 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h89 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factSWSHR6XASBUL Shared01.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factMKMBDULCDTER : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h93 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h94 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factWW4RMLNYBQTF : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spZ3WKLGI6ARCV)) :=
  have _h96 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h97 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factMKMBDULCDTER («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factSM5INAI73JIR : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere) :=
  have _h101 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h102 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ factUPOOCH7WGC35 Shared01.fact2RIIFWGKD3L2 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factWZGNZEFSTGJI : TopologyByExample.TorsionFreeFundamentalGroupSpace (spZ3WKLGI6ARCV) :=
  have _h104 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h105 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factSM5INAI73JIR Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact7ASL3KVGQT5J : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h109 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h110 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicOANGXDX5MQHV _ _ _ Shared01.factTCAIVQYU4M7A («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factGYFOJVIGY345 : ¬(TopologyByExample.AsphericalSpace (spZ3WKLGI6ARCV)) :=
  have _h112 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h113 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ fact7ASL3KVGQT5J («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factXZ64NSC37FKI : TopologyByExample.AdmitsHSpaceStructure Circle :=
  propLogic2ONNXVYZFURY _ _ Shared01.factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle)))
private theorem factUN4TTN76J6XQ : TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.ThreeSphere) :=
  propLogicDQ53D6FEWALC _ _ _ factXZ64NSC37FKI Shared01.fact5NLU666LAWDU («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factDGH7EPU2RR2K : TopologyByExample.AdmitsHSpaceStructure (spZ3WKLGI6ARCV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUN4TTN76J6XQ Shared01.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factT3UEGFVDHMKI : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.ThreeSphere)) :=
  propLogicHSOW4744KAQM _ _ factKRQWSW6VGRNI (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.ThreeSphere)))
private theorem factRD6RMFCK6EUL : ¬(TopologyByExample.AcyclicSpace (spZ3WKLGI6ARCV)) :=
  have _h124 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h125 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factT3UEGFVDHMKI («conditional_rule.product-acyclic-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factKQXF3S3SMGQK : ¬(TopologyByExample.RationallyAcyclicSpace (spZ3WKLGI6ARCV)) :=
  have _h128 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h129 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factKRQWSW6VGRNI («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factZOIIDMPOTR5T : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h133 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h134 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factGFWLL7JE6BPZ : ¬(TopologyByExample.TrivialFirstHomologySpace (spZ3WKLGI6ARCV)) :=
  have _h136 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h137 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factZOIIDMPOTR5T («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact4WWWGRQL3RLU : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere) := TopologyByExample.circleCrossThreeSphere_torsionFreeHomology
private theorem fact5CTIHRUJTZJX : TopologyByExample.TorsionFreeHomologySpace (spZ3WKLGI6ARCV) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA fact4WWWGRQL3RLU («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact5557GZH3UCMR : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere) := TopologyByExample.circleCrossThreeSphere_eulerCharacteristicZero
private theorem factK6FH63BPPLML : TopologyByExample.EulerCharacteristicZeroSpace (spZ3WKLGI6ARCV) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA fact5557GZH3UCMR («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factBBEOPJHO4Z3L : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.ThreeSphere)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact3BDQ6HGR6YVP : ¬(TopologyByExample.FixedPointProperty (spZ3WKLGI6ARCV)) :=
  propLogicNACS6WE5I6RT _ _ _ factBBEOPJHO4Z3L («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact2USLSQZNQOJ7 : ¬(DiscreteTopology (Circle × TopologyByExample.ThreeSphere)) :=
  have _h150 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicAHLBXSEGHYIE _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factKRQKCAB63N6Z : ¬(DiscreteTopology (spZ3WKLGI6ARCV)) :=
  have _h152 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ fact2USLSQZNQOJ7 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factPH2AT36FNQD6 : ¬(Subsingleton (spZ3WKLGI6ARCV)) :=
  propLogicBTI3WTX5LYSO _ _ factKRQKCAB63N6Z (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spZ3WKLGI6ARCV)))
private theorem factM4R3ASYDOPLV : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.ThreeSphere)) :=
  have _h157 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h158 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factS6HDJDEOQBF4 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factPKVMJLVBAROZ : ¬(TopologyByExample.DimAtMostOneSpace (spZ3WKLGI6ARCV)) :=
  have _h160 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h161 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factM4R3ASYDOPLV («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factUO3IIWSGLVZ7 : ¬(TopologyByExample.HomogeneousSpace (spZ3WKLGI6ARCV)) := TopologyByExample.Cylinders.threeSphereCircle
private theorem factP2KRZL2ML5T6 : ¬(TopologyByExample.BihomogeneousSpace (spZ3WKLGI6ARCV)) :=
  propLogicHSOW4744KAQM _ _ factUO3IIWSGLVZ7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZ3WKLGI6ARCV)))
private theorem factFP4FGG7XD3ZG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZ3WKLGI6ARCV)) :=
  propLogicHSOW4744KAQM _ _ factP2KRZL2ML5T6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZ3WKLGI6ARCV)))
private theorem factZRF2H4AURH3F : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factMPOZHKJOSQ6I Shared01.factS2ZSXEEMJHDO (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factQJRYGIHWRVYB : TopologyByExample.FinitelyManyOrbitsSpace (spZ3WKLGI6ARCV) :=
  propLogicNA4FZDH3CX7X _ _ _ factZRF2H4AURH3F Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact3DB7H4D4FBZT : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.ThreeSphere)) :=
  have _h173 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h174 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact26JZKPUO5CVR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZ3WKLGI6ARCV)) :=
  have _h176 : Nonempty (Circle × TopologyByExample.ThreeSphere) := condition6MCDZVONZ4NQ
  have _h177 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact3DB7H4D4FBZT («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact4N42QE7MKVTI : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factBWDBZK2R3JOV Shared01.factNN2VSXDNVNFI Shared01.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factXLL4VPP5MPJS : LocallyCompactSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factK6TBV6VPJPSI Shared01.factD34O6N5MV6WI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factXUHDONTRDQVF : TopologyByExample.CWComplexSpace (spZ3WKLGI6ARCV) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ fact4N42QE7MKVTI Shared01.fact6JIIX4VPO64F factXLL4VPP5MPJS («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact3PPUGPBC5FOX : PreconnectedSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact7IOEVKABKI3D Shared01.factTINKHBCWGAGN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factK5TXQ5FSK5UF : PreconnectedSpace (spZ3WKLGI6ARCV) :=
  propLogicNA4FZDH3CX7X _ _ _ fact3PPUGPBC5FOX Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact6O4OWTB5772E : CompactSpace (Circle × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 Shared01.fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factLFO2DPZQIF5O : CompactSpace (spZ3WKLGI6ARCV) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6O4OWTB5772E Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factHQXBBE4C44NJ : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.euler
private theorem factUP2AJI2JMNXN : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTorus) :=
  propLogicMWKKQGY7A2YT _ _ factHQXBBE4C44NJ (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTorus)))
private theorem factSQR6CJNRXECN : ¬(ContractibleSpace TopologyByExample.Wild.PTorus) :=
  propLogicHSOW4744KAQM _ _ factUP2AJI2JMNXN (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTorus)))
private theorem factMF7CVQ2TWLT3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.finite
private theorem factA74YXA4DUYEZ : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTorus) :=
  propLogicBTI3WTX5LYSO _ _ factMF7CVQ2TWLT3 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem factYYGKSIT2SGIW : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.cw
private theorem factSLIXIE6ZIMUF : PreconnectedSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.connected
private theorem factU4JUMVUKIEZJ : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTorus :=
  propLogicIRMZMUXRMMDI _ _ _ factYYGKSIT2SGIW factSLIXIE6ZIMUF (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTorus)))
private theorem factIF46NRJSCNWH : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.hspace
private theorem factQYE3FJUNL7Z3 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTorus :=
  propLogicZ5QG5UVBVFQI _ _ _ factU4JUMVUKIEZJ factIF46NRJSCNWH (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem factEQN6DWUALWQU : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.torsion
private theorem factNANK2M5E7HX3 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.asph
private theorem factBLBHD7EYXPIY : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTorus) :=
  propLogicHSOW4744KAQM _ _ factUP2AJI2JMNXN (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTorus)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7VXNDTJZ4PY3 : Nonempty TopologyByExample.Wild.PTorus := by
  have h206 : Nonempty TopologyByExample.Wild.PTorus := inferInstance
  exact h206
private theorem factMVMRMZCS4RDY : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTorus) :=
  have _h207 : Nonempty TopologyByExample.Wild.PTorus := condition7VXNDTJZ4PY3
  propLogicMRIYWJYDYRXC _ _ _ _ factU4JUMVUKIEZJ factQYE3FJUNL7Z3 factA74YXA4DUYEZ (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PTorus)))
private theorem fact5J2ZO6YDF65Z : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.hom
private theorem factPJ5DA4GTXUWF : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.hfpp
private theorem factPY6E4RUGLAHS : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTorus) :=
  propLogicHSOW4744KAQM _ _ factPJ5DA4GTXUWF (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTorus)))
private theorem factQTC7GSVBX5NW : ¬(Subsingleton TopologyByExample.Wild.PTorus) :=
  propLogicBTI3WTX5LYSO _ _ factMF7CVQ2TWLT3 (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTorus)))
private theorem factVZ5X3PDERWPB : CompactSpace TopologyByExample.Wild.PTorus := TopologyByExample.Wild.PTorus.compact
private theorem factKI45HRYYHTHV : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus) := TopologyByExample.Wild.PTorus.orbits
private theorem fact4JZ4VUIXOIQI : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTorus) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factYYGKSIT2SGIW factVZ5X3PDERWPB factKI45HRYYHTHV (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTorus)))
private theorem factCV64MP3KRIOY : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTorus) :=
  propLogicBTI3WTX5LYSO _ _ factKI45HRYYHTHV (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTorus)))
private theorem factLSBJ75WKSKXA : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTorus) :=
  propLogicHSOW4744KAQM _ _ factCV64MP3KRIOY (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTorus)))
private theorem factTBY7DWKH3LOQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTorus) :=
  propLogicHSOW4744KAQM _ _ factLSBJ75WKSKXA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTorus)))
private theorem factHWPTXD5W5HMR : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.asph
private theorem factABXO2HYTJVHY : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factHWPTXD5W5HMR (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factWASBG4B7CSHF : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.nonabelian
private theorem fact6U4IQ26IBCVK : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factWASBG4B7CSHF (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factN2T2ZRMDEFH7 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.torsion
private theorem factYSTESDQIYETZ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic4UB2S7LKD7V7 _ _ _ factN2T2ZRMDEFH7 factWASBG4B7CSHF (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factBXCP7GLBPJ4N : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.cw
private theorem factVQN4COBVVFSV : PreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.connected
private theorem factYAAO6ZAQYWEH : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factBXCP7GLBPJ4N factVQN4COBVVFSV (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factDRI7CP7EZZAQ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ factYAAO6ZAQYWEH factWASBG4B7CSHF (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factTPKEYMR5L77G : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.first
private theorem factUHSRE3GUDW6D : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicHSOW4744KAQM _ _ factTPKEYMR5L77G (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factJMMIVDTBUVN6 : CompactSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.compact
private theorem fact2BUQSKAMBTXI : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.noFpp
private theorem fact5DP6T4S7DFLQ : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factBXCP7GLBPJ4N factJMMIVDTBUVN6 fact2BUQSKAMBTXI (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factKNB3URLH7DNA : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.homology
private theorem factNOCUT3XI4ROB : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.euler
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAWZR4OZ6XVUY : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := by
  have h236 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := inferInstance
  exact h236
private theorem factA4DWXMQSDVPZ : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  have _h237 : Nonempty TopologyByExample.GraphManifoldSticks.Sphere.Stick := conditionAWZR4OZ6XVUY
  propLogicBTI3WTX5LYSO _ _ fact2BUQSKAMBTXI (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factB7QSDM5KULUP : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicO44TQQB2FZ6L _ _ _ _ _ factBXCP7GLBPJ4N factVQN4COBVVFSV factJMMIVDTBUVN6 factHWPTXD5W5HMR (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factIXYKATAZSIUP : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) := TopologyByExample.GraphManifoldSticks.Sphere.nonhomogeneous
private theorem factTJGDHCEPHCFZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factWASBG4B7CSHF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.Sphere.Stick)))
private theorem factFEPDKPSFJBAS : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.orbits
private theorem factXYIIF2B7TR2Y : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick := TopologyByExample.GraphManifoldSticks.Sphere.hfpp
-- 0111101001110001110: three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(ContractibleSpace TopologyByExample.ThreeSphere)) ∧ (SimplyConnectedSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphere)) ∧ (¬(Subsingleton TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphere) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphere) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphere)) := ⟨Shared01.fact5G2HQDUJHPH3, Shared01.factXTM7XKRA2R3S, Shared01.factS5ABM5IMBJXH, Shared01.factEWYBZI7ZXZYM, Shared01.fact2RIIFWGKD3L2, Shared01.factTCAIVQYU4M7A, Shared01.fact5NLU666LAWDU, Shared01.factIFMSOSDT74KO, Shared01.factNTW3XXUT6QF5, Shared01.factK4CLBUHRVK5P, Shared01.factIMYOCPR7Q7A7, Shared01.fact7A4Y3ZHPIJCX, Shared01.factQVLAB3QWHXX7, factMN5FBD3SECFQ, Shared01.factS6HDJDEOQBF4, fact73DG5AJBGHEG, Shared01.fact6S47UOZTHMHZ, Shared01.factS2ZSXEEMJHDO, Shared01.factHZKXCWU33GPA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.ThreeSphere) = (fun i ↦ (233054 : Nat).testBit i.val) :=
  Core.mk_realises 233054 (dec_false Shared01.fact5G2HQDUJHPH3) (dec_true Shared01.factXTM7XKRA2R3S) (dec_true Shared01.factS5ABM5IMBJXH) (dec_true Shared01.factEWYBZI7ZXZYM) (dec_true Shared01.fact2RIIFWGKD3L2) (dec_false Shared01.factTCAIVQYU4M7A) (dec_true Shared01.fact5NLU666LAWDU) (dec_false Shared01.factIFMSOSDT74KO) (dec_false Shared01.factNTW3XXUT6QF5) (dec_true Shared01.factK4CLBUHRVK5P) (dec_true Shared01.factIMYOCPR7Q7A7) (dec_true Shared01.fact7A4Y3ZHPIJCX) (dec_false Shared01.factQVLAB3QWHXX7) (dec_false factMN5FBD3SECFQ) (dec_false Shared01.factS6HDJDEOQBF4) (dec_true fact73DG5AJBGHEG) (dec_true Shared01.fact6S47UOZTHMHZ) (dec_true Shared01.factS2ZSXEEMJHDO) (dec_false Shared01.factHZKXCWU33GPA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (233054 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphere), inferInstance, ⟨Shared01.factNN2VSXDNVNFI, Shared01.factTINKHBCWGAGN, Shared01.fact73YBSVV32TAS⟩, realises12⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared01.factNN2VSXDNVNFI), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.factTINKHBCWGAGN), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact73YBSVV32TAS)⟩, Core.mk_realises 233054 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact5G2HQDUJHPH3)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.factXTM7XKRA2R3S)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factS5ABM5IMBJXH)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factEWYBZI7ZXZYM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.fact2RIIFWGKD3L2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared01.factTCAIVQYU4M7A)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared01.fact5NLU666LAWDU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.factIFMSOSDT74KO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.factNTW3XXUT6QF5)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr Shared01.factK4CLBUHRVK5P)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared01.factIMYOCPR7Q7A7)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7A4Y3ZHPIJCX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.factQVLAB3QWHXX7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factMN5FBD3SECFQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared01.factS6HDJDEOQBF4)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact73DG5AJBGHEG)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared01.fact6S47UOZTHMHZ)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factS2ZSXEEMJHDO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.factHZKXCWU33GPA))⟩
-- 0010100000110001010: circle-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(ContractibleSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (Circle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.EuclSphere 2))) := ⟨fact7ICYZMOG2IAN, factCYVBDRQPGC6U, factU3NG2CZBGJEY, factARRKSWO5OP3V, factCMACJOLYFMKU, factBXCSRMRZ6GSB, factODCHR5XYT7OJ, fact53PFREEVYKND, factPL6X6S77VN4Q, factUGMMGBQD2JSP, factAMSSUAZOVNVE, factIJPYHLDU4L3D, fact5RJVU77PUF6Y, factW64ZKMLFU4ZQ, factZFZDASNXEAZS, fact4W3EAKXNLJRU, fact2XJ3NWERS3QD, factIOEAE7EKUNVP, factSISXLLDA6MEW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (Circle × TopologyByExample.EuclSphere 2) = (fun i ↦ (166932 : Nat).testBit i.val) :=
  Core.mk_realises 166932 (dec_false fact7ICYZMOG2IAN) (dec_false factCYVBDRQPGC6U) (dec_true factU3NG2CZBGJEY) (dec_false factARRKSWO5OP3V) (dec_true factCMACJOLYFMKU) (dec_false factBXCSRMRZ6GSB) (dec_false factODCHR5XYT7OJ) (dec_false fact53PFREEVYKND) (dec_false factPL6X6S77VN4Q) (dec_false factUGMMGBQD2JSP) (dec_true factAMSSUAZOVNVE) (dec_true factIJPYHLDU4L3D) (dec_false fact5RJVU77PUF6Y) (dec_false factW64ZKMLFU4ZQ) (dec_false factZFZDASNXEAZS) (dec_true fact4W3EAKXNLJRU) (dec_false fact2XJ3NWERS3QD) (dec_true factIOEAE7EKUNVP) (dec_false factSISXLLDA6MEW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (166932 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.EuclSphere 2), inferInstance, ⟨factTHILGOQUXWGO, factIFT6THZPNUML, factCR3DHJQJOB4X⟩, realises28⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTHILGOQUXWGO), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factIFT6THZPNUML), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factCR3DHJQJOB4X)⟩, Core.mk_realises 166932 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact7ICYZMOG2IAN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factCYVBDRQPGC6U)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factU3NG2CZBGJEY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factARRKSWO5OP3V)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factCMACJOLYFMKU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factBXCSRMRZ6GSB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factODCHR5XYT7OJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact53PFREEVYKND)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factPL6X6S77VN4Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factUGMMGBQD2JSP)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factAMSSUAZOVNVE)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factIJPYHLDU4L3D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5RJVU77PUF6Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factW64ZKMLFU4ZQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factZFZDASNXEAZS)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact4W3EAKXNLJRU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact2XJ3NWERS3QD)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factIOEAE7EKUNVP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factSISXLLDA6MEW))⟩
-- 0010101000110000010: circle-three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(ContractibleSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.ThreeSphere) × unitInterval))) := ⟨fact7MKFT6MBVXHU, factK7KFH7WGXDSO, factWBFBMSBKIYJR, factWW4RMLNYBQTF, factWZGNZEFSTGJI, factGYFOJVIGY345, factDGH7EPU2RR2K, factRD6RMFCK6EUL, factKQXF3S3SMGQK, factGFWLL7JE6BPZ, fact5CTIHRUJTZJX, factK6FH63BPPLML, fact3BDQ6HGR6YVP, factPH2AT36FNQD6, factPKVMJLVBAROZ, factUO3IIWSGLVZ7, factFP4FGG7XD3ZG, factQJRYGIHWRVYB, fact26JZKPUO5CVR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Circle × TopologyByExample.ThreeSphere) × unitInterval) = (fun i ↦ (134228 : Nat).testBit i.val) :=
  Core.mk_realises 134228 (dec_false fact7MKFT6MBVXHU) (dec_false factK7KFH7WGXDSO) (dec_true factWBFBMSBKIYJR) (dec_false factWW4RMLNYBQTF) (dec_true factWZGNZEFSTGJI) (dec_false factGYFOJVIGY345) (dec_true factDGH7EPU2RR2K) (dec_false factRD6RMFCK6EUL) (dec_false factKQXF3S3SMGQK) (dec_false factGFWLL7JE6BPZ) (dec_true fact5CTIHRUJTZJX) (dec_true factK6FH63BPPLML) (dec_false fact3BDQ6HGR6YVP) (dec_false factPH2AT36FNQD6) (dec_false factPKVMJLVBAROZ) (dec_false factUO3IIWSGLVZ7) (dec_false factFP4FGG7XD3ZG) (dec_true factQJRYGIHWRVYB) (dec_false fact26JZKPUO5CVR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134228 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ⟨factXUHDONTRDQVF, factK5TXQ5FSK5UF, factLFO2DPZQIF5O⟩, realises44⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.ThreeSphere) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factXUHDONTRDQVF), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factK5TXQ5FSK5UF), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factLFO2DPZQIF5O)⟩, Core.mk_realises 134228 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact7MKFT6MBVXHU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factK7KFH7WGXDSO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWBFBMSBKIYJR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factWW4RMLNYBQTF)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWZGNZEFSTGJI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factGYFOJVIGY345)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factDGH7EPU2RR2K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factRD6RMFCK6EUL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factKQXF3S3SMGQK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factGFWLL7JE6BPZ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact5CTIHRUJTZJX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factK6FH63BPPLML)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact3BDQ6HGR6YVP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factPH2AT36FNQD6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factPKVMJLVBAROZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factUO3IIWSGLVZ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFP4FGG7XD3ZG)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factQJRYGIHWRVYB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact26JZKPUO5CVR))⟩
-- 0010111000110000000: torus-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(ContractibleSpace TopologyByExample.Wild.PTorus)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTorus)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTorus)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus)) := ⟨factSQR6CJNRXECN, factA74YXA4DUYEZ, factQYE3FJUNL7Z3, factMF7CVQ2TWLT3, factEQN6DWUALWQU, factNANK2M5E7HX3, factIF46NRJSCNWH, factBLBHD7EYXPIY, factUP2AJI2JMNXN, factMVMRMZCS4RDY, fact5J2ZO6YDF65Z, factHQXBBE4C44NJ, factPY6E4RUGLAHS, factQTC7GSVBX5NW, fact4JZ4VUIXOIQI, factCV64MP3KRIOY, factTBY7DWKH3LOQ, factKI45HRYYHTHV, factPJ5DA4GTXUWF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow (TopologyByExample.Wild.PTorus) = (fun i ↦ (3188 : Nat).testBit i.val) :=
  Core.mk_realises 3188 (dec_false factSQR6CJNRXECN) (dec_false factA74YXA4DUYEZ) (dec_true factQYE3FJUNL7Z3) (dec_false factMF7CVQ2TWLT3) (dec_true factEQN6DWUALWQU) (dec_true factNANK2M5E7HX3) (dec_true factIF46NRJSCNWH) (dec_false factBLBHD7EYXPIY) (dec_false factUP2AJI2JMNXN) (dec_false factMVMRMZCS4RDY) (dec_true fact5J2ZO6YDF65Z) (dec_true factHQXBBE4C44NJ) (dec_false factPY6E4RUGLAHS) (dec_false factQTC7GSVBX5NW) (dec_false fact4JZ4VUIXOIQI) (dec_false factCV64MP3KRIOY) (dec_false factTBY7DWKH3LOQ) (dec_false factKI45HRYYHTHV) (dec_false factPJ5DA4GTXUWF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTorus), inferInstance, ⟨factYYGKSIT2SGIW, factSLIXIE6ZIMUF, factVZ5X3PDERWPB⟩, realises60⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTorus)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTorus), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factYYGKSIT2SGIW), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSLIXIE6ZIMUF), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factVZ5X3PDERWPB)⟩, Core.mk_realises 3188 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factSQR6CJNRXECN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factA74YXA4DUYEZ)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQYE3FJUNL7Z3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMF7CVQ2TWLT3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factEQN6DWUALWQU)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factNANK2M5E7HX3)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factIF46NRJSCNWH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factBLBHD7EYXPIY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factUP2AJI2JMNXN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factMVMRMZCS4RDY)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact5J2ZO6YDF65Z)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factHQXBBE4C44NJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factPY6E4RUGLAHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factQTC7GSVBX5NW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact4JZ4VUIXOIQI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factCV64MP3KRIOY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factTBY7DWKH3LOQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factKI45HRYYHTHV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factPJ5DA4GTXUWF))⟩
-- 0000100000100000011: figure-eight-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.Sphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.Sphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.Sphere.Stick) := ⟨factABXO2HYTJVHY, fact6U4IQ26IBCVK, factWASBG4B7CSHF, factYSTESDQIYETZ, factN2T2ZRMDEFH7, factHWPTXD5W5HMR, factDRI7CP7EZZAQ, factUHSRE3GUDW6D, fact5DP6T4S7DFLQ, factTPKEYMR5L77G, factKNB3URLH7DNA, factNOCUT3XI4ROB, fact2BUQSKAMBTXI, factA4DWXMQSDVPZ, factB7QSDM5KULUP, factIXYKATAZSIUP, factTJGDHCEPHCFZ, factFEPDKPSFJBAS, factXYIIF2B7TR2Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.GraphManifoldSticks.Sphere.Stick) = (fun i ↦ (394256 : Nat).testBit i.val) :=
  Core.mk_realises 394256 (dec_false factABXO2HYTJVHY) (dec_false fact6U4IQ26IBCVK) (dec_false factWASBG4B7CSHF) (dec_false factYSTESDQIYETZ) (dec_true factN2T2ZRMDEFH7) (dec_false factHWPTXD5W5HMR) (dec_false factDRI7CP7EZZAQ) (dec_false factUHSRE3GUDW6D) (dec_false fact5DP6T4S7DFLQ) (dec_false factTPKEYMR5L77G) (dec_true factKNB3URLH7DNA) (dec_false factNOCUT3XI4ROB) (dec_false fact2BUQSKAMBTXI) (dec_false factA4DWXMQSDVPZ) (dec_false factB7QSDM5KULUP) (dec_false factIXYKATAZSIUP) (dec_false factTJGDHCEPHCFZ) (dec_true factFEPDKPSFJBAS) (dec_true factXYIIF2B7TR2Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394256 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.Sphere.Stick), inferInstance, ⟨factBXCP7GLBPJ4N, factVQN4COBVVFSV, factJMMIVDTBUVN6⟩, realises76⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.Sphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.Sphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factBXCP7GLBPJ4N), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factVQN4COBVVFSV), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJMMIVDTBUVN6)⟩, Core.mk_realises 394256 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factABXO2HYTJVHY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact6U4IQ26IBCVK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factWASBG4B7CSHF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factYSTESDQIYETZ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factN2T2ZRMDEFH7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factHWPTXD5W5HMR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factDRI7CP7EZZAQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factUHSRE3GUDW6D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact5DP6T4S7DFLQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factTPKEYMR5L77G)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factKNB3URLH7DNA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factNOCUT3XI4ROB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact2BUQSKAMBTXI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factA4DWXMQSDVPZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factB7QSDM5KULUP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factIXYKATAZSIUP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factTJGDHCEPHCFZ)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factFEPDKPSFJBAS)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factXYIIF2B7TR2Y))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
