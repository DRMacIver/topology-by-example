/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev spO3EDSPU47I2P := TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere
private theorem factHDK3M54VYGXE : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.torsionFreeFundamentalGroupSpace
private theorem factRFXN3W4ZS4O2 : TopologyByExample.AsphericalSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.asphericalSpace
private theorem factZK3RJZIQNYNE : ¬(TopologyByExample.AcyclicSpace TopologyByExample.FigureEight) :=
  propLogicHSOW4744KAQM _ _ Shared00.fact3EHPIHFNVQMT (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.FigureEight)))
private theorem fact2YBKWT4TZ7MP : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_trivialFirstHomologySpace
private theorem factVZUBUI7S4VYG : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.torsionFreeHomologySpace
private theorem factRJHVXLLBNN7C : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_eulerCharacteristicZeroSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSYGSTPTDF54Q : Nonempty TopologyByExample.FigureEight := by
  have h4 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h4
private theorem factBSV2JCXQWWOZ : ¬(Subsingleton TopologyByExample.FigureEight) :=
  have _h5 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  propLogicBTI3WTX5LYSO _ _ Shared00.factLFLAOEM6L7OI (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.FigureEight)))
private theorem factQRYX7RTRS2VW : TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.dimAtMostOneSpace
private theorem factJFSGLBIY734R : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_homogeneousSpace
private theorem factR6HMAJ4YZRNX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FigureEight) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factALYPEDYDN2GA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)))
private theorem fact2K6TFHGJMRWD : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight := TopologyByExample.FigureEight.homeomorphismFixedPointProperty
private theorem fact7XJ7S7TDHD5T : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThetaGraph) :=
  propLogic35UMN24ZQPTI _ _ _ _ _ _ _ Shared00.factL5NXANCS4U4L Shared00.factKPOOWBINIIUO Shared00.fact6NSJVAMLEK76 Shared00.factV6CVKUQOBM34 Shared00.factEQNVEWCXMA3V Shared00.factNLZI5QXU76M4 (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-compact-connected-dim1-homogeneous-implies-euler-zero» (X := (TopologyByExample.ThetaGraph)) (h6 := h6))
private theorem factDSWPU22J2O6J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThetaGraph) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factZRO4KWCZVS77 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
private theorem fact4V7IPQJR2ZK2 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.simply
private theorem factBQQ5RTBTHNRW : ¬(ContractibleSpace TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ fact4V7IPQJR2ZK2 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact4ALJDOJOLX6D : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.abelian
private theorem factD3HV2AKDGR7P : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.finite
private theorem factJUQTYDUBVDFE : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.rat
private theorem factJ5Z3SJK62SVN : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP2 :=
  propLogicOVQ5B3QYRHE2 _ _ factJUQTYDUBVDFE (fun _ ↦ «conditional_rule.rationally-acyclic-implies-path-connected» (X := (TopologyByExample.Wild.WRP2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7NJQTJW52RSD : Nonempty TopologyByExample.Wild.WRP2 := by
  have h18 : Nonempty TopologyByExample.Wild.WRP2 := inferInstance
  exact h18
private theorem factHSSV2Y57EBDJ : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP2) :=
  have _h19 : Nonempty TopologyByExample.Wild.WRP2 := condition7NJQTJW52RSD
  propLogicMRIYWJYDYRXC _ _ _ _ factJ5Z3SJK62SVN factD3HV2AKDGR7P fact4V7IPQJR2ZK2 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)))
private theorem factUP5ROO62UMYC : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.cw
private theorem factOQJIAUWMTNSG : CompactSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.compact
private theorem factII6J7JR4YNY2 : PreconnectedSpace TopologyByExample.Wild.WRP2 := TopologyByExample.Wild.WRP2.connected
private theorem factOMMYZF2MHFWW : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP2) :=
  propLogic27A7SAUGIGCQ _ _ factJUQTYDUBVDFE (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WRP2)))
private theorem factRFQ2WNZDUYP2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP2) :=
  propLogicE562BXRMTQ2W _ _ _ _ _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG factII6J7JR4YNY2 fact4ALJDOJOLX6D factBQQ5RTBTHNRW factOMMYZF2MHFWW (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-contractible-implies-euler-zero» (X := (TopologyByExample.Wild.WRP2)) (h6 := h6))
