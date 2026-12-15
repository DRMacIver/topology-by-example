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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
import TopologyByExample.Theorems.EuclideanCharts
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev spZZWYQLYU224R := TopologyByExample.FigureEight × TopologyByExample.ThreeSphere
private noncomputable abbrev spWNAHYJEIVBZO := unitInterval × unitInterval
private theorem factR5LMX7V4MLJP : ContractibleSpace (spWNAHYJEIVBZO) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factKUOPZWI4E7GA Shared01.factKUOPZWI4E7GA («conditional_rule.product-contractible» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factUALRS6IMU4I6 : SimplyConnectedSpace (spWNAHYJEIVBZO) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factOCJTHFF7Y6HF Shared01.factOCJTHFF7Y6HF («conditional_rule.product-simply-connected» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h6 : Nonempty unitInterval := inferInstance
  exact h6
private theorem factRMSX46UFY3AE : TopologyByExample.AbelianFundamentalGroupSpace (spWNAHYJEIVBZO) :=
  have _h7 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h8 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicY4TS5ZRCONYK _ _ Shared01.factERXVCC552O46 Shared01.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factWSXRONY7R5EC : TopologyByExample.FiniteFundamentalGroupSpace (spWNAHYJEIVBZO) :=
  have _h11 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h12 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicY4TS5ZRCONYK _ _ Shared01.factP63KEP37MBU5 Shared01.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factZLT6CIQET7VD : TopologyByExample.TorsionFreeFundamentalGroupSpace (spWNAHYJEIVBZO) :=
  have _h15 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h16 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicY4TS5ZRCONYK _ _ Shared01.factWZYTKGVRDETY Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factLOXCSKVSHCYO : TopologyByExample.AsphericalSpace (spWNAHYJEIVBZO) :=
  have _h19 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h20 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicY4TS5ZRCONYK _ _ Shared01.factVTRKYSP53DJD Shared01.factVTRKYSP53DJD («conditional_rule.product-aspherical» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact2A6DYXX73VFM : TopologyByExample.AdmitsHSpaceStructure (spWNAHYJEIVBZO) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factVBLXYDUTCYOT Shared01.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4DNM6BHQHNI6 : TopologyByExample.AcyclicSpace (spWNAHYJEIVBZO) :=
  propLogicJGRAGTVXNH3F _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factOKLAA7CBCLRY («conditional_rule.product-acyclic-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factE6HARS5S7RAD : TopologyByExample.RationallyAcyclicSpace (spWNAHYJEIVBZO) :=
  propLogicCL3SPW3JONZP _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factPBYDCH2OKAYR («conditional_rule.product-rationally-acyclic-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factA5LVLAUDUSWJ : TopologyByExample.TrivialFirstHomologySpace (spWNAHYJEIVBZO) :=
  propLogicCL3SPW3JONZP _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factAXCPW6GDAWAS («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factXNTR5KECNMO2 : TopologyByExample.TorsionFreeHomologySpace (spWNAHYJEIVBZO) :=
  propLogicCL3SPW3JONZP _ _ _ Shared01.factKUOPZWI4E7GA Shared01.fact72EY3N6E63R5 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact3ZC45XDJMTN6 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spWNAHYJEIVBZO)) :=
  propLogicFNLW2CJ4MOD3 _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factBFEQHTSZOIDB («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factTA2DNPNQC2N5 : TopologyByExample.FixedPointProperty (spWNAHYJEIVBZO) := TopologyByExample.unitInterval_sq_fixedPointProperty
private theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem factCO2QYE46HMX6 : ¬(DiscreteTopology (spWNAHYJEIVBZO)) :=
  have _h38 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ fact2ITWKRYHGREN («conditional_rule.product-discrete-first-factor» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factAHCPT7RMYVQ5 : ¬(Subsingleton (spWNAHYJEIVBZO)) :=
  propLogicBTI3WTX5LYSO _ _ factCO2QYE46HMX6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spWNAHYJEIVBZO)))
private theorem factU4TEMGNVICEK : ¬(TopologyByExample.DimAtMostOneSpace (spWNAHYJEIVBZO)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
private theorem factSOHDQYB3XXLW : ¬(TopologyByExample.HomogeneousSpace (spWNAHYJEIVBZO)) := TopologyByExample.unitInterval_sq_not_homogeneous
private theorem factUVKATH4N2ZRH : ¬(TopologyByExample.BihomogeneousSpace (spWNAHYJEIVBZO)) :=
  propLogicHSOW4744KAQM _ _ factSOHDQYB3XXLW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWNAHYJEIVBZO)))
private theorem factTLAWNVK5CBCN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWNAHYJEIVBZO)) :=
  propLogicHSOW4744KAQM _ _ factUVKATH4N2ZRH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWNAHYJEIVBZO)))
