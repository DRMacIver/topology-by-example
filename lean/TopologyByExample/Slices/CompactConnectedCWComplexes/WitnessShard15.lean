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
import TopologyByExample.Spaces.AntipodalSequences
import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
import TopologyByExample.Spaces.CWKleinHomology
import TopologyByExample.Spaces.CWKleinMotion
public import TopologyByExample.Spaces.CWKleinProducts
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.Presentation.Cells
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
import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.SeparationQuotientProduct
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp26Z3WHD64LHA := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval
private noncomputable abbrev spE4EJYPZUV3SA := TopologyByExample.CWKleinBottle × unitInterval
private theorem factUYRWBBDOXHQU : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem fact2R4YCNHBYQIA : SimplyConnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factUYRWBBDOXHQU (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (Unit)))
private theorem factGEORFBCAEQOG : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem factYPQ47NXX3HNU : TopologyByExample.AbelianFundamentalGroupSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factGEORFBCAEQOG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (Unit)))
private theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
private theorem factT3HPW276L7DE : TopologyByExample.FiniteFundamentalGroupSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (Unit)))
private theorem factVBUKDDD3PMGC : TopologyByExample.TorsionFreeFundamentalGroupSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-fundamental-group» (X := (Unit)))
private theorem factTWPRK3DDTEUZ : TopologyByExample.AsphericalSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factUYRWBBDOXHQU (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (Unit)))
private theorem factSU4F6JVSVEMJ : TopologyByExample.AdmitsHSpaceStructure Unit :=
  propLogic2ONNXVYZFURY _ _ factGEORFBCAEQOG (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Unit)))
private theorem fact3VN2I3DDEIVQ : TopologyByExample.AcyclicSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factUYRWBBDOXHQU (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (Unit)))
private theorem factUHFQXUFSOUBJ : TopologyByExample.RationallyAcyclicSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factUYRWBBDOXHQU (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Unit)))
private theorem factLEW2253MD3YU : TopologyByExample.TrivialFirstHomologySpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (Unit)))
private theorem factLRVZ3GGKZYDH : TopologyByExample.TorsionFreeHomologySpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (Unit)))
private theorem fact5UZTWVOYYEPI : TopologyByExample.BiconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h24 : Nonempty Unit := inferInstance
  exact h24
private theorem factIZXEKSIDISTM : ¬(TopologyByExample.EulerCharacteristicZeroSpace Unit) :=
  have _h25 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic5WFBFOOQH3TN _ _ fact5UZTWVOYYEPI (fun _ ↦ «conditional_rule.nonempty-biconnected-implies-not-euler-characteristic-zero» (X := (Unit)))
private theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem factT4ZJQN437INL : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
private theorem factI2I5MRTH6M7O : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factGEORFBCAEQOG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem factWHTWB7WWYXVA : TopologyByExample.HomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factI2I5MRTH6M7O (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem factOLGLR5ZMB4EB : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
private theorem factVI2MFZXAHSYN : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
private theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem factCBPUPQBNNFUG : PreconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
private theorem factKRFHUIPBMNGK : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.rat
private theorem factMLPPP46YS5VM : ¬(ContractibleSpace TopologyByExample.Wild.WSphere) :=
  propLogicHSOW4744KAQM _ _ factKRFHUIPBMNGK (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WSphere)))
private theorem factPTXPCYTITAZY : SimplyConnectedSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.simply
private theorem factQRIMQTFG3TYU : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factPTXPCYTITAZY (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem factF36KPM32SDIT : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factPTXPCYTITAZY (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact7GCYXOP3CANM : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSphere :=
  propLogic2ONNXVYZFURY _ _ factPTXPCYTITAZY (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WSphere)))
private theorem factCILXPYBUYUYY : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSphere) :=
  propLogicHSOW4744KAQM _ _ factKRFHUIPBMNGK (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WSphere)))
private theorem factLLXKJOZSA2ZW : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSphere) :=
  propLogic7P4VMALEVM6E _ _ _ factPTXPCYTITAZY factCILXPYBUYUYY (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-acyclic» (X := (TopologyByExample.Wild.WSphere)))
private theorem factVSXHQIT4CL2T : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.hspace
private theorem factNCTTOHX24LCE : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSphere :=
  propLogic2ONNXVYZFURY _ _ factPTXPCYTITAZY (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WSphere)))
private theorem factSKYLWDTYHRI7 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.hom
private theorem factZTBFQ2WQ2M4D : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.euler
private theorem fact7NB5DXJOG5A6 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionZ54YDX5VW6G3 : Nonempty TopologyByExample.Wild.WSphere := by
  have h56 : Nonempty TopologyByExample.Wild.WSphere := inferInstance
  exact h56
private theorem factEWCC7K6TNUQA : ¬(Subsingleton TopologyByExample.Wild.WSphere) :=
  have _h57 : Nonempty TopologyByExample.Wild.WSphere := conditionZ54YDX5VW6G3
  propLogicBTI3WTX5LYSO _ _ fact7NB5DXJOG5A6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WSphere)))