private theorem factNVDWMCS74DB4 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.hspace
private theorem factU2FBSQLQOLPC : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2) := TopologyByExample.Wild.WRP2.orbits
private theorem fact756VQHIWYTAY : ¬(Subsingleton TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factU2FBSQLQOLPC (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem factZX3VIA77HDV6 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP2) :=
  propLogicAWY5DHRS6NP6 _ _ _ _ _ _ factUP5ROO62UMYC factII6J7JR4YNY2 fact4ALJDOJOLX6D fact756VQHIWYTAY fact4V7IPQJR2ZK2 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.WRP2)) (h5 := h5))
private theorem factN5ZNYO6T34FR : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ factZX3VIA77HDV6 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WRP2)))
private theorem factO4O7IKQUE5HD : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP2) :=
  propLogic7XZ2SKPDBWYI _ _ _ _ _ _ factUP5ROO62UMYC factII6J7JR4YNY2 fact4ALJDOJOLX6D fact756VQHIWYTAY factHSSV2Y57EBDJ (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1» (X := (TopologyByExample.Wild.WRP2)) (h5 := h5))
private theorem factG3CZSS4IKPQ2 : TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2 :=
  propLogicHKH22KNUGCMR _ _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG factJUQTYDUBVDFE (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact55LXN2QJ4KY6 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factUP5ROO62UMYC factOQJIAUWMTNSG factU2FBSQLQOLPC (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact67VXAV73FAI6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2) :=
  propLogicBTI3WTX5LYSO _ _ factU2FBSQLQOLPC (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact7LEIVYQDAZDM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2) :=
  propLogicHSOW4744KAQM _ _ factNVDWMCS74DB4 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WRP2)))
private theorem fact6HLZLHTBFQQP : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP2 :=
  propLogic2ONNXVYZFURY _ _ factG3CZSS4IKPQ2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.WRP2)))
private theorem factGMN3N3W3AGIX : ¬(Subsingleton TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ Shared00.fact3CINEBFN4YPN (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
private theorem factYZD7LMOD4ZAB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.fact7O6OG5K6MFOM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
private theorem factMFJI7PNJG5UK : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.first
private theorem factDRASVPHKQ4LV : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTheta) :=
  propLogicHSOW4744KAQM _ _ factMFJI7PNJG5UK (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PTheta)))
private theorem factLSAE6PTXAPFO : ¬(ContractibleSpace TopologyByExample.Wild.PTheta) :=
  propLogicBTI3WTX5LYSO _ _ factDRASVPHKQ4LV (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.PTheta)))
private theorem factI5BQIMFDFJXR : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.abelian
private theorem fact7C7GDJKBLODB : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTheta) :=
  propLogicBTI3WTX5LYSO _ _ factI5BQIMFDFJXR (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact3DQTI6HL36XG : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.cw
private theorem factND7A23MDWEOV : PreconnectedSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.connected
private theorem fact5MWMOFU7UDYM : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTheta :=
  propLogicIRMZMUXRMMDI _ _ _ fact3DQTI6HL36XG factND7A23MDWEOV (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact5ZHJUNEZINFU : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGMLN5465VH5M : Nonempty TopologyByExample.Wild.PTheta := by
  have h56 : Nonempty TopologyByExample.Wild.PTheta := inferInstance
  exact h56
private theorem fact5V3OIIOQRTGI : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTheta) :=
  have _h57 : Nonempty TopologyByExample.Wild.PTheta := conditionGMLN5465VH5M
  propLogicRHSWXM3IPVYI _ _ _ _ fact5MWMOFU7UDYM fact5ZHJUNEZINFU fact7C7GDJKBLODB (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.PTheta)))