private theorem fact23WGZX7ZF5MU : TopologyByExample.FinitelyManyOrbitsSpace (spWNAHYJEIVBZO) := TopologyByExample.unitInterval_sq_finitelyManyOrbits
private theorem factY24PTPRAILPI : TopologyByExample.HomeomorphismFixedPointProperty (spWNAHYJEIVBZO) :=
  propLogic2ONNXVYZFURY _ _ factTA2DNPNQC2N5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (spWNAHYJEIVBZO)))
private theorem factTIC57WQPOWNC : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) := TopologyByExample.LocalModels.interval
private theorem fact2EQETW5VIBJO : LocallyCompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factTIC57WQPOWNC (fun h1 ↦ «conditional_rule.locally-half-line-implies-locally-compact» (X := (unitInterval)) (h1 := h1))
private theorem factWJSC4AXBNRZT : TopologyByExample.CWComplexSpace (spWNAHYJEIVBZO) :=
  propLogicV5NG7MQCDZND _ _ _ Shared01.fact6JIIX4VPO64F Shared01.fact6JIIX4VPO64F fact2EQETW5VIBJO («conditional_rule.product-cw-complex-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact3YVPOQMD34NH : PreconnectedSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared01.factS4LGU2DRFLIA Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factZU6FJVQVEKKR : CompactSpace (spWNAHYJEIVBZO) :=
  propLogic42THJ6MRAORO _ _ Shared01.fact4WUNBJAIIFDP Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factC54M5M4RSQU2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.notAspherical
private theorem factQZEJIA2WZWBE : ¬(ContractibleSpace TopologyByExample.CircleSphereStick) :=
  propLogicBTI3WTX5LYSO _ _ factC54M5M4RSQU2 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact2TL3ZM4NW4WZ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.infiniteGroup
private theorem factYLNFIILFVZN6 : ¬(SimplyConnectedSpace TopologyByExample.CircleSphereStick) :=
  propLogicBTI3WTX5LYSO _ _ fact2TL3ZM4NW4WZ (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.CircleSphereStick)))
private theorem factWKAPXYK7SMQQ : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.abelian
private theorem factOOJB7TWFSVOQ : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.torsionFreeGroup
private theorem fact35I6ZSX7J74W : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.noHSpace
private theorem factJRBZYOHMHYKR : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.euler
private theorem factRLCQMR47Q35M : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleSphereStick) :=
  propLogicMWKKQGY7A2YT _ _ factJRBZYOHMHYKR (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CircleSphereStick)))
private theorem factP2VCRMX2QIOR : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleSphereStick) :=
  propLogicHSOW4744KAQM _ _ factRLCQMR47Q35M (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.CircleSphereStick)))
private theorem factZ5PIZ53GLNT5 : TopologyByExample.CWComplexSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.cw
private theorem factOPNGXO3HDW42 : PreconnectedSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.connected
private theorem factLB3Z5WDLQ23D : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleSphereStick :=
  propLogicIRMZMUXRMMDI _ _ _ factZ5PIZ53GLNT5 factOPNGXO3HDW42 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CircleSphereStick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionM2ZJGPUJ3H5H : Nonempty TopologyByExample.CircleSphereStick := by
  have h66 : Nonempty TopologyByExample.CircleSphereStick := inferInstance
  exact h66
private theorem factB6ZLYZ3WWRQJ : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleSphereStick) :=
  have _h67 : Nonempty TopologyByExample.CircleSphereStick := conditionM2ZJGPUJ3H5H
  propLogicMRIYWJYDYRXC _ _ _ _ factLB3Z5WDLQ23D factWKAPXYK7SMQQ factYLNFIILFVZN6 (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.CircleSphereStick)))