private theorem factTI77X467TVH4 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.cw
private theorem factSVRYHBPSLHMJ : CompactSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.compact
private theorem factV3EEPTXW5A4G : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere) := TopologyByExample.Wild.WSphere.orbits
private theorem factSWXY6YYINRKQ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSphere) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factTI77X467TVH4 factSVRYHBPSLHMJ factV3EEPTXW5A4G (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact7TBMIJKMEVRX : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSphere) :=
  propLogicBTI3WTX5LYSO _ _ factV3EEPTXW5A4G (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSphere)))
private theorem fact6N36JST2RDKI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSphere) :=
  propLogicHSOW4744KAQM _ _ factVSXHQIT4CL2T (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WSphere)))
private theorem factDZNCIRRUVFSY : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.hfpp
private theorem factY3HL4GCNJB4U : PreconnectedSpace TopologyByExample.Wild.WSphere := TopologyByExample.Wild.WSphere.connected
private theorem fact3CINEBFN4YPN : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_torsionFreeHomology
private theorem factXCMCVIZVQOYU : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ fact3CINEBFN4YPN (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
private theorem fact2R4CGD57AEXL : ¬(ContractibleSpace TopologyByExample.CWKleinBottle) :=
  propLogicBTI3WTX5LYSO _ _ factXCMCVIZVQOYU (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.CWKleinBottle)))
private theorem factPSBIBSOJR4QK : ¬(ContractibleSpace (spE4EJYPZUV3SA)) :=
  propLogic5AHXCUDKUIYD _ _ _ fact2R4CGD57AEXL («conditional_rule.product-contractible» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factLJ5LDNXJ4SJW : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_trivialFirstHomology
private theorem factK2DT5MCXBK25 : ¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ factLJ5LDNXJ4SJW (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.CWKleinBottle)))
private theorem factVJTKGGKWAQSY : ¬(SimplyConnectedSpace (spE4EJYPZUV3SA)) :=
  propLogic5AHXCUDKUIYD _ _ _ factK2DT5MCXBK25 («conditional_rule.product-simply-connected» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factHOG3IFCTAHDH : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.cwComplexSpace
private theorem factHNXDTAKJEAQC : CompactSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.compact
private theorem factQPLD6XAFR64L : PreconnectedSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.connected
private theorem factWT2YFFURK2JM : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.aspherical
private theorem fact7O6OG5K6MFOM : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle) :=
  propLogicCX6NTT4M36EU _ _ _ _ _ _ factHOG3IFCTAHDH factHNXDTAKJEAQC factQPLD6XAFR64L factWT2YFFURK2JM fact3CINEBFN4YPN (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYZAO6EC2W2NS : Nonempty TopologyByExample.CWKleinBottle := by
  have h78 : Nonempty TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.nonempty
  exact h78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h80 : Nonempty unitInterval := inferInstance
  exact h80
private theorem factIQX7BFPSYXHT : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spE4EJYPZUV3SA)) :=
  have _h79 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h81 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ fact7O6OG5K6MFOM («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factPZ2VKOEEC2LU : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle :=
  propLogic6OOMF226FIUI _ _ _ _ factHNXDTAKJEAQC factHOG3IFCTAHDH factWT2YFFURK2JM (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
private theorem fact35IJSWHYTJHM : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPZ2VKOEEC2LU fact7O6OG5K6MFOM (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
private theorem factE7J4BTIRDGL5 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spE4EJYPZUV3SA)) :=
  have _h88 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h89 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ fact35IJSWHYTJHM («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factBZJB2GYFR7AG : TopologyByExample.TorsionFreeFundamentalGroupSpace (spE4EJYPZUV3SA) :=
  have _h92 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h93 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ factPZ2VKOEEC2LU Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factYE23XEK5SAAJ : TopologyByExample.AsphericalSpace (spE4EJYPZUV3SA) :=
  have _h96 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h97 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ factWT2YFFURK2JM Shared01.factVTRKYSP53DJD («conditional_rule.product-aspherical» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factXFYBBV3ERK54 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CWKleinBottle :=
  propLogicIRMZMUXRMMDI _ _ _ factHOG3IFCTAHDH factQPLD6XAFR64L (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CWKleinBottle)))
private theorem factYJ7BZYG7EG3Z : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle) :=
  propLogic7P4VMALEVM6E _ _ _ factXFYBBV3ERK54 fact7O6OG5K6MFOM (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
private theorem factJ2QEFGQPNWXH : ¬(TopologyByExample.AdmitsHSpaceStructure (spE4EJYPZUV3SA)) :=
  propLogic5AHXCUDKUIYD _ _ _ factYJ7BZYG7EG3Z («conditional_rule.product-h-space» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factGXDFV2G63ZUH : ¬(TopologyByExample.AcyclicSpace (spE4EJYPZUV3SA)) :=
  have _h106 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h107 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ factXCMCVIZVQOYU («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact6R2AXAJOYNDB : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.euler
private theorem fact5OEPQFSACTRH : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle) :=
  propLogicMWKKQGY7A2YT _ _ fact6R2AXAJOYNDB (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle)))