private theorem factZOCF2IE2DDN6 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.asph
private theorem factDTO4JHMLLMUW : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTheta) :=
  propLogic7P4VMALEVM6E _ _ _ fact5MWMOFU7UDYM factI5BQIMFDFJXR (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem factJ2T4WMQCNMXG : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.hom
private theorem fact5ZS63AJDDIZY : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTheta) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJ2T4WMQCNMXG factDRASVPHKQ4LV (fun _ _ ↦ «conditional_rule.rationally-acyclic-torsion-free-homology-implies-acyclic» (X := (TopologyByExample.Wild.PTheta)))
private theorem factPTX5KW542THW : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.euler
private theorem factMO5TYE5KSJ4O : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.hfpp
private theorem factOE4ELMAE2KOJ : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTheta) :=
  propLogicHSOW4744KAQM _ _ factMO5TYE5KSJ4O (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTheta)))
private theorem factZSFB3YJUTU6P : ¬(Subsingleton TopologyByExample.Wild.PTheta) :=
  propLogicBTI3WTX5LYSO _ _ factI5BQIMFDFJXR (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem factYLB7VDQHA2JO : CompactSpace TopologyByExample.Wild.PTheta := TopologyByExample.Wild.PTheta.compact
private theorem factJILBVTUZCHKH : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta) := TopologyByExample.Wild.PTheta.orbits
private theorem fact6RFM2ENADLIG : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTheta) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ fact3DQTI6HL36XG factYLB7VDQHA2JO factJILBVTUZCHKH (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTheta)))
private theorem fact6VCCETZHKCDU : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTheta) :=
  propLogicBTI3WTX5LYSO _ _ factJILBVTUZCHKH (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTheta)))
private theorem factBEPO5AO47NDV : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTheta) :=
  propLogicBTI3WTX5LYSO _ _ factI5BQIMFDFJXR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTheta)))