private theorem factUFCHJVF3MI6E : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.torsionFree
private theorem fact27ZUY4KGGVN7 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.noFpp
private theorem factIKLBF3CBY73X : ¬(Subsingleton TopologyByExample.CircleSphereStick) :=
  have _h70 : Nonempty TopologyByExample.CircleSphereStick := conditionM2ZJGPUJ3H5H
  propLogicBTI3WTX5LYSO _ _ fact27ZUY4KGGVN7 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleSphereStick)))
private theorem factAF2E2P4GIKEK : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.dimension
private theorem factUP6CF3E77GV4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.nonhomogeneous
private theorem factWTQGPZP3C2OA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleSphereStick) :=
  propLogicHSOW4744KAQM _ _ fact35I6ZSX7J74W (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.CircleSphereStick)))
private theorem factKBHBAVCMRNDJ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.finitelyManyOrbits
private theorem factWJEZ2QWILVNT : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.hfpp
private theorem factKUYAOYCVMJXR : CompactSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.compact
private theorem factJ3C6GHCH2ERL : ¬(ContractibleSpace (spZZWYQLYU224R)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factWC53HGOZJB66 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factOMKW35NSXOJ3 : ¬(SimplyConnectedSpace (spZZWYQLYU224R)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factBSQKWAX7RABN («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSYGSTPTDF54Q : Nonempty TopologyByExample.FigureEight := by
  have h79 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h81 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h81
private theorem fact3B6GK66Q2U7J : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spZZWYQLYU224R)) :=
  have _h80 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h82 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factALYPEDYDN2GA («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factQAZVGQ66ZWR6 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spZZWYQLYU224R)) :=
  have _h85 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h86 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factV723UHJSJHBQ («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact3ESZ34EZHYW6 : TopologyByExample.TorsionFreeFundamentalGroupSpace (spZZWYQLYU224R) :=
  have _h89 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h90 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared01.factHDK3M54VYGXE Shared01.fact2RIIFWGKD3L2 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factK6375VLYSU4B : ¬(TopologyByExample.AsphericalSpace (spZZWYQLYU224R)) :=
  have _h93 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h94 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicOANGXDX5MQHV _ _ _ Shared01.factTCAIVQYU4M7A («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factUB3CWFQH5KDT : ¬(TopologyByExample.AdmitsHSpaceStructure (spZZWYQLYU224R)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factS7FW6IVVS4OJ («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact2VYK45I26V4Z : ¬(TopologyByExample.TrivialFirstHomologySpace (spZZWYQLYU224R)) := TopologyByExample.GraphProducts.ThreeSphere.firstHomology
private theorem fact3MOWJWWCW5XV : ¬(TopologyByExample.AcyclicSpace (spZZWYQLYU224R)) :=
  propLogicHSOW4744KAQM _ _ fact2VYK45I26V4Z (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (spZZWYQLYU224R)))
private theorem factGIER4K43IF5H : ¬(TopologyByExample.RationallyAcyclicSpace (spZZWYQLYU224R)) :=
  have _h101 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h102 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact3EHPIHFNVQMT («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact6RX3WKB5O47D : TopologyByExample.TorsionFreeHomologySpace (spZZWYQLYU224R) := TopologyByExample.GraphProducts.ThreeSphere.homology
private theorem factY7UKIJBNB7EU : TopologyByExample.EulerCharacteristicZeroSpace (spZZWYQLYU224R) := TopologyByExample.GraphProducts.ThreeSphere.euler
private theorem factDGYIWOC7MPMA : ¬(TopologyByExample.FixedPointProperty (spZZWYQLYU224R)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factLFLAOEM6L7OI («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factCL66A42BSX2V : ¬(Subsingleton (spZZWYQLYU224R)) :=
  propLogicHSOW4744KAQM _ _ fact2VYK45I26V4Z (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (spZZWYQLYU224R)))
private theorem factK2QUPUR4W2TE : ¬(TopologyByExample.DimAtMostOneSpace (spZZWYQLYU224R)) :=
  have _h109 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h110 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factS6HDJDEOQBF4 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact72LCCAVQR4HQ : ¬(TopologyByExample.HomogeneousSpace (spZZWYQLYU224R)) := TopologyByExample.GraphProducts.ThreeSphere.nonhomogeneous
private theorem factPOU45R6ZHB7R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZZWYQLYU224R)) :=
  propLogicHSOW4744KAQM _ _ factUB3CWFQH5KDT (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spZZWYQLYU224R)))
private theorem factIGOZBF52G6ST : TopologyByExample.FinitelyManyOrbitsSpace (spZZWYQLYU224R) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZSCHLDHA7DCB Shared01.factS2ZSXEEMJHDO (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factGUM5J6LZA3TR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZZWYQLYU224R)) :=
  have _h117 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h118 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factHZKXCWU33GPA («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factJINR7CSK2UR6 : TopologyByExample.CWComplexSpace (spZZWYQLYU224R) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factBCQQABHE4A3O Shared01.factNN2VSXDNVNFI Shared01.factECWPPFPCGGGA («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factSG4HFCEYAKVP : PreconnectedSpace (spZZWYQLYU224R) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factFOHRTKCH4RWN Shared01.factTINKHBCWGAGN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factEQC2GN3GELJ4 : CompactSpace (spZZWYQLYU224R) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factENDJHKQMTT5H Shared01.fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factXNAQA6WHL6U3 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.asph
private theorem factI3B5WQTTDAB2 : ¬(ContractibleSpace TopologyByExample.Wild.PTube) :=
  propLogicBTI3WTX5LYSO _ _ factXNAQA6WHL6U3 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTube)))