private theorem factA4I4V2FAVVCE : ¬(TopologyByExample.RationallyAcyclicSpace (spE4EJYPZUV3SA)) :=
  have _h112 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h113 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ fact5OEPQFSACTRH («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factM5JVBJZPIJ3H : ¬(TopologyByExample.TrivialFirstHomologySpace (spE4EJYPZUV3SA)) :=
  have _h116 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h117 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ factLJ5LDNXJ4SJW («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factPRJGFQJGJD7C : ¬(TopologyByExample.TorsionFreeHomologySpace (spE4EJYPZUV3SA)) :=
  have _h120 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h121 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ fact3CINEBFN4YPN («conditional_rule.product-torsion-free-homology-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factTAFQ5CF7BMSZ : TopologyByExample.EulerCharacteristicZeroSpace (spE4EJYPZUV3SA) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA fact6R2AXAJOYNDB («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact7HAXD3IRR433 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_hfpp
private theorem factZVEY2K4TZ2UH : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ fact7HAXD3IRR433 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CWKleinBottle)))
private theorem factJ3LRAZMLWVY4 : ¬(TopologyByExample.FixedPointProperty (spE4EJYPZUV3SA)) :=
  propLogicGLM7WZDV2DA5 _ _ _ factZVEY2K4TZ2UH («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factE6TRXWDPTF7O : ¬(ZeroDimensionalSpace TopologyByExample.CWKleinBottle) :=
  have _h133 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  propLogicMWKKQGY7A2YT _ _ fact6R2AXAJOYNDB (fun _ ↦ «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle)))
private theorem fact44Z6LR3275XL : ¬(DiscreteTopology TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ factE6TRXWDPTF7O (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CWKleinBottle)))
private theorem factMODLUBMBBIXF : ¬(DiscreteTopology (spE4EJYPZUV3SA)) :=
  have _h136 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ fact44Z6LR3275XL («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact6YC3LTP5YS7S : ¬(Subsingleton (spE4EJYPZUV3SA)) :=
  propLogicBTI3WTX5LYSO _ _ factMODLUBMBBIXF (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spE4EJYPZUV3SA)))
private theorem factNKBSMDWN6ANG : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factHOG3IFCTAHDH factHNXDTAKJEAQC fact3CINEBFN4YPN (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
private theorem factPPQT2XCLPKCC : ¬(TopologyByExample.DimAtMostOneSpace (spE4EJYPZUV3SA)) :=
  have _h142 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h143 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ factNKBSMDWN6ANG («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact7SNZPRT3Y2MY : ¬(TopologyByExample.HomogeneousSpace (spE4EJYPZUV3SA)) := TopologyByExample.CWKleinBottle.cylinder_not_homogeneous
private theorem factV6ILUQCTJA6W : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spE4EJYPZUV3SA)) :=
  propLogicHSOW4744KAQM _ _ factJ2QEFGQPNWXH (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spE4EJYPZUV3SA)))
private theorem fact2LBI7YVBSTS6 : TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.homogeneous
private theorem factH7FDJIE6I575 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle :=
  propLogicOVQ5B3QYRHE2 _ _ fact2LBI7YVBSTS6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)))
private theorem fact44MPIYLARF2T : TopologyByExample.FinitelyManyOrbitsSpace (spE4EJYPZUV3SA) :=
  propLogicB6XQEAJICZUX _ _ _ factH7FDJIE6I575 Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact4KAPL3U2PQGA : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spE4EJYPZUV3SA)) :=
  have _h152 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h153 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ fact7HAXD3IRR433 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factCEPOGUGUVMEP : LocallyCompactSpace TopologyByExample.CWKleinBottle :=
  propLogicIRMZMUXRMMDI _ _ _ factHOG3IFCTAHDH factHNXDTAKJEAQC (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.CWKleinBottle)))
private theorem factPAULCG34J7KD : TopologyByExample.CWComplexSpace (spE4EJYPZUV3SA) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ factHOG3IFCTAHDH Shared01.fact6JIIX4VPO64F factCEPOGUGUVMEP («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factVJISAJMUYWZ4 : PreconnectedSpace (spE4EJYPZUV3SA) :=
  propLogicB6XQEAJICZUX _ _ _ factQPLD6XAFR64L Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem factCBK22HJBHOQ4 : CompactSpace (spE4EJYPZUV3SA) :=
  propLogicB6XQEAJICZUX _ _ _ factHNXDTAKJEAQC Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (unitInterval)))
private theorem fact6PHOU7EQVO5Q : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.rat
private theorem factYDLPU64HMH5I : ¬(ContractibleSpace TopologyByExample.Wild.PSphere) :=
  propLogicHSOW4744KAQM _ _ fact6PHOU7EQVO5Q (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PSphere)))
private theorem factOKI2CX2A5S7C : SimplyConnectedSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.simply
private theorem factXBFVJGKQGMS7 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factOKI2CX2A5S7C (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem factJH6XRPFZOHCM : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factOKI2CX2A5S7C (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem factTXOYIVNKP6WX : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PSphere :=
  propLogic2ONNXVYZFURY _ _ factOKI2CX2A5S7C (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PSphere)))