private theorem factOZO63OVQM4OH : ¬(ContractibleSpace (spO3EDSPU47I2P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factC5PLLKP6UVWB («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factFBUAIL6W2B3E : SimplyConnectedSpace (spO3EDSPU47I2P) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factCD4AZZ534LDA Shared00.factXTM7XKRA2R3S («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h78 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h80 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h80
private theorem fact3ANBKAZYT4CG : TopologyByExample.AbelianFundamentalGroupSpace (spO3EDSPU47I2P) :=
  have _h79 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h81 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared00.factXXIHMHEQH7LN Shared00.factS5ABM5IMBJXH («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factEWYBZI7ZXZYM : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factXTM7XKRA2R3S (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
private theorem factWLLSWAD565NT : TopologyByExample.FiniteFundamentalGroupSpace (spO3EDSPU47I2P) :=
  have _h86 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h87 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJLU365SRD6YD factEWYBZI7ZXZYM («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factFLIGBHN4CM3H : TopologyByExample.TorsionFreeFundamentalGroupSpace (spO3EDSPU47I2P) :=
  have _h90 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h91 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared00.factEZ4JDBSYYZBE Shared00.fact2RIIFWGKD3L2 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factYHPLS62XS3HR : ¬(TopologyByExample.AsphericalSpace (spO3EDSPU47I2P)) :=
  have _h94 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h95 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factKGHKQ63IQW7J : ¬(TopologyByExample.AdmitsHSpaceStructure (spO3EDSPU47I2P)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factAWPBQZWC6YMF : ¬(TopologyByExample.AcyclicSpace (spO3EDSPU47I2P)) :=
  have _h100 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h101 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factO6OWYOJUQBUG («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factSLCJG2IXUIWO : ¬(TopologyByExample.RationallyAcyclicSpace (spO3EDSPU47I2P)) :=
  have _h104 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h105 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factUR6AA6RAUZ4R («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factDRLWKI24JMUC : TopologyByExample.TrivialFirstHomologySpace (spO3EDSPU47I2P) :=
  propLogic2ONNXVYZFURY _ _ factFBUAIL6W2B3E (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (spO3EDSPU47I2P)))
private theorem factSMRLNG3NHN4C : TopologyByExample.TorsionFreeHomologySpace (spO3EDSPU47I2P) := TopologyByExample.SphereManifolds.ThreeSphere.productHomology
private theorem factU2LT2SVPF45R : TopologyByExample.EulerCharacteristicZeroSpace (spO3EDSPU47I2P) := TopologyByExample.SphereManifolds.ThreeSphere.eulerProduct
private theorem fact6ERIQZCZORAE : ¬(TopologyByExample.FixedPointProperty (spO3EDSPU47I2P)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factE3CHKBTIUWY6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factYVTGIKQDUCVK : ¬(DiscreteTopology (spO3EDSPU47I2P)) :=
  have _h113 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicAHLBXSEGHYIE _ _ Shared00.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factVGZWXTVIK2KL : ¬(Subsingleton (spO3EDSPU47I2P)) :=
  propLogicBTI3WTX5LYSO _ _ factYVTGIKQDUCVK (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spO3EDSPU47I2P)))
private theorem factDXHTMNE4ZO3W : ¬(TopologyByExample.DimAtMostOneSpace (spO3EDSPU47I2P)) :=
  have _h117 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h118 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factAJ6CFQ7PR3AO : TopologyByExample.HomogeneousSpace (spO3EDSPU47I2P) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factVO23UFJMPULX Shared00.fact73DG5AJBGHEG (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factCVTEWKUPMJNK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spO3EDSPU47I2P)) :=
  propLogicHSOW4744KAQM _ _ factKGHKQ63IQW7J (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spO3EDSPU47I2P)))
private theorem fact2QOVL2LHY3JP : TopologyByExample.FinitelyManyOrbitsSpace (spO3EDSPU47I2P) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact25C676OUATZB Shared00.factS2ZSXEEMJHDO (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factQEOQHV4TFH5O : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spO3EDSPU47I2P)) :=
  have _h127 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h128 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factAFQ5E4WV4CGI : TopologyByExample.CWComplexSpace (spO3EDSPU47I2P) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factUT65C33GL4JN Shared00.factNN2VSXDNVNFI Shared00.factKE45BRK2RDVH («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factTKOXITMXADLA : PreconnectedSpace (spO3EDSPU47I2P) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factTFDWUWKYC2IF Shared00.factTINKHBCWGAGN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factRZAT4ZMPZL7N : CompactSpace (spO3EDSPU47I2P) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factLVLBALH3SVLA Shared00.fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
-- 0000110000100010011: figure-eight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(ContractibleSpace TopologyByExample.FigureEight)) ∧ (¬(SimplyConnectedSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight)) ∧ (¬(Subsingleton TopologyByExample.FigureEight)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FigureEight)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight) := ⟨Shared00.factWC53HGOZJB66, Shared00.factBSQKWAX7RABN, Shared00.factALYPEDYDN2GA, Shared00.factV723UHJSJHBQ, factHDK3M54VYGXE, factRFXN3W4ZS4O2, Shared00.factS7FW6IVVS4OJ, factZK3RJZIQNYNE, Shared00.fact3EHPIHFNVQMT, fact2YBKWT4TZ7MP, factVZUBUI7S4VYG, factRJHVXLLBNN7C, Shared00.factLFLAOEM6L7OI, factBSV2JCXQWWOZ, factQRYX7RTRS2VW, factJFSGLBIY734R, factR6HMAJ4YZRNX, Shared00.factZSCHLDHA7DCB, fact2K6TFHGJMRWD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.FigureEight) = (fun i ↦ (410672 : Nat).testBit i.val) :=
  Core.mk_realises 410672 (dec_false Shared00.factWC53HGOZJB66) (dec_false Shared00.factBSQKWAX7RABN) (dec_false Shared00.factALYPEDYDN2GA) (dec_false Shared00.factV723UHJSJHBQ) (dec_true factHDK3M54VYGXE) (dec_true factRFXN3W4ZS4O2) (dec_false Shared00.factS7FW6IVVS4OJ) (dec_false factZK3RJZIQNYNE) (dec_false Shared00.fact3EHPIHFNVQMT) (dec_false fact2YBKWT4TZ7MP) (dec_true factVZUBUI7S4VYG) (dec_false factRJHVXLLBNN7C) (dec_false Shared00.factLFLAOEM6L7OI) (dec_false factBSV2JCXQWWOZ) (dec_true factQRYX7RTRS2VW) (dec_false factJFSGLBIY734R) (dec_false factR6HMAJ4YZRNX) (dec_true Shared00.factZSCHLDHA7DCB) (dec_true fact2K6TFHGJMRWD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (410672 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight), inferInstance, ⟨Shared00.factBCQQABHE4A3O, Shared00.factFOHRTKCH4RWN, Shared00.factENDJHKQMTT5H⟩, realises0⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factBCQQABHE4A3O), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factFOHRTKCH4RWN), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factENDJHKQMTT5H)⟩, Core.mk_realises 410672 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.factWC53HGOZJB66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.factBSQKWAX7RABN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factALYPEDYDN2GA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factV723UHJSJHBQ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factHDK3M54VYGXE)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factRFXN3W4ZS4O2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.factS7FW6IVVS4OJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZK3RJZIQNYNE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact3EHPIHFNVQMT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact2YBKWT4TZ7MP)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factVZUBUI7S4VYG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factRJHVXLLBNN7C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factLFLAOEM6L7OI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factBSV2JCXQWWOZ)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr factQRYX7RTRS2VW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factJFSGLBIY734R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factR6HMAJ4YZRNX)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factZSCHLDHA7DCB)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact2K6TFHGJMRWD))⟩