private theorem factQZTWWENFAK2T : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.finite
private theorem fact4MITREP7MEG6 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTube) :=
  propLogicBTI3WTX5LYSO _ _ factQZTWWENFAK2T (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTube)))
private theorem factM6LVEN4I5L2R : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.abelian
private theorem factX3FG6K2YR7AO : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.torsion
private theorem factU4VYB6VRNJZ7 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.hspace
private theorem factYNNWKW7ZEXWD : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.euler
private theorem factYOFMLBBNQSXG : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube) :=
  propLogicMWKKQGY7A2YT _ _ factYNNWKW7ZEXWD (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTube)))
private theorem factHDLGMBMCDSS4 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube) :=
  propLogicHSOW4744KAQM _ _ factYOFMLBBNQSXG (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTube)))
private theorem factJP53Q5U4YBX7 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.cw
private theorem factZHZKLOLTBJEJ : PreconnectedSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.connected
private theorem factF2FYEVWQRG7M : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTube :=
  propLogicIRMZMUXRMMDI _ _ _ factJP53Q5U4YBX7 factZHZKLOLTBJEJ (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3NFB5VEC2R3H : Nonempty TopologyByExample.Wild.PTube := by
  have h137 : Nonempty TopologyByExample.Wild.PTube := inferInstance
  exact h137
private theorem factZL635A3XHVXX : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube) :=
  have _h138 : Nonempty TopologyByExample.Wild.PTube := condition3NFB5VEC2R3H
  propLogicMRIYWJYDYRXC _ _ _ _ factF2FYEVWQRG7M factM6LVEN4I5L2R fact4MITREP7MEG6 (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PTube)))
private theorem factRBYTMQDRQ36C : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.hom
private theorem factF6DWE4XQVYBH : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.hfpp
private theorem factYG2RJBGIE63X : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube) :=
  propLogicHSOW4744KAQM _ _ factF6DWE4XQVYBH (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTube)))
private theorem factGPN6LD233TAZ : ¬(Subsingleton TopologyByExample.Wild.PTube) :=
  propLogicBTI3WTX5LYSO _ _ factXNAQA6WHL6U3 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTube)))
private theorem factFOH2BYASTYPW : CompactSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.compact
private theorem factMBJZ66B3ACK2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.orbits
private theorem factYIA4FLAS7ITK : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factJP53Q5U4YBX7 factFOH2BYASTYPW factMBJZ66B3ACK2 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube)))
private theorem factCCDFO6CER4JS : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube) :=
  propLogicBTI3WTX5LYSO _ _ factMBJZ66B3ACK2 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube)))
private theorem fact7GPK42RAX7IH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube) :=
  propLogicHSOW4744KAQM _ _ factU4VYB6VRNJZ7 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PTube)))