private theorem factZBLWBEXDKVVP : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PSphere) :=
  propLogicHSOW4744KAQM _ _ fact6PHOU7EQVO5Q (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PSphere)))
private theorem fact7SHPN7ALO6KW : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PSphere) :=
  propLogic7P4VMALEVM6E _ _ _ factOKI2CX2A5S7C factZBLWBEXDKVVP (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-acyclic» (X := (TopologyByExample.Wild.PSphere)))
private theorem factGWXO7V46YLA7 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.hspace
private theorem fact2WO624GHNKFU : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PSphere :=
  propLogic2ONNXVYZFURY _ _ factOKI2CX2A5S7C (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PSphere)))
private theorem factWZHGEXEHXA2E : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.hom
private theorem factGXQ54R5T3X3S : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.euler
private theorem factVRIJGEOY4CY7 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.hfpp
private theorem factLQACFDCFZJ2A : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PSphere) :=
  propLogicHSOW4744KAQM _ _ factVRIJGEOY4CY7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PSphere)))
private theorem factEZHZ3VOEZLQN : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere) := TopologyByExample.Wild.PSphere.orbits
private theorem factFI4BMTICL43G : ¬(Subsingleton TopologyByExample.Wild.PSphere) :=
  propLogicBTI3WTX5LYSO _ _ factEZHZ3VOEZLQN (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem factNWW7KPTLSXCV : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.cw
private theorem factOR5UBR4LXJOW : CompactSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.compact
private theorem factVZKPDR5LO5SA : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PSphere) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factNWW7KPTLSXCV factOR5UBR4LXJOW factEZHZ3VOEZLQN (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem factAODWVMFAFYES : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PSphere) :=
  propLogicBTI3WTX5LYSO _ _ factEZHZ3VOEZLQN (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PSphere)))
private theorem factIELMNB2M7LO6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PSphere) :=
  propLogicHSOW4744KAQM _ _ factGWXO7V46YLA7 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PSphere)))