-- 0000110000100010010: theta-graph
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(ContractibleSpace TopologyByExample.ThetaGraph)) ∧ (¬(SimplyConnectedSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThetaGraph) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThetaGraph)) ∧ (¬(Subsingleton TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThetaGraph)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThetaGraph)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThetaGraph) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph)) := ⟨Shared00.factTPDJY7ZRPSHX, Shared00.factMMAVOYYWO4IX, Shared00.factZRO4KWCZVS77, Shared00.factMN22NH6JFK2S, Shared00.factMUXRJGST6ZOH, Shared00.factYDWKGGHGF5MC, Shared00.factMHCNBILH5DAL, Shared00.factRAJQR3MP2NZ7, Shared00.factIE5UAUCQKLWQ, Shared00.factRXJOPXXNW3XM, Shared00.factMQZSFPVR5722, Shared00.factNLZI5QXU76M4, Shared00.factI25JIO7TJVZW, Shared00.factEQNVEWCXMA3V, Shared00.factV6CVKUQOBM34, fact7XJ7S7TDHD5T, factDSWPU22J2O6J, Shared00.factXO23VWRM62AO, Shared00.factLARJR3P4KT4W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.ThetaGraph) = (fun i ↦ (148528 : Nat).testBit i.val) :=
  Core.mk_realises 148528 (dec_false Shared00.factTPDJY7ZRPSHX) (dec_false Shared00.factMMAVOYYWO4IX) (dec_false Shared00.factZRO4KWCZVS77) (dec_false Shared00.factMN22NH6JFK2S) (dec_true Shared00.factMUXRJGST6ZOH) (dec_true Shared00.factYDWKGGHGF5MC) (dec_false Shared00.factMHCNBILH5DAL) (dec_false Shared00.factRAJQR3MP2NZ7) (dec_false Shared00.factIE5UAUCQKLWQ) (dec_false Shared00.factRXJOPXXNW3XM) (dec_true Shared00.factMQZSFPVR5722) (dec_false Shared00.factNLZI5QXU76M4) (dec_false Shared00.factI25JIO7TJVZW) (dec_false Shared00.factEQNVEWCXMA3V) (dec_true Shared00.factV6CVKUQOBM34) (dec_false fact7XJ7S7TDHD5T) (dec_false factDSWPU22J2O6J) (dec_true Shared00.factXO23VWRM62AO) (dec_false Shared00.factLARJR3P4KT4W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (148528 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThetaGraph), inferInstance, ⟨Shared00.factL5NXANCS4U4L, Shared00.factKPOOWBINIIUO, Shared00.fact6NSJVAMLEK76⟩, realises16⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThetaGraph)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThetaGraph), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factL5NXANCS4U4L), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factKPOOWBINIIUO), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6NSJVAMLEK76)⟩, Core.mk_realises 148528 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.factTPDJY7ZRPSHX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.factMMAVOYYWO4IX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factZRO4KWCZVS77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factMN22NH6JFK2S)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factMUXRJGST6ZOH)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared00.factYDWKGGHGF5MC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.factMHCNBILH5DAL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factRAJQR3MP2NZ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factIE5UAUCQKLWQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factRXJOPXXNW3XM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.factMQZSFPVR5722)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNLZI5QXU76M4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factI25JIO7TJVZW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared00.factEQNVEWCXMA3V)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared00.factV6CVKUQOBM34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7XJ7S7TDHD5T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factDSWPU22J2O6J)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factXO23VWRM62AO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factLARJR3P4KT4W))⟩