private theorem factAO5FPLYJDPYK : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.asph
private theorem factXHLAQ2MNDYHM : ¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factAO5FPLYJDPYK (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem factSOII4HAYMM7S : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.torsion
private theorem factODDZZGTLMWQX : ¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicHSOW4744KAQM _ _ factSOII4HAYMM7S (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact4GKTDD6PNYU5 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.abelian
private theorem fact2N5HQXP5RR6F : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.finiteGroup
private theorem factOP64G2XQGJKQ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.hspace
private theorem fact5DYMRD6AA23G : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.cw
private theorem fact3MY3SR4MGPKD : CompactSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.compact
private theorem factL5ZZFZDZMNH5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.noFpp
private theorem factXQKT6EMWCZOI : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ fact5DYMRD6AA23G fact3MY3SR4MGPKD factL5ZZFZDZMNH5 (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact62E2TRM6OQQ5 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicHSOW4744KAQM _ _ factXQKT6EMWCZOI (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact4AHC7LXV7HQW : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.connected
private theorem factFAM5VEIC3SQP : TopologyByExample.PathPreconnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ fact5DYMRD6AA23G fact4AHC7LXV7HQW (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionODP6WKVCHUHJ : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := by
  have h161 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := inferInstance
  exact h161
private theorem factGYL6GMKMDFQK : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  have _h162 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := conditionODP6WKVCHUHJ
  propLogicMRIYWJYDYRXC _ _ _ _ factFAM5VEIC3SQP fact4GKTDD6PNYU5 factODDZZGTLMWQX (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem fact22JCWIDB77D4 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factFAM5VEIC3SQP fact4GKTDD6PNYU5 factSOII4HAYMM7S (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem factOM7UUSDIM5LY : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.euler
private theorem factSWRS4WRQTYQI : ¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  have _h167 : Nonempty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := conditionODP6WKVCHUHJ
  propLogicBTI3WTX5LYSO _ _ factL5ZZFZDZMNH5 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem factZDD67NJLO5PM : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicO44TQQB2FZ6L _ _ _ _ _ fact5DYMRD6AA23G fact4AHC7LXV7HQW fact3MY3SR4MGPKD factAO5FPLYJDPYK (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem factXEVGRCD572KI : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := TopologyByExample.SphereManifolds.RealProjectivePlane.nonhomogeneous
private theorem factWSE6KS4ATSHB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) :=
  propLogicHSOW4744KAQM _ _ factOP64G2XQGJKQ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)))
private theorem factZ6ZZPBOB7FIA : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.orbits
private theorem fact5YTJXZTXSHJ4 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick := TopologyByExample.SphereManifolds.RealProjectivePlane.hfpp
-- 1111111111101000011: closed-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (ContractibleSpace (unitInterval × unitInterval)) ∧ (SimplyConnectedSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.AdmitsHSpaceStructure (unitInterval × unitInterval)) ∧ (TopologyByExample.AcyclicSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.RationallyAcyclicSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TrivialFirstHomologySpace (unitInterval × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (unitInterval × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (unitInterval × unitInterval))) ∧ (TopologyByExample.FixedPointProperty (unitInterval × unitInterval)) ∧ (¬(Subsingleton (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (unitInterval × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (unitInterval × unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (unitInterval × unitInterval)) := ⟨factR5LMX7V4MLJP, factUALRS6IMU4I6, factRMSX46UFY3AE, factWSXRONY7R5EC, factZLT6CIQET7VD, factLOXCSKVSHCYO, fact2A6DYXX73VFM, fact4DNM6BHQHNI6, factE6HARS5S7RAD, factA5LVLAUDUSWJ, factXNTR5KECNMO2, fact3ZC45XDJMTN6, factTA2DNPNQC2N5, factAHCPT7RMYVQ5, factU4TEMGNVICEK, factSOHDQYB3XXLW, factTLAWNVK5CBCN, fact23WGZX7ZF5MU, factY24PTPRAILPI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (unitInterval × unitInterval) = (fun i ↦ (399359 : Nat).testBit i.val) :=
  Core.mk_realises 399359 (dec_true factR5LMX7V4MLJP) (dec_true factUALRS6IMU4I6) (dec_true factRMSX46UFY3AE) (dec_true factWSXRONY7R5EC) (dec_true factZLT6CIQET7VD) (dec_true factLOXCSKVSHCYO) (dec_true fact2A6DYXX73VFM) (dec_true fact4DNM6BHQHNI6) (dec_true factE6HARS5S7RAD) (dec_true factA5LVLAUDUSWJ) (dec_true factXNTR5KECNMO2) (dec_false fact3ZC45XDJMTN6) (dec_true factTA2DNPNQC2N5) (dec_false factAHCPT7RMYVQ5) (dec_false factU4TEMGNVICEK) (dec_false factSOHDQYB3XXLW) (dec_false factTLAWNVK5CBCN) (dec_true fact23WGZX7ZF5MU) (dec_true factY24PTPRAILPI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (399359 : Nat).testBit i.val) := by
  first
  | exact ⟨(unitInterval × unitInterval), inferInstance, ⟨factWJSC4AXBNRZT, fact3YVPOQMD34NH, factZU6FJVQVEKKR⟩, realises13⟩
  | let smallEquiv := (equivShrink.{0} (unitInterval × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (unitInterval × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factWJSC4AXBNRZT), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact3YVPOQMD34NH), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factZU6FJVQVEKKR)⟩, Core.mk_realises 399359 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr factR5LMX7V4MLJP)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factUALRS6IMU4I6)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factRMSX46UFY3AE)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWSXRONY7R5EC)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factZLT6CIQET7VD)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factLOXCSKVSHCYO)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact2A6DYXX73VFM)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr fact4DNM6BHQHNI6)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factE6HARS5S7RAD)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factA5LVLAUDUSWJ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factXNTR5KECNMO2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact3ZC45XDJMTN6)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factTA2DNPNQC2N5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factAHCPT7RMYVQ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factU4TEMGNVICEK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factSOHDQYB3XXLW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factTLAWNVK5CBCN)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact23WGZX7ZF5MU)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factY24PTPRAILPI))⟩