private theorem factSYDX7BFEDEUG : PreconnectedSpace TopologyByExample.Wild.PSphere := TopologyByExample.Wild.PSphere.connected
private theorem factHQ4BFYLYQXO3 : ¬(ContractibleSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  propLogicLPSBYM6D73SM _ _ _ fact2R4CGD57AEXL («conditional_rule.product-contractible» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCQY63RUWKV2H : ¬(ContractibleSpace (sp26Z3WHD64LHA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHQ4BFYLYQXO3 («conditional_rule.product-contractible» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factGBYGXESH3QCW : ¬(SimplyConnectedSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  propLogicLPSBYM6D73SM _ _ _ factK2DT5MCXBK25 («conditional_rule.product-simply-connected» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factIKMLZRXVXPSN : ¬(SimplyConnectedSpace (sp26Z3WHD64LHA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGBYGXESH3QCW («conditional_rule.product-simply-connected» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h198 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h198
private theorem factY36DQJ7LQ2Q3 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h197 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h199 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ fact7O6OG5K6MFOM («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUM4IPD7GYDED : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := by
  have h202 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  let : Nonempty TopologyByExample.CWKleinBottle := h202
  have h203 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h203
  have h201 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := inferInstance
  exact h201
private theorem fact3OQXFJJQSWAJ : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp26Z3WHD64LHA)) :=
  have _h204 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h205 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factY36DQJ7LQ2Q3 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factMUTP7AMFYCDE : ¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h209 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h210 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ fact35IJSWHYTJHM («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factVRAGT3HLIGAY : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp26Z3WHD64LHA)) :=
  have _h212 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h213 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factMUTP7AMFYCDE («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factWBSUIRA2PCXL : TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  have _h217 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h218 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic4VMYNYUZUSO5 _ _ _ factPZ2VKOEEC2LU Shared01.factEZ4JDBSYYZBE («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factYEIE3AGFMOYT : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp26Z3WHD64LHA) :=
  have _h220 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h221 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factWBSUIRA2PCXL Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factK3WY5QW52E5J : ¬(TopologyByExample.AsphericalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h225 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h226 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic7WTFSRG6QWBW _ _ _ Shared01.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factM72VZDZ3QPBS : ¬(TopologyByExample.AsphericalSpace (sp26Z3WHD64LHA)) :=
  have _h228 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h229 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factK3WY5QW52E5J («conditional_rule.product-aspherical» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factHOAJZN7UG4DK : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  propLogicLPSBYM6D73SM _ _ _ factYJ7BZYG7EG3Z («conditional_rule.product-h-space» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factNBNWKUIYBOP7 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp26Z3WHD64LHA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHOAJZN7UG4DK («conditional_rule.product-h-space» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factZHCHHZUA2AV3 : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) := TopologyByExample.KleinProducts.Sphere.homology
private theorem factRNCZ5MZ63XQ2 : ¬(TopologyByExample.AcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  propLogicHSOW4744KAQM _ _ factZHCHHZUA2AV3 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)))
private theorem factYOADNHPEVQRW : ¬(TopologyByExample.AcyclicSpace (sp26Z3WHD64LHA)) :=
  have _h238 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h239 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factRNCZ5MZ63XQ2 («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factZMZ3SMJFZCD7 : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h243 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h244 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ fact5OEPQFSACTRH («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factGOVRMEQQNYDG : ¬(TopologyByExample.RationallyAcyclicSpace (sp26Z3WHD64LHA)) :=
  have _h246 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h247 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factZMZ3SMJFZCD7 («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact3SB4WO4OULZP : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) := TopologyByExample.KleinProducts.Sphere.firstHomology
private theorem factLWBXY4DDKQZ4 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp26Z3WHD64LHA)) :=
  have _h250 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h251 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact3SB4WO4OULZP («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factPA7PY2JK5XDT : ¬(TopologyByExample.TorsionFreeHomologySpace (sp26Z3WHD64LHA)) :=
  have _h254 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h255 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factZHCHHZUA2AV3 («conditional_rule.product-torsion-free-homology-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factFHVHW7UG2UL4 : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := TopologyByExample.KleinProducts.Sphere.eulerProduct
private theorem factDKFTPLHQIRHV : TopologyByExample.EulerCharacteristicZeroSpace (sp26Z3WHD64LHA) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA factFHVHW7UG2UL4 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factWNAHQAAYXGXZ : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ factZVEY2K4TZ2UH («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factFNZW743DQP6F : ¬(TopologyByExample.FixedPointProperty (sp26Z3WHD64LHA)) :=
  propLogicNACS6WE5I6RT _ _ _ factWNAHQAAYXGXZ («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact3KG2TKPUBHKM : ¬(DiscreteTopology (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h266 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicAHLBXSEGHYIE _ _ fact44Z6LR3275XL («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factQIRRTPZXWTV3 : ¬(DiscreteTopology (sp26Z3WHD64LHA)) :=
  have _h268 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ fact3KG2TKPUBHKM («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact44MYMBTG6TXA : ¬(Subsingleton (sp26Z3WHD64LHA)) :=
  propLogicBTI3WTX5LYSO _ _ factQIRRTPZXWTV3 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp26Z3WHD64LHA)))
private theorem factTXXYS3DCWAMX : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h273 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h274 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ factNKBSMDWN6ANG («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact3WA3433V4W4P : ¬(TopologyByExample.DimAtMostOneSpace (sp26Z3WHD64LHA)) :=
  have _h276 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h277 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factTXXYS3DCWAMX («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact7VBQSP4266QZ : ¬(TopologyByExample.HomogeneousSpace (sp26Z3WHD64LHA)) := TopologyByExample.KleinProducts.Sphere.cylinder
private theorem factJPMYKZEZ36RN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp26Z3WHD64LHA)) :=
  propLogicHSOW4744KAQM _ _ factNBNWKUIYBOP7 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp26Z3WHD64LHA)))
private theorem factGCWF4CRGFQVR : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  propLogicIRMZMUXRMMDI _ _ _ factH7FDJIE6I575 Shared01.fact25C676OUATZB (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factJ3IKHRFEMBD2 : TopologyByExample.FinitelyManyOrbitsSpace (sp26Z3WHD64LHA) :=
  propLogicNA4FZDH3CX7X _ _ _ factGCWF4CRGFQVR Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact5P44B6IGVPKX : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) :=
  have _h287 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h288 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ fact7HAXD3IRR433 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factRUVO23RL6OTA : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp26Z3WHD64LHA)) :=
  have _h290 : Nonempty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) := conditionUM4IPD7GYDED
  have _h291 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact5P44B6IGVPKX («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factTTIQVMNJLAPE : TopologyByExample.CWComplexSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  propLogic7DAQD2SPIM6P _ _ _ _ _ factHOG3IFCTAHDH Shared01.factUT65C33GL4JN factCEPOGUGUVMEP («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factYZKL3V5IO2FQ : LocallyCompactSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  propLogicIRMZMUXRMMDI _ _ _ factCEPOGUGUVMEP Shared01.factKE45BRK2RDVH (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factB52ZDDYQ2PL4 : TopologyByExample.CWComplexSpace (sp26Z3WHD64LHA) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factTTIQVMNJLAPE Shared01.fact6JIIX4VPO64F factYZKL3V5IO2FQ («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factCF7UU6HIJX3X : PreconnectedSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  propLogicIRMZMUXRMMDI _ _ _ factQPLD6XAFR64L Shared01.factTFDWUWKYC2IF (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact7HH4AH4NVOUZ : PreconnectedSpace (sp26Z3WHD64LHA) :=
  propLogicNA4FZDH3CX7X _ _ _ factCF7UU6HIJX3X Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factGDBOVLXH7LPM : CompactSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) :=
  propLogicIRMZMUXRMMDI _ _ _ factHNXDTAKJEAQC Shared01.factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factI2ZV6HKJMEOH : CompactSpace (sp26Z3WHD64LHA) :=
  propLogicNA4FZDH3CX7X _ _ _ factGDBOVLXH7LPM Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
-- 1111111111101111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (ContractibleSpace Unit) ∧ (SimplyConnectedSpace Unit) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Unit) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Unit) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Unit) ∧ (TopologyByExample.AsphericalSpace Unit) ∧ (TopologyByExample.AdmitsHSpaceStructure Unit) ∧ (TopologyByExample.AcyclicSpace Unit) ∧ (TopologyByExample.RationallyAcyclicSpace Unit) ∧ (TopologyByExample.TrivialFirstHomologySpace Unit) ∧ (TopologyByExample.TorsionFreeHomologySpace Unit) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace Unit)) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (Subsingleton Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) := ⟨factUYRWBBDOXHQU, fact2R4YCNHBYQIA, factYPQ47NXX3HNU, factT3HPW276L7DE, factVBUKDDD3PMGC, factTWPRK3DDTEUZ, factSU4F6JVSVEMJ, fact3VN2I3DDEIVQ, factUHFQXUFSOUBJ, factLEW2253MD3YU, factLRVZ3GGKZYDH, factIZXEKSIDISTM, factYRVPQ3QFTO2H, factCQR7XACGEEDB, factT4ZJQN437INL, factWHTWB7WWYXVA, factGEORFBCAEQOG, factOLGLR5ZMB4EB, factVI2MFZXAHSYN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow (Unit) = (fun i ↦ (522239 : Nat).testBit i.val) :=
  Core.mk_realises 522239 (dec_true factUYRWBBDOXHQU) (dec_true fact2R4YCNHBYQIA) (dec_true factYPQ47NXX3HNU) (dec_true factT3HPW276L7DE) (dec_true factVBUKDDD3PMGC) (dec_true factTWPRK3DDTEUZ) (dec_true factSU4F6JVSVEMJ) (dec_true fact3VN2I3DDEIVQ) (dec_true factUHFQXUFSOUBJ) (dec_true factLEW2253MD3YU) (dec_true factLRVZ3GGKZYDH) (dec_false factIZXEKSIDISTM) (dec_true factYRVPQ3QFTO2H) (dec_true factCQR7XACGEEDB) (dec_true factT4ZJQN437INL) (dec_true factWHTWB7WWYXVA) (dec_true factGEORFBCAEQOG) (dec_true factOLGLR5ZMB4EB) (dec_true factVI2MFZXAHSYN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (522239 : Nat).testBit i.val) := by
  first
  | exact ⟨(Unit), inferInstance, ⟨fact7RZSVCYMOY77, factCBPUPQBNNFUG, factUWJ5QALIGAHT⟩, realises15⟩
  | let smallEquiv := (equivShrink.{0} (Unit)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Unit), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact7RZSVCYMOY77), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factCBPUPQBNNFUG), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factUWJ5QALIGAHT)⟩, Core.mk_realises 522239 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr factUYRWBBDOXHQU)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact2R4YCNHBYQIA)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factYPQ47NXX3HNU)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factT3HPW276L7DE)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factVBUKDDD3PMGC)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factTWPRK3DDTEUZ)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factSU4F6JVSVEMJ)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr fact3VN2I3DDEIVQ)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factUHFQXUFSOUBJ)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factLEW2253MD3YU)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factLRVZ3GGKZYDH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factIZXEKSIDISTM)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factYRVPQ3QFTO2H)) (dec_true ((TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph).mpr factCQR7XACGEEDB)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr factT4ZJQN437INL)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factWHTWB7WWYXVA)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr factGEORFBCAEQOG)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factOLGLR5ZMB4EB)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factVI2MFZXAHSYN))⟩