-- 0011000010001000001: real-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(ContractibleSpace TopologyByExample.Wild.WRP2)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP2) ∧ (¬(Subsingleton TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP2)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP2) := ⟨factBQQ5RTBTHNRW, fact4V7IPQJR2ZK2, fact4ALJDOJOLX6D, factD3HV2AKDGR7P, factHSSV2Y57EBDJ, factRFQ2WNZDUYP2, factNVDWMCS74DB4, factN5ZNYO6T34FR, factJUQTYDUBVDFE, factZX3VIA77HDV6, factO4O7IKQUE5HD, factOMMYZF2MHFWW, factG3CZSS4IKPQ2, fact756VQHIWYTAY, fact55LXN2QJ4KY6, fact67VXAV73FAI6, fact7LEIVYQDAZDM, factU2FBSQLQOLPC, fact6HLZLHTBFQQP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow (TopologyByExample.Wild.WRP2) = (fun i ↦ (266508 : Nat).testBit i.val) :=
  Core.mk_realises 266508 (dec_false factBQQ5RTBTHNRW) (dec_false fact4V7IPQJR2ZK2) (dec_true fact4ALJDOJOLX6D) (dec_true factD3HV2AKDGR7P) (dec_false factHSSV2Y57EBDJ) (dec_false factRFQ2WNZDUYP2) (dec_false factNVDWMCS74DB4) (dec_false factN5ZNYO6T34FR) (dec_true factJUQTYDUBVDFE) (dec_false factZX3VIA77HDV6) (dec_false factO4O7IKQUE5HD) (dec_false factOMMYZF2MHFWW) (dec_true factG3CZSS4IKPQ2) (dec_false fact756VQHIWYTAY) (dec_false fact55LXN2QJ4KY6) (dec_false fact67VXAV73FAI6) (dec_false fact7LEIVYQDAZDM) (dec_false factU2FBSQLQOLPC) (dec_true fact6HLZLHTBFQQP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266508 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WRP2), inferInstance, ⟨factUP5ROO62UMYC, factII6J7JR4YNY2, factOQJIAUWMTNSG⟩, realises32⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WRP2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WRP2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factUP5ROO62UMYC), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factII6J7JR4YNY2), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOQJIAUWMTNSG)⟩, Core.mk_realises 266508 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factBQQ5RTBTHNRW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4V7IPQJR2ZK2)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4ALJDOJOLX6D)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factD3HV2AKDGR7P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factHSSV2Y57EBDJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factRFQ2WNZDUYP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factNVDWMCS74DB4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factN5ZNYO6T34FR)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factJUQTYDUBVDFE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factZX3VIA77HDV6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factO4O7IKQUE5HD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factOMMYZF2MHFWW)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factG3CZSS4IKPQ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact756VQHIWYTAY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact55LXN2QJ4KY6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact67VXAV73FAI6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact7LEIVYQDAZDM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factU2FBSQLQOLPC)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact6HLZLHTBFQQP))⟩