-- 0010100000110000011: circle-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(ContractibleSpace TopologyByExample.CircleSphereStick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick)) ∧ (¬(Subsingleton TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick) := ⟨factQZEJIA2WZWBE, factYLNFIILFVZN6, factWKAPXYK7SMQQ, fact2TL3ZM4NW4WZ, factOOJB7TWFSVOQ, factC54M5M4RSQU2, fact35I6ZSX7J74W, factP2VCRMX2QIOR, factRLCQMR47Q35M, factB6ZLYZ3WWRQJ, factUFCHJVF3MI6E, factJRBZYOHMHYKR, fact27ZUY4KGGVN7, factIKLBF3CBY73X, factAF2E2P4GIKEK, factUP6CF3E77GV4, factWTQGPZP3C2OA, factKBHBAVCMRNDJ, factWJEZ2QWILVNT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (TopologyByExample.CircleSphereStick) = (fun i ↦ (396308 : Nat).testBit i.val) :=
  Core.mk_realises 396308 (dec_false factQZEJIA2WZWBE) (dec_false factYLNFIILFVZN6) (dec_true factWKAPXYK7SMQQ) (dec_false fact2TL3ZM4NW4WZ) (dec_true factOOJB7TWFSVOQ) (dec_false factC54M5M4RSQU2) (dec_false fact35I6ZSX7J74W) (dec_false factP2VCRMX2QIOR) (dec_false factRLCQMR47Q35M) (dec_false factB6ZLYZ3WWRQJ) (dec_true factUFCHJVF3MI6E) (dec_true factJRBZYOHMHYKR) (dec_false fact27ZUY4KGGVN7) (dec_false factIKLBF3CBY73X) (dec_false factAF2E2P4GIKEK) (dec_false factUP6CF3E77GV4) (dec_false factWTQGPZP3C2OA) (dec_true factKBHBAVCMRNDJ) (dec_true factWJEZ2QWILVNT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396308 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CircleSphereStick), inferInstance, ⟨factZ5PIZ53GLNT5, factOPNGXO3HDW42, factKUYAOYCVMJXR⟩, realises29⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CircleSphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CircleSphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factZ5PIZ53GLNT5), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOPNGXO3HDW42), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factKUYAOYCVMJXR)⟩, Core.mk_realises 396308 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factQZEJIA2WZWBE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factYLNFIILFVZN6)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWKAPXYK7SMQQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact2TL3ZM4NW4WZ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factOOJB7TWFSVOQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factC54M5M4RSQU2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact35I6ZSX7J74W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factP2VCRMX2QIOR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factRLCQMR47Q35M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factB6ZLYZ3WWRQJ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factUFCHJVF3MI6E)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factJRBZYOHMHYKR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact27ZUY4KGGVN7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factIKLBF3CBY73X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factAF2E2P4GIKEK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factUP6CF3E77GV4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factWTQGPZP3C2OA)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factKBHBAVCMRNDJ)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factWJEZ2QWILVNT))⟩