-- 0111100001100000001: sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(ContractibleSpace TopologyByExample.Wild.WSphere)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere)) ∧ (¬(Subsingleton TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSphere)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere) := ⟨factMLPPP46YS5VM, factPTXPCYTITAZY, factQRIMQTFG3TYU, factF36KPM32SDIT, fact7GCYXOP3CANM, factLLXKJOZSA2ZW, factVSXHQIT4CL2T, factCILXPYBUYUYY, factKRFHUIPBMNGK, factNCTTOHX24LCE, factSKYLWDTYHRI7, factZTBFQ2WQ2M4D, fact7NB5DXJOG5A6, factEWCC7K6TNUQA, factSWXY6YYINRKQ, fact7TBMIJKMEVRX, fact6N36JST2RDKI, factV3EEPTXW5A4G, factDZNCIRRUVFSY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.Wild.WSphere) = (fun i ↦ (263710 : Nat).testBit i.val) :=
  Core.mk_realises 263710 (dec_false factMLPPP46YS5VM) (dec_true factPTXPCYTITAZY) (dec_true factQRIMQTFG3TYU) (dec_true factF36KPM32SDIT) (dec_true fact7GCYXOP3CANM) (dec_false factLLXKJOZSA2ZW) (dec_false factVSXHQIT4CL2T) (dec_false factCILXPYBUYUYY) (dec_false factKRFHUIPBMNGK) (dec_true factNCTTOHX24LCE) (dec_true factSKYLWDTYHRI7) (dec_false factZTBFQ2WQ2M4D) (dec_false fact7NB5DXJOG5A6) (dec_false factEWCC7K6TNUQA) (dec_false factSWXY6YYINRKQ) (dec_false fact7TBMIJKMEVRX) (dec_false fact6N36JST2RDKI) (dec_false factV3EEPTXW5A4G) (dec_true factDZNCIRRUVFSY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263710 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WSphere), inferInstance, ⟨factTI77X467TVH4, factY3HL4GCNJB4U, factSVRYHBPSLHMJ⟩, realises31⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTI77X467TVH4), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factY3HL4GCNJB4U), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factSVRYHBPSLHMJ)⟩, Core.mk_realises 263710 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factMLPPP46YS5VM)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factPTXPCYTITAZY)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQRIMQTFG3TYU)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factF36KPM32SDIT)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7GCYXOP3CANM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factLLXKJOZSA2ZW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factVSXHQIT4CL2T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factCILXPYBUYUYY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factKRFHUIPBMNGK)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factNCTTOHX24LCE)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factSKYLWDTYHRI7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factZTBFQ2WQ2M4D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact7NB5DXJOG5A6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factEWCC7K6TNUQA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factSWXY6YYINRKQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7TBMIJKMEVRX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact6N36JST2RDKI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factV3EEPTXW5A4G)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factDZNCIRRUVFSY))⟩