-- 0000110000010001010: klein-bottle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(ContractibleSpace TopologyByExample.CWKleinBottle)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle)) ∧ (¬(Subsingleton TopologyByExample.CWKleinBottle)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle)) := ⟨Shared00.fact2R4CGD57AEXL, Shared00.factK2DT5MCXBK25, Shared00.fact7O6OG5K6MFOM, Shared00.fact35IJSWHYTJHM, Shared00.factPZ2VKOEEC2LU, Shared00.factWT2YFFURK2JM, Shared00.factYJ7BZYG7EG3Z, Shared00.factXCMCVIZVQOYU, Shared00.fact5OEPQFSACTRH, Shared00.factLJ5LDNXJ4SJW, Shared00.fact3CINEBFN4YPN, Shared00.fact6R2AXAJOYNDB, Shared00.factZVEY2K4TZ2UH, factGMN3N3W3AGIX, Shared00.factNKBSMDWN6ANG, Shared00.fact2LBI7YVBSTS6, factYZD7LMOD4ZAB, Shared00.factH7FDJIE6I575, Shared00.fact7HAXD3IRR433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (TopologyByExample.CWKleinBottle) = (fun i ↦ (165936 : Nat).testBit i.val) :=
  Core.mk_realises 165936 (dec_false Shared00.fact2R4CGD57AEXL) (dec_false Shared00.factK2DT5MCXBK25) (dec_false Shared00.fact7O6OG5K6MFOM) (dec_false Shared00.fact35IJSWHYTJHM) (dec_true Shared00.factPZ2VKOEEC2LU) (dec_true Shared00.factWT2YFFURK2JM) (dec_false Shared00.factYJ7BZYG7EG3Z) (dec_false Shared00.factXCMCVIZVQOYU) (dec_false Shared00.fact5OEPQFSACTRH) (dec_false Shared00.factLJ5LDNXJ4SJW) (dec_false Shared00.fact3CINEBFN4YPN) (dec_true Shared00.fact6R2AXAJOYNDB) (dec_false Shared00.factZVEY2K4TZ2UH) (dec_false factGMN3N3W3AGIX) (dec_false Shared00.factNKBSMDWN6ANG) (dec_true Shared00.fact2LBI7YVBSTS6) (dec_false factYZD7LMOD4ZAB) (dec_true Shared00.factH7FDJIE6I575) (dec_false Shared00.fact7HAXD3IRR433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165936 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle), inferInstance, ⟨Shared00.factHOG3IFCTAHDH, Shared00.factQPLD6XAFR64L, Shared00.factHNXDTAKJEAQC⟩, realises48⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factHOG3IFCTAHDH), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factQPLD6XAFR64L), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factHNXDTAKJEAQC)⟩, Core.mk_realises 165936 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact2R4CGD57AEXL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.factK2DT5MCXBK25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact7O6OG5K6MFOM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact35IJSWHYTJHM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factPZ2VKOEEC2LU)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared00.factWT2YFFURK2JM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.factYJ7BZYG7EG3Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factXCMCVIZVQOYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5OEPQFSACTRH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factLJ5LDNXJ4SJW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.fact3CINEBFN4YPN)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6R2AXAJOYNDB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factZVEY2K4TZ2UH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factGMN3N3W3AGIX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNKBSMDWN6ANG)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared00.fact2LBI7YVBSTS6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factYZD7LMOD4ZAB)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factH7FDJIE6I575)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.fact7HAXD3IRR433))⟩
-- 0000110000100000000: theta-cylinder-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(ContractibleSpace TopologyByExample.Wild.PTheta)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTheta)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTheta) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTheta) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTheta)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTheta) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTheta)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTheta)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTheta)) := ⟨factLSAE6PTXAPFO, fact7C7GDJKBLODB, factI5BQIMFDFJXR, fact5V3OIIOQRTGI, fact5ZHJUNEZINFU, factZOCF2IE2DDN6, factDTO4JHMLLMUW, factDRASVPHKQ4LV, fact5ZS63AJDDIZY, factMFJI7PNJG5UK, factJ2T4WMQCNMXG, factPTX5KW542THW, factOE4ELMAE2KOJ, factZSFB3YJUTU6P, fact6RFM2ENADLIG, fact6VCCETZHKCDU, factBEPO5AO47NDV, factJILBVTUZCHKH, factMO5TYE5KSJ4O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (TopologyByExample.Wild.PTheta) = (fun i ↦ (1072 : Nat).testBit i.val) :=
  Core.mk_realises 1072 (dec_false factLSAE6PTXAPFO) (dec_false fact7C7GDJKBLODB) (dec_false factI5BQIMFDFJXR) (dec_false fact5V3OIIOQRTGI) (dec_true fact5ZHJUNEZINFU) (dec_true factZOCF2IE2DDN6) (dec_false factDTO4JHMLLMUW) (dec_false factDRASVPHKQ4LV) (dec_false fact5ZS63AJDDIZY) (dec_false factMFJI7PNJG5UK) (dec_true factJ2T4WMQCNMXG) (dec_false factPTX5KW542THW) (dec_false factOE4ELMAE2KOJ) (dec_false factZSFB3YJUTU6P) (dec_false fact6RFM2ENADLIG) (dec_false fact6VCCETZHKCDU) (dec_false factBEPO5AO47NDV) (dec_false factJILBVTUZCHKH) (dec_false factMO5TYE5KSJ4O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1072 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTheta), inferInstance, ⟨fact3DQTI6HL36XG, factND7A23MDWEOV, factYLB7VDQHA2JO⟩, realises64⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTheta)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTheta), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact3DQTI6HL36XG), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factND7A23MDWEOV), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factYLB7VDQHA2JO)⟩, Core.mk_realises 1072 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factLSAE6PTXAPFO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact7C7GDJKBLODB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factI5BQIMFDFJXR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5V3OIIOQRTGI)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5ZHJUNEZINFU)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factZOCF2IE2DDN6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factDTO4JHMLLMUW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factDRASVPHKQ4LV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact5ZS63AJDDIZY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factMFJI7PNJG5UK)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factJ2T4WMQCNMXG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factPTX5KW542THW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factOE4ELMAE2KOJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factZSFB3YJUTU6P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact6RFM2ENADLIG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact6VCCETZHKCDU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factBEPO5AO47NDV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factJILBVTUZCHKH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factMO5TYE5KSJ4O))⟩