-- 0000100000110000010: figure-eight-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere))) := ⟨factJ3C6GHCH2ERL, factOMKW35NSXOJ3, fact3B6GK66Q2U7J, factQAZVGQ66ZWR6, fact3ESZ34EZHYW6, factK6375VLYSU4B, factUB3CWFQH5KDT, fact3MOWJWWCW5XV, factGIER4K43IF5H, fact2VYK45I26V4Z, fact6RX3WKB5O47D, factY7UKIJBNB7EU, factDGYIWOC7MPMA, factCL66A42BSX2V, factK2QUPUR4W2TE, fact72LCCAVQR4HQ, factPOU45R6ZHB7R, factIGOZBF52G6ST, factGUM5J6LZA3TR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere) = (fun i ↦ (134160 : Nat).testBit i.val) :=
  Core.mk_realises 134160 (dec_false factJ3C6GHCH2ERL) (dec_false factOMKW35NSXOJ3) (dec_false fact3B6GK66Q2U7J) (dec_false factQAZVGQ66ZWR6) (dec_true fact3ESZ34EZHYW6) (dec_false factK6375VLYSU4B) (dec_false factUB3CWFQH5KDT) (dec_false fact3MOWJWWCW5XV) (dec_false factGIER4K43IF5H) (dec_false fact2VYK45I26V4Z) (dec_true fact6RX3WKB5O47D) (dec_true factY7UKIJBNB7EU) (dec_false factDGYIWOC7MPMA) (dec_false factCL66A42BSX2V) (dec_false factK2QUPUR4W2TE) (dec_false fact72LCCAVQR4HQ) (dec_false factPOU45R6ZHB7R) (dec_true factIGOZBF52G6ST) (dec_false factGUM5J6LZA3TR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134160 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.ThreeSphere), inferInstance, ⟨factJINR7CSK2UR6, factSG4HFCEYAKVP, factEQC2GN3GELJ4⟩, realises45⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factJINR7CSK2UR6), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSG4HFCEYAKVP), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factEQC2GN3GELJ4)⟩, Core.mk_realises 134160 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factJ3C6GHCH2ERL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factOMKW35NSXOJ3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3B6GK66Q2U7J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factQAZVGQ66ZWR6)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3ESZ34EZHYW6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factK6375VLYSU4B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factUB3CWFQH5KDT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact3MOWJWWCW5XV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factGIER4K43IF5H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact2VYK45I26V4Z)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact6RX3WKB5O47D)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factY7UKIJBNB7EU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factDGYIWOC7MPMA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factCL66A42BSX2V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factK2QUPUR4W2TE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact72LCCAVQR4HQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factPOU45R6ZHB7R)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factIGOZBF52G6ST)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factGUM5J6LZA3TR))⟩