-- 0000110000010000010: klein-bottle-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(ContractibleSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CWKleinBottle × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (TopologyByExample.CWKleinBottle × unitInterval)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CWKleinBottle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CWKleinBottle × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CWKleinBottle × unitInterval))) := ⟨factPSBIBSOJR4QK, factVJTKGGKWAQSY, factIQX7BFPSYXHT, factE7J4BTIRDGL5, factBZJB2GYFR7AG, factYE23XEK5SAAJ, factJ2QEFGQPNWXH, factGXDFV2G63ZUH, factA4I4V2FAVVCE, factM5JVBJZPIJ3H, factPRJGFQJGJD7C, factTAFQ5CF7BMSZ, factJ3LRAZMLWVY4, fact6YC3LTP5YS7S, factPPQT2XCLPKCC, fact7SNZPRT3Y2MY, factV6ILUQCTJA6W, fact44MPIYLARF2T, fact4KAPL3U2PQGA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (TopologyByExample.CWKleinBottle × unitInterval) = (fun i ↦ (133168 : Nat).testBit i.val) :=
  Core.mk_realises 133168 (dec_false factPSBIBSOJR4QK) (dec_false factVJTKGGKWAQSY) (dec_false factIQX7BFPSYXHT) (dec_false factE7J4BTIRDGL5) (dec_true factBZJB2GYFR7AG) (dec_true factYE23XEK5SAAJ) (dec_false factJ2QEFGQPNWXH) (dec_false factGXDFV2G63ZUH) (dec_false factA4I4V2FAVVCE) (dec_false factM5JVBJZPIJ3H) (dec_false factPRJGFQJGJD7C) (dec_true factTAFQ5CF7BMSZ) (dec_false factJ3LRAZMLWVY4) (dec_false fact6YC3LTP5YS7S) (dec_false factPPQT2XCLPKCC) (dec_false fact7SNZPRT3Y2MY) (dec_false factV6ILUQCTJA6W) (dec_true fact44MPIYLARF2T) (dec_false fact4KAPL3U2PQGA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133168 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle × unitInterval), inferInstance, ⟨factPAULCG34J7KD, factVJISAJMUYWZ4, factCBK22HJBHOQ4⟩, realises47⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factPAULCG34J7KD), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factVJISAJMUYWZ4), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factCBK22HJBHOQ4)⟩, Core.mk_realises 133168 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factPSBIBSOJR4QK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factVJTKGGKWAQSY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factIQX7BFPSYXHT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factE7J4BTIRDGL5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factBZJB2GYFR7AG)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factYE23XEK5SAAJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factJ2QEFGQPNWXH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factGXDFV2G63ZUH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factA4I4V2FAVVCE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factM5JVBJZPIJ3H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factPRJGFQJGJD7C)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factTAFQ5CF7BMSZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factJ3LRAZMLWVY4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact6YC3LTP5YS7S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factPPQT2XCLPKCC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7SNZPRT3Y2MY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factV6ILUQCTJA6W)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact44MPIYLARF2T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact4KAPL3U2PQGA))⟩