-- 0111100001110001010: sphere-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere))) := ⟨factOZO63OVQM4OH, factFBUAIL6W2B3E, fact3ANBKAZYT4CG, factWLLSWAD565NT, factFLIGBHN4CM3H, factYHPLS62XS3HR, factKGHKQ63IQW7J, factAWPBQZWC6YMF, factSLCJG2IXUIWO, factDRLWKI24JMUC, factSMRLNG3NHN4C, factU2LT2SVPF45R, fact6ERIQZCZORAE, factVGZWXTVIK2KL, factDXHTMNE4ZO3W, factAJ6CFQ7PR3AO, factCVTEWKUPMJNK, fact2QOVL2LHY3JP, factQEOQHV4TFH5O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) = (fun i ↦ (167454 : Nat).testBit i.val) :=
  Core.mk_realises 167454 (dec_false factOZO63OVQM4OH) (dec_true factFBUAIL6W2B3E) (dec_true fact3ANBKAZYT4CG) (dec_true factWLLSWAD565NT) (dec_true factFLIGBHN4CM3H) (dec_false factYHPLS62XS3HR) (dec_false factKGHKQ63IQW7J) (dec_false factAWPBQZWC6YMF) (dec_false factSLCJG2IXUIWO) (dec_true factDRLWKI24JMUC) (dec_true factSMRLNG3NHN4C) (dec_true factU2LT2SVPF45R) (dec_false fact6ERIQZCZORAE) (dec_false factVGZWXTVIK2KL) (dec_false factDXHTMNE4ZO3W) (dec_true factAJ6CFQ7PR3AO) (dec_false factCVTEWKUPMJNK) (dec_true fact2QOVL2LHY3JP) (dec_false factQEOQHV4TFH5O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (167454 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere), inferInstance, ⟨factAFQ5E4WV4CGI, factTKOXITMXADLA, factRZAT4ZMPZL7N⟩, realises80⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factAFQ5E4WV4CGI), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factTKOXITMXADLA), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factRZAT4ZMPZL7N)⟩, Core.mk_realises 167454 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factOZO63OVQM4OH)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factFBUAIL6W2B3E)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3ANBKAZYT4CG)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWLLSWAD565NT)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factFLIGBHN4CM3H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factYHPLS62XS3HR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factKGHKQ63IQW7J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factAWPBQZWC6YMF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factSLCJG2IXUIWO)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factDRLWKI24JMUC)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factSMRLNG3NHN4C)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factU2LT2SVPF45R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact6ERIQZCZORAE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factVGZWXTVIK2KL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factDXHTMNE4ZO3W)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factAJ6CFQ7PR3AO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factCVTEWKUPMJNK)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact2QOVL2LHY3JP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factQEOQHV4TFH5O))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