-- 0010100000110000000: circle-cross-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(ContractibleSpace TopologyByExample.Wild.PTube)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube)) := ⟨factI3B5WQTTDAB2, fact4MITREP7MEG6, factM6LVEN4I5L2R, factQZTWWENFAK2T, factX3FG6K2YR7AO, factXNAQA6WHL6U3, factU4VYB6VRNJZ7, factHDLGMBMCDSS4, factYOFMLBBNQSXG, factZL635A3XHVXX, factRBYTMQDRQ36C, factYNNWKW7ZEXWD, factYG2RJBGIE63X, factGPN6LD233TAZ, factYIA4FLAS7ITK, factCCDFO6CER4JS, fact7GPK42RAX7IH, factMBJZ66B3ACK2, factF6DWE4XQVYBH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.Wild.PTube) = (fun i ↦ (3092 : Nat).testBit i.val) :=
  Core.mk_realises 3092 (dec_false factI3B5WQTTDAB2) (dec_false fact4MITREP7MEG6) (dec_true factM6LVEN4I5L2R) (dec_false factQZTWWENFAK2T) (dec_true factX3FG6K2YR7AO) (dec_false factXNAQA6WHL6U3) (dec_false factU4VYB6VRNJZ7) (dec_false factHDLGMBMCDSS4) (dec_false factYOFMLBBNQSXG) (dec_false factZL635A3XHVXX) (dec_true factRBYTMQDRQ36C) (dec_true factYNNWKW7ZEXWD) (dec_false factYG2RJBGIE63X) (dec_false factGPN6LD233TAZ) (dec_false factYIA4FLAS7ITK) (dec_false factCCDFO6CER4JS) (dec_false fact7GPK42RAX7IH) (dec_false factMBJZ66B3ACK2) (dec_false factF6DWE4XQVYBH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3092 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTube), inferInstance, ⟨factJP53Q5U4YBX7, factZHZKLOLTBJEJ, factFOH2BYASTYPW⟩, realises61⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTube)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTube), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factJP53Q5U4YBX7), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factZHZKLOLTBJEJ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factFOH2BYASTYPW)⟩, Core.mk_realises 3092 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factI3B5WQTTDAB2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4MITREP7MEG6)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factM6LVEN4I5L2R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factQZTWWENFAK2T)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factX3FG6K2YR7AO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factXNAQA6WHL6U3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factU4VYB6VRNJZ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factHDLGMBMCDSS4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factYOFMLBBNQSXG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factZL635A3XHVXX)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factRBYTMQDRQ36C)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factYNNWKW7ZEXWD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factYG2RJBGIE63X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factGPN6LD233TAZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factYIA4FLAS7ITK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factCCDFO6CER4JS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact7GPK42RAX7IH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factMBJZ66B3ACK2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factF6DWE4XQVYBH))⟩
-- 0011000000000000011: sphere-cross-rp2-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) := ⟨factXHLAQ2MNDYHM, factODDZZGTLMWQX, fact4GKTDD6PNYU5, fact2N5HQXP5RR6F, factSOII4HAYMM7S, factAO5FPLYJDPYK, factOP64G2XQGJKQ, fact62E2TRM6OQQ5, factXQKT6EMWCZOI, factGYL6GMKMDFQK, fact22JCWIDB77D4, factOM7UUSDIM5LY, factL5ZZFZDZMNH5, factSWRS4WRQTYQI, factZDD67NJLO5PM, factXEVGRCD572KI, factWSE6KS4ATSHB, factZ6ZZPBOB7FIA, fact5YTJXZTXSHJ4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick) = (fun i ↦ (393228 : Nat).testBit i.val) :=
  Core.mk_realises 393228 (dec_false factXHLAQ2MNDYHM) (dec_false factODDZZGTLMWQX) (dec_true fact4GKTDD6PNYU5) (dec_true fact2N5HQXP5RR6F) (dec_false factSOII4HAYMM7S) (dec_false factAO5FPLYJDPYK) (dec_false factOP64G2XQGJKQ) (dec_false fact62E2TRM6OQQ5) (dec_false factXQKT6EMWCZOI) (dec_false factGYL6GMKMDFQK) (dec_false fact22JCWIDB77D4) (dec_false factOM7UUSDIM5LY) (dec_false factL5ZZFZDZMNH5) (dec_false factSWRS4WRQTYQI) (dec_false factZDD67NJLO5PM) (dec_false factXEVGRCD572KI) (dec_false factWSE6KS4ATSHB) (dec_true factZ6ZZPBOB7FIA) (dec_true fact5YTJXZTXSHJ4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (393228 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.RealProjectivePlane.Stick), inferInstance, ⟨fact5DYMRD6AA23G, fact4AHC7LXV7HQW, fact3MY3SR4MGPKD⟩, realises77⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.RealProjectivePlane.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact5DYMRD6AA23G), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact4AHC7LXV7HQW), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact3MY3SR4MGPKD)⟩, Core.mk_realises 393228 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factXHLAQ2MNDYHM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factODDZZGTLMWQX)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4GKTDD6PNYU5)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact2N5HQXP5RR6F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factSOII4HAYMM7S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factAO5FPLYJDPYK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factOP64G2XQGJKQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact62E2TRM6OQQ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factXQKT6EMWCZOI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factGYL6GMKMDFQK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact22JCWIDB77D4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factOM7UUSDIM5LY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factL5ZZFZDZMNH5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factSWRS4WRQTYQI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factZDD67NJLO5PM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factXEVGRCD572KI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factWSE6KS4ATSHB)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factZ6ZZPBOB7FIA)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact5YTJXZTXSHJ4))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