-- 0111100001100000000: sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(ContractibleSpace TopologyByExample.Wild.PSphere)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PSphere) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PSphere) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PSphere)) ∧ (¬(Subsingleton TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere)) := ⟨factYDLPU64HMH5I, factOKI2CX2A5S7C, factXBFVJGKQGMS7, factJH6XRPFZOHCM, factTXOYIVNKP6WX, fact7SHPN7ALO6KW, factGWXO7V46YLA7, factZBLWBEXDKVVP, fact6PHOU7EQVO5Q, fact2WO624GHNKFU, factWZHGEXEHXA2E, factGXQ54R5T3X3S, factLQACFDCFZJ2A, factFI4BMTICL43G, factVZKPDR5LO5SA, factAODWVMFAFYES, factIELMNB2M7LO6, factEZHZ3VOEZLQN, factVRIJGEOY4CY7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow (TopologyByExample.Wild.PSphere) = (fun i ↦ (1566 : Nat).testBit i.val) :=
  Core.mk_realises 1566 (dec_false factYDLPU64HMH5I) (dec_true factOKI2CX2A5S7C) (dec_true factXBFVJGKQGMS7) (dec_true factJH6XRPFZOHCM) (dec_true factTXOYIVNKP6WX) (dec_false fact7SHPN7ALO6KW) (dec_false factGWXO7V46YLA7) (dec_false factZBLWBEXDKVVP) (dec_false fact6PHOU7EQVO5Q) (dec_true fact2WO624GHNKFU) (dec_true factWZHGEXEHXA2E) (dec_false factGXQ54R5T3X3S) (dec_false factLQACFDCFZJ2A) (dec_false factFI4BMTICL43G) (dec_false factVZKPDR5LO5SA) (dec_false factAODWVMFAFYES) (dec_false factIELMNB2M7LO6) (dec_false factEZHZ3VOEZLQN) (dec_false factVRIJGEOY4CY7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1566 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PSphere), inferInstance, ⟨factNWW7KPTLSXCV, factSYDX7BFEDEUG, factOR5UBR4LXJOW⟩, realises63⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factNWW7KPTLSXCV), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSYDX7BFEDEUG), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOR5UBR4LXJOW)⟩, Core.mk_realises 1566 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factYDLPU64HMH5I)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factOKI2CX2A5S7C)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factXBFVJGKQGMS7)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factJH6XRPFZOHCM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factTXOYIVNKP6WX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact7SHPN7ALO6KW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factGWXO7V46YLA7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZBLWBEXDKVVP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact6PHOU7EQVO5Q)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact2WO624GHNKFU)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factWZHGEXEHXA2E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factGXQ54R5T3X3S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factLQACFDCFZJ2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factFI4BMTICL43G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factVZKPDR5LO5SA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factAODWVMFAFYES)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factIELMNB2M7LO6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factEZHZ3VOEZLQN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factVRIJGEOY4CY7))⟩
-- 0000100000010000010: klein-bottle-cross-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(ContractibleSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval))) := ⟨factCQY63RUWKV2H, factIKMLZRXVXPSN, fact3OQXFJJQSWAJ, factVRAGT3HLIGAY, factYEIE3AGFMOYT, factM72VZDZ3QPBS, factNBNWKUIYBOP7, factYOADNHPEVQRW, factGOVRMEQQNYDG, factLWBXY4DDKQZ4, factPA7PY2JK5XDT, factDKFTPLHQIRHV, factFNZW743DQP6F, fact44MYMBTG6TXA, fact3WA3433V4W4P, fact7VBQSP4266QZ, factJPMYKZEZ36RN, factJ3IKHRFEMBD2, factRUVO23RL6OTA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval) = (fun i ↦ (133136 : Nat).testBit i.val) :=
  Core.mk_realises 133136 (dec_false factCQY63RUWKV2H) (dec_false factIKMLZRXVXPSN) (dec_false fact3OQXFJJQSWAJ) (dec_false factVRAGT3HLIGAY) (dec_true factYEIE3AGFMOYT) (dec_false factM72VZDZ3QPBS) (dec_false factNBNWKUIYBOP7) (dec_false factYOADNHPEVQRW) (dec_false factGOVRMEQQNYDG) (dec_false factLWBXY4DDKQZ4) (dec_false factPA7PY2JK5XDT) (dec_true factDKFTPLHQIRHV) (dec_false factFNZW743DQP6F) (dec_false fact44MYMBTG6TXA) (dec_false fact3WA3433V4W4P) (dec_false fact7VBQSP4266QZ) (dec_false factJPMYKZEZ36RN) (dec_true factJ3IKHRFEMBD2) (dec_false factRUVO23RL6OTA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133136 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ⟨factB52ZDDYQ2PL4, fact7HH4AH4NVOUZ, factI2ZV6HKJMEOH⟩, realises79⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factB52ZDDYQ2PL4), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact7HH4AH4NVOUZ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factI2ZV6HKJMEOH)⟩, Core.mk_realises 133136 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factCQY63RUWKV2H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factIKMLZRXVXPSN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3OQXFJJQSWAJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factVRAGT3HLIGAY)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factYEIE3AGFMOYT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factM72VZDZ3QPBS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factNBNWKUIYBOP7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factYOADNHPEVQRW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factGOVRMEQQNYDG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factLWBXY4DDKQZ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factPA7PY2JK5XDT)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factDKFTPLHQIRHV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factFNZW743DQP6F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact44MYMBTG6TXA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact3WA3433V4W4P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7VBQSP4266QZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factJPMYKZEZ36RN)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factJ3IKHRFEMBD2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factRUVO23RL6OTA))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
