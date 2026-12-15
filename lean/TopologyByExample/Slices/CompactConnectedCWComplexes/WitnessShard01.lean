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
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWTwinCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev spCCCAOYM55EJ3 := TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace
private noncomputable abbrev spMLEZXLDPS3KF := Circle × TopologyByExample.RealProjectiveThreeSpace
private theorem factUNQM6IQH3FBT : ¬(Subsingleton (spMLEZXLDPS3KF)) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.fact5P2LCLY2HBDO (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spMLEZXLDPS3KF)))
private theorem factMD3BYFAFUGS5 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ Shared00.factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact3JRCBLNQNCUU : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factMD3BYFAFUGS5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factLYJKL3HH2JZW : TopologyByExample.HomogeneousSpace (spMLEZXLDPS3KF) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact3YBNUIIUYUH2 fact3JRCBLNQNCUU (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factIDEZMFQ5RRPH : TopologyByExample.AdmitsTopologicalGroupStructure (spMLEZXLDPS3KF) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factUGFSLWTW37TR Shared00.factJQRUY7IQQQHN (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5PX6AW4G7EAC : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.eulerCharacteristicZeroSpace
private theorem fact3N5ZO6EC2HCU : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TwinTailedCircle) :=
  propLogicMWKKQGY7A2YT _ _ fact5PX6AW4G7EAC (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact6XZHW377EWJE : ¬(ContractibleSpace TopologyByExample.TwinTailedCircle) :=
  propLogicHSOW4744KAQM _ _ fact3N5ZO6EC2HCU (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact5TAY6IB4TBOH : TopologyByExample.CWComplexSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.cwComplexSpace
private theorem factDMZR7ZN7DGYN : TopologyByExample.PathPreconnectedSpace TopologyByExample.TwinTailedCircle := inferInstance
private theorem factW45KFYHHDARX : PreconnectedSpace TopologyByExample.TwinTailedCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factDMZR7ZN7DGYN (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factOEN4VZFHFTYC : CompactSpace TopologyByExample.TwinTailedCircle := inferInstance
private theorem factVLRPBVH2AI72 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle := TopologyByExample.TwinTailedCircle.dimAtMostOneSpace
private theorem factWB553YJZYOKN : ¬(SimplyConnectedSpace TopologyByExample.TwinTailedCircle) :=
  propLogicCD3XI4YM2NOY _ _ _ _ _ _ fact5TAY6IB4TBOH factW45KFYHHDARX factOEN4VZFHFTYC factVLRPBVH2AI72 fact5PX6AW4G7EAC (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-not-simply-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factFMOFG5NFQECJ : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TwinTailedCircle :=
  propLogic3JBFJPKGWIPC _ _ _ _ _ _ fact5TAY6IB4TBOH factW45KFYHHDARX factOEN4VZFHFTYC factVLRPBVH2AI72 fact5PX6AW4G7EAC (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-abelian-pi1» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact6G4MGWV3AZVG : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TwinTailedCircle :=
  propLogicZRZ2ZRSH7ZXC _ _ _ _ _ fact5TAY6IB4TBOH factW45KFYHHDARX factOEN4VZFHFTYC factVLRPBVH2AI72 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.TwinTailedCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3ODN2IJSBCOU : Nonempty TopologyByExample.TwinTailedCircle := by
  have h24 : Nonempty TopologyByExample.TwinTailedCircle := inferInstance
  exact h24
private theorem factRNBB3C2F4R2B : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TwinTailedCircle) :=
  have _h25 : Nonempty TopologyByExample.TwinTailedCircle := condition3ODN2IJSBCOU
  propLogicRHSWXM3IPVYI _ _ _ _ factDMZR7ZN7DGYN fact6G4MGWV3AZVG factWB553YJZYOKN (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factJWFNOTJNR2DJ : TopologyByExample.AsphericalSpace TopologyByExample.TwinTailedCircle :=
  propLogic5U6MFJBCV666 _ _ _ _ _ fact5TAY6IB4TBOH factW45KFYHHDARX factOEN4VZFHFTYC factVLRPBVH2AI72 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact4I3Y3ZTBZEXV : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.TwinTailedCircle) :=
  have _h32 : Nonempty TopologyByExample.TwinTailedCircle := condition3ODN2IJSBCOU
  propLogic2LID34P6SCUI _ _ fact5PX6AW4G7EAC (fun _ ↦ «conditional_rule.nonempty-biconnected-implies-not-euler-characteristic-zero» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact2ANZLARKGSPV : ¬(Subsingleton TopologyByExample.TwinTailedCircle) :=
  propLogicBTI3WTX5LYSO _ _ fact4I3Y3ZTBZEXV (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factESN6VXICMG7N : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TwinTailedCircle :=
  propLogic225D2DPIXW7E _ _ _ _ _ _ _ fact5TAY6IB4TBOH factOEN4VZFHFTYC factW45KFYHHDARX factJWFNOTJNR2DJ factFMOFG5NFQECJ fact2ANZLARKGSPV (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-subsingleton-implies-h-space» (X := (TopologyByExample.TwinTailedCircle)) (h6 := h6))
private theorem fact2IEXUKAPN74K : ¬(TopologyByExample.AcyclicSpace TopologyByExample.TwinTailedCircle) :=
  propLogicHSOW4744KAQM _ _ fact3N5ZO6EC2HCU (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.TwinTailedCircle)))
private theorem fact2ECWUJILOP56 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TwinTailedCircle) :=
  have _h39 : Nonempty TopologyByExample.TwinTailedCircle := condition3ODN2IJSBCOU
  propLogicMRIYWJYDYRXC _ _ _ _ factDMZR7ZN7DGYN factFMOFG5NFQECJ factWB553YJZYOKN (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factQRQBOZDS4Q7U : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TwinTailedCircle :=
  propLogicEQZXJHKU5NX6 _ _ _ _ fact5TAY6IB4TBOH factOEN4VZFHFTYC factVLRPBVH2AI72 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factLVV7PT2NWK57 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle) := TopologyByExample.TwinTailedCircle.not_homeomorphismFixedPointProperty
private theorem factPIKOKMNHRJFL : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TwinTailedCircle) :=
  propLogicHSOW4744KAQM _ _ factLVV7PT2NWK57 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factHLTRWWBYNVLU : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle) := TopologyByExample.TwinTailedCircle.not_homogeneousSpace
private theorem factITK6ZNKEWNGK : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.TwinTailedCircle) :=
  propLogicHSOW4744KAQM _ _ factHLTRWWBYNVLU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factFPIDNF6V6FWB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TwinTailedCircle) :=
  propLogicHSOW4744KAQM _ _ factITK6ZNKEWNGK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factL4QD743MHG7O : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TwinTailedCircle :=
  propLogicEQZXJHKU5NX6 _ _ _ _ fact5TAY6IB4TBOH factOEN4VZFHFTYC factVLRPBVH2AI72 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.TwinTailedCircle)))
private theorem factCGJFRUJAG4JA : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.euler
private theorem factJ726OVRXYIJX : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WThree) :=
  propLogicMWKKQGY7A2YT _ _ factCGJFRUJAG4JA (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WThree)))
private theorem factJ66JQEPUW7J6 : ¬(ContractibleSpace TopologyByExample.Wild.WThree) :=
  propLogicHSOW4744KAQM _ _ factJ726OVRXYIJX (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WThree)))
private theorem factBPYI4GAKSM5S : SimplyConnectedSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.simply
private theorem factKGYJVCPQBGIO : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogicOVQ5B3QYRHE2 _ _ factBPYI4GAKSM5S (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
private theorem factAQOT5UVKIDOM : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogicOVQ5B3QYRHE2 _ _ factBPYI4GAKSM5S (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
private theorem fact7MSY42WIQD3Z : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WThree :=
  propLogic2ONNXVYZFURY _ _ factBPYI4GAKSM5S (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WThree)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMU6SGBDCF6G3 : Nonempty TopologyByExample.Wild.WThree := by
  have h62 : Nonempty TopologyByExample.Wild.WThree := inferInstance
  exact h62
private theorem factNSNCXF27JYVU : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WThree) :=
  have _h63 : Nonempty TopologyByExample.Wild.WThree := conditionMU6SGBDCF6G3
  propLogicDV2UOA6B2ALK _ _ _ _ factAQOT5UVKIDOM fact7MSY42WIQD3Z factCGJFRUJAG4JA (fun _ _ _ ↦ «conditional_rule.aspherical-finite-torsion-free-pi1-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WThree)))
private theorem fact3NQASYI4MII2 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hspace
private theorem factKJK2XNSBPMJB : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WThree) :=
  propLogicHSOW4744KAQM _ _ factJ726OVRXYIJX (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WThree)))
private theorem factBZWPPRRN6YVJ : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WThree :=
  propLogic2ONNXVYZFURY _ _ factBPYI4GAKSM5S (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WThree)))
private theorem factX7WTWNLUIDGR : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hom
private theorem factVHQI4ZBJWS3Q : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree) := TopologyByExample.Wild.WThree.fpp
private theorem factLHISF7FKHWBH : ¬(Subsingleton TopologyByExample.Wild.WThree) :=
  have _h70 : Nonempty TopologyByExample.Wild.WThree := conditionMU6SGBDCF6G3
  propLogicBTI3WTX5LYSO _ _ factVHQI4ZBJWS3Q (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WThree)))
private theorem fact67YJYGVXBCMO : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.cw
private theorem factHHJ3IS2RSFCZ : CompactSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.compact
private theorem factZ2ZONLQNLYID : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree) := TopologyByExample.Wild.WThree.orbits
private theorem factBIELFHJDVY6D : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WThree) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ fact67YJYGVXBCMO factHHJ3IS2RSFCZ factZ2ZONLQNLYID (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WThree)))
private theorem fact5SGEOH6ZF5FM : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WThree) :=
  propLogicBTI3WTX5LYSO _ _ factZ2ZONLQNLYID (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WThree)))
private theorem factS7CC42ONPPUO : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.hfpp
private theorem factORUFR7H2Q5NB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WThree) :=
  propLogicPO62FX7M2V75 _ _ _ factS7CC42ONPPUO factLHISF7FKHWBH (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WThree)))
private theorem factTXEOVIIW63O6 : PreconnectedSpace TopologyByExample.Wild.WThree := TopologyByExample.Wild.WThree.connected
private theorem factEHOQ4RIJWELB : ¬(ContractibleSpace (spCCCAOYM55EJ3)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factWC53HGOZJB66 («conditional_rule.product-contractible» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4ZQERWWBHLAS : ¬(SimplyConnectedSpace (spCCCAOYM55EJ3)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factBSQKWAX7RABN («conditional_rule.product-simply-connected» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSYGSTPTDF54Q : Nonempty TopologyByExample.FigureEight := by
  have h83 : Nonempty TopologyByExample.FigureEight := inferInstance
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h85 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h85
private theorem factSN7FJ2ACQZQ5 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spCCCAOYM55EJ3)) :=
  have _h84 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h86 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factALYPEDYDN2GA («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factPY5DFEG5ZANC : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spCCCAOYM55EJ3)) :=
  have _h89 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h90 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factV723UHJSJHBQ («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factITK2R5DLO2FC : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spCCCAOYM55EJ3)) :=
  have _h93 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h94 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared00.fact6SGH6676X5FU («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5HFRZQAB3PVL : ¬(TopologyByExample.AsphericalSpace (spCCCAOYM55EJ3)) :=
  have _h97 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h98 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared00.fact7UF5BDYYGYVS («conditional_rule.product-aspherical» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factKEJ4ACI34AL6 : ¬(TopologyByExample.AdmitsHSpaceStructure (spCCCAOYM55EJ3)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factS7FW6IVVS4OJ («conditional_rule.product-h-space» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factQLMJWNEQJW3H : ¬(TopologyByExample.TorsionFreeHomologySpace (spCCCAOYM55EJ3)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.homology
private theorem factLP3WUCKKOAHR : ¬(TopologyByExample.AcyclicSpace (spCCCAOYM55EJ3)) :=
  propLogicHSOW4744KAQM _ _ factQLMJWNEQJW3H (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (spCCCAOYM55EJ3)))
private theorem fact2TMA7F44GJ4E : ¬(TopologyByExample.RationallyAcyclicSpace (spCCCAOYM55EJ3)) :=
  have _h105 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h106 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact3EHPIHFNVQMT («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factW6O45EYWG52L : ¬(TopologyByExample.TrivialFirstHomologySpace (spCCCAOYM55EJ3)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.firstHomology
private theorem factLVSIPDDWC2AM : TopologyByExample.EulerCharacteristicZeroSpace (spCCCAOYM55EJ3) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.euler
private theorem factUR4IRERHXT5D : ¬(TopologyByExample.FixedPointProperty (spCCCAOYM55EJ3)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factLFLAOEM6L7OI («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factB7V4EOOJIUDZ : ¬(Subsingleton (spCCCAOYM55EJ3)) :=
  propLogicHSOW4744KAQM _ _ factQLMJWNEQJW3H (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (spCCCAOYM55EJ3)))
private theorem factLJAYLNNRIEHI : ¬(TopologyByExample.DimAtMostOneSpace (spCCCAOYM55EJ3)) :=
  have _h113 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h114 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factAOFPFYLU3KQZ : ¬(TopologyByExample.HomogeneousSpace (spCCCAOYM55EJ3)) := TopologyByExample.GraphProducts.RealProjectiveThreeSpace.nonhomogeneous
private theorem factUG323BWFTTMT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCCCAOYM55EJ3)) :=
  propLogicHSOW4744KAQM _ _ factKEJ4ACI34AL6 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spCCCAOYM55EJ3)))
private theorem fact4IE43AMKYQKA : TopologyByExample.FinitelyManyOrbitsSpace (spCCCAOYM55EJ3) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZSCHLDHA7DCB Shared00.factKXQRTE5POGLN (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factV7EOEOUWFNCT : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spCCCAOYM55EJ3)) :=
  have _h121 : Nonempty TopologyByExample.FigureEight := conditionSYGSTPTDF54Q
  have _h122 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factNRYQRQGWKQDW («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factECWPPFPCGGGA : LocallyCompactSpace TopologyByExample.FigureEight :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factBCQQABHE4A3O Shared00.factENDJHKQMTT5H (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.FigureEight)))
private theorem fact3PM6LKFATNBO : TopologyByExample.CWComplexSpace (spCCCAOYM55EJ3) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBCQQABHE4A3O Shared00.factGLAI7NN7NWMU factECWPPFPCGGGA («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFVMC353VFQFQ : PreconnectedSpace (spCCCAOYM55EJ3) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factFOHRTKCH4RWN Shared00.fact7IKDMCZRLJ7K (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJXNCDDG5G5PH : CompactSpace (spCCCAOYM55EJ3) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factENDJHKQMTT5H Shared00.factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FigureEight)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4TZ5WFBRWBF2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.asph
private theorem factGMI7P37EAPJY : ¬(ContractibleSpace TopologyByExample.Wild.PTube3) :=
  propLogicBTI3WTX5LYSO _ _ fact4TZ5WFBRWBF2 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTube3)))
private theorem factU76MVAWLCN7P : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.finite
private theorem factYYTNF5X7G7K4 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTube3) :=
  propLogicBTI3WTX5LYSO _ _ factU76MVAWLCN7P (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTube3)))
private theorem factZ5JFC62X2FKE : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.cw
private theorem factMBKLHL2GJA24 : PreconnectedSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.connected
private theorem factDZQLNJBXRPVZ : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTube3 :=
  propLogicIRMZMUXRMMDI _ _ _ factZ5JFC62X2FKE factMBKLHL2GJA24 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTube3)))
private theorem factG3BBRUELQLCK : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.hspace
private theorem factSA2K7D5IV7IC : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube3 :=
  propLogicZ5QG5UVBVFQI _ _ _ factDZQLNJBXRPVZ factG3BBRUELQLCK (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTube3)))
private theorem factL56Y5QW5E6YY : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.torsion
private theorem factHVFDH5PLI5XH : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.euler
private theorem factRRVCC3SAX7MM : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube3) :=
  propLogicMWKKQGY7A2YT _ _ factHVFDH5PLI5XH (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact6BZKXPFWIAIV : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube3) :=
  propLogicHSOW4744KAQM _ _ factRRVCC3SAX7MM (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTube3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVDYXNHY2PN2H : Nonempty TopologyByExample.Wild.PTube3 := by
  have h145 : Nonempty TopologyByExample.Wild.PTube3 := inferInstance
  exact h145
private theorem factRLMIBDHQMINZ : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube3) :=
  have _h146 : Nonempty TopologyByExample.Wild.PTube3 := conditionVDYXNHY2PN2H
  propLogicMRIYWJYDYRXC _ _ _ _ factDZQLNJBXRPVZ factSA2K7D5IV7IC factYYTNF5X7G7K4 (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PTube3)))
private theorem factV3XSTMCXRFWF : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.hom
private theorem factEV6IT42VXLFF : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.hfpp
private theorem fact33GM7N5M5KTX : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube3) :=
  propLogicHSOW4744KAQM _ _ factEV6IT42VXLFF (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact6B4FQ32NT65I : ¬(Subsingleton TopologyByExample.Wild.PTube3) :=
  propLogicBTI3WTX5LYSO _ _ fact4TZ5WFBRWBF2 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTube3)))
private theorem factH7W6XRMC3WJC : CompactSpace TopologyByExample.Wild.PTube3 := TopologyByExample.Wild.PTube3.compact
private theorem fact6N6L75QEPGDD : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3) := TopologyByExample.Wild.PTube3.orbits
private theorem fact4WWVVUJAOB26 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factZ5JFC62X2FKE factH7W6XRMC3WJC fact6N6L75QEPGDD (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube3)))
private theorem factDY4MOG4JZY5K : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube3) :=
  propLogicBTI3WTX5LYSO _ _ fact6N6L75QEPGDD (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube3)))
private theorem factGPU4E3YC3QC3 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTube3) :=
  propLogicHSOW4744KAQM _ _ factDY4MOG4JZY5K (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTube3)))
private theorem factGD4CKCARLG66 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube3) :=
  propLogicHSOW4744KAQM _ _ factGPU4E3YC3QC3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTube3)))
private theorem fact3PU7DARCPSAK : ¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.asph
private theorem factB5EWOHH5YC4E : ¬(ContractibleSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ fact3PU7DARCPSAK (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factPBLPMWQHIBP2 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.nonabelian
private theorem factFWMJJWJXEKKC : ¬(SimplyConnectedSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factPBLPMWQHIBP2 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factRV4LPCDJA4KH : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.torsionFree
private theorem factGJFWRYGS6WD3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic4UB2S7LKD7V7 _ _ _ factRV4LPCDJA4KH factPBLPMWQHIBP2 (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factPDZN5JKFRMW3 : TopologyByExample.CWComplexSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.cw
private theorem factGKBQIEGWYDNO : PreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.connected
private theorem factGRQSQVMAVBPP : TopologyByExample.PathPreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factPDZN5JKFRMW3 factGKBQIEGWYDNO (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem fact7MXFUDZ4FSKY : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ factGRQSQVMAVBPP factPBLPMWQHIBP2 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factLQJDPA5TYSWX : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.stickHomology
private theorem factWXGFVNLTZ43B : ¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicHSOW4744KAQM _ _ factLQJDPA5TYSWX (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factTSPXHDXDELER : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.stickEuler
private theorem factF7FAHUCGBL32 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicMWKKQGY7A2YT _ _ factTSPXHDXDELER (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factM5UTQ4QGSZ5P : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.stickFirst
private theorem fact5WK4CP65BAZT : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGBK2N34WR33L : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := by
  have h175 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := inferInstance
  exact h175
private theorem factVU75XNQKZBVA : ¬(Subsingleton TopologyByExample.KleinProducts.Sphere.Stick) :=
  have _h176 : Nonempty TopologyByExample.KleinProducts.Sphere.Stick := conditionGBK2N34WR33L
  propLogicBTI3WTX5LYSO _ _ fact5WK4CP65BAZT (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factUXAKKYYYBEGB : CompactSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.compact
private theorem factVD2UVWELQTQQ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factPDZN5JKFRMW3 factUXAKKYYYBEGB factLQJDPA5TYSWX (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factPRPYRA3GIMUB : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick) := TopologyByExample.KleinProducts.Sphere.nonhomogeneous
private theorem factD4IVQGYYEESO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinProducts.Sphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factPBLPMWQHIBP2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.KleinProducts.Sphere.Stick)))
private theorem factHTBDI57ZSM4V : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.orbits
private theorem factZYBKDJ6BZD23 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick := TopologyByExample.KleinProducts.Sphere.hfpp
-- 0010001000010001110: circle-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(ContractibleSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace))) := ⟨Shared00.fact7VSEKMXGX7ET, Shared00.factXIBMZYF5EEVK, Shared00.fact4THJKXAOWZZC, Shared00.factMY6GFVKQ7P5N, Shared00.factPFM3OJ6UVIWN, Shared00.fact43S35JWM7VOV, Shared00.factLZR3LDBFZBRH, Shared00.factLWHHIWPB6JZ6, Shared00.factVJUIAUXGQBT2, Shared00.factD4DNL65NNGIN, Shared00.factMDZGYL2V5TIQ, Shared00.factMSF3FKZ4HRKU, Shared00.fact4KJ36Y6Q4S6S, factUNQM6IQH3FBT, Shared00.factET2DINIOVTPZ, factLYJKL3HH2JZW, factIDEZMFQ5RRPH, Shared00.fact6BMA7HFHNBO5, Shared00.factPF3H7LZM2YW7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow (Circle × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (231492 : Nat).testBit i.val) :=
  Core.mk_realises 231492 (dec_false Shared00.fact7VSEKMXGX7ET) (dec_false Shared00.factXIBMZYF5EEVK) (dec_true Shared00.fact4THJKXAOWZZC) (dec_false Shared00.factMY6GFVKQ7P5N) (dec_false Shared00.factPFM3OJ6UVIWN) (dec_false Shared00.fact43S35JWM7VOV) (dec_true Shared00.factLZR3LDBFZBRH) (dec_false Shared00.factLWHHIWPB6JZ6) (dec_false Shared00.factVJUIAUXGQBT2) (dec_false Shared00.factD4DNL65NNGIN) (dec_false Shared00.factMDZGYL2V5TIQ) (dec_true Shared00.factMSF3FKZ4HRKU) (dec_false Shared00.fact4KJ36Y6Q4S6S) (dec_false factUNQM6IQH3FBT) (dec_false Shared00.factET2DINIOVTPZ) (dec_true factLYJKL3HH2JZW) (dec_true factIDEZMFQ5RRPH) (dec_true Shared00.fact6BMA7HFHNBO5) (dec_false Shared00.factPF3H7LZM2YW7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (231492 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨Shared00.fact6CGHTAIB3EUG, Shared00.factUJ2FGNPIJXXQ, Shared00.factFD3N6IJLTPJW⟩, realises1⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6CGHTAIB3EUG), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factUJ2FGNPIJXXQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factFD3N6IJLTPJW)⟩, Core.mk_realises 231492 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact7VSEKMXGX7ET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.factXIBMZYF5EEVK)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact4THJKXAOWZZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factMY6GFVKQ7P5N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factPFM3OJ6UVIWN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact43S35JWM7VOV)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared00.factLZR3LDBFZBRH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factLWHHIWPB6JZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factVJUIAUXGQBT2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factD4DNL65NNGIN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factMDZGYL2V5TIQ)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared00.factMSF3FKZ4HRKU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.fact4KJ36Y6Q4S6S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factUNQM6IQH3FBT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared00.factET2DINIOVTPZ)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factLYJKL3HH2JZW)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr factIDEZMFQ5RRPH)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact6BMA7HFHNBO5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factPF3H7LZM2YW7))⟩
-- 0010111000110010010: twin-tailed-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(ContractibleSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(SimplyConnectedSpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TwinTailedCircle) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.TwinTailedCircle)) ∧ (¬(Subsingleton TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TwinTailedCircle)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TwinTailedCircle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TwinTailedCircle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TwinTailedCircle)) := ⟨fact6XZHW377EWJE, factWB553YJZYOKN, factFMOFG5NFQECJ, factRNBB3C2F4R2B, fact6G4MGWV3AZVG, factJWFNOTJNR2DJ, factESN6VXICMG7N, fact2IEXUKAPN74K, fact3N5ZO6EC2HCU, fact2ECWUJILOP56, factQRQBOZDS4Q7U, fact5PX6AW4G7EAC, factPIKOKMNHRJFL, fact2ANZLARKGSPV, factVLRPBVH2AI72, factHLTRWWBYNVLU, factFPIDNF6V6FWB, factL4QD743MHG7O, factLVV7PT2NWK57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow (TopologyByExample.TwinTailedCircle) = (fun i ↦ (150644 : Nat).testBit i.val) :=
  Core.mk_realises 150644 (dec_false fact6XZHW377EWJE) (dec_false factWB553YJZYOKN) (dec_true factFMOFG5NFQECJ) (dec_false factRNBB3C2F4R2B) (dec_true fact6G4MGWV3AZVG) (dec_true factJWFNOTJNR2DJ) (dec_true factESN6VXICMG7N) (dec_false fact2IEXUKAPN74K) (dec_false fact3N5ZO6EC2HCU) (dec_false fact2ECWUJILOP56) (dec_true factQRQBOZDS4Q7U) (dec_true fact5PX6AW4G7EAC) (dec_false factPIKOKMNHRJFL) (dec_false fact2ANZLARKGSPV) (dec_true factVLRPBVH2AI72) (dec_false factHLTRWWBYNVLU) (dec_false factFPIDNF6V6FWB) (dec_true factL4QD743MHG7O) (dec_false factLVV7PT2NWK57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (150644 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TwinTailedCircle), inferInstance, ⟨fact5TAY6IB4TBOH, factW45KFYHHDARX, factOEN4VZFHFTYC⟩, realises17⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TwinTailedCircle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TwinTailedCircle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact5TAY6IB4TBOH), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factW45KFYHHDARX), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOEN4VZFHFTYC)⟩, Core.mk_realises 150644 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact6XZHW377EWJE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factWB553YJZYOKN)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factFMOFG5NFQECJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factRNBB3C2F4R2B)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6G4MGWV3AZVG)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factJWFNOTJNR2DJ)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factESN6VXICMG7N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact2IEXUKAPN74K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact3N5ZO6EC2HCU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact2ECWUJILOP56)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factQRQBOZDS4Q7U)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact5PX6AW4G7EAC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factPIKOKMNHRJFL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact2ANZLARKGSPV)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr factVLRPBVH2AI72)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factHLTRWWBYNVLU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFPIDNF6V6FWB)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factL4QD743MHG7O)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factLVV7PT2NWK57))⟩
-- 0111101001110000001: three-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(ContractibleSpace TopologyByExample.Wild.WThree)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WThree) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WThree) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WThree)) ∧ (¬(Subsingleton TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WThree)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WThree)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WThree) := ⟨factJ66JQEPUW7J6, factBPYI4GAKSM5S, factKGYJVCPQBGIO, factAQOT5UVKIDOM, fact7MSY42WIQD3Z, factNSNCXF27JYVU, fact3NQASYI4MII2, factKJK2XNSBPMJB, factJ726OVRXYIJX, factBZWPPRRN6YVJ, factX7WTWNLUIDGR, factCGJFRUJAG4JA, factVHQI4ZBJWS3Q, factLHISF7FKHWBH, factBIELFHJDVY6D, fact5SGEOH6ZF5FM, factORUFR7H2Q5NB, factZ2ZONLQNLYID, factS7CC42ONPPUO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.Wild.WThree) = (fun i ↦ (265822 : Nat).testBit i.val) :=
  Core.mk_realises 265822 (dec_false factJ66JQEPUW7J6) (dec_true factBPYI4GAKSM5S) (dec_true factKGYJVCPQBGIO) (dec_true factAQOT5UVKIDOM) (dec_true fact7MSY42WIQD3Z) (dec_false factNSNCXF27JYVU) (dec_true fact3NQASYI4MII2) (dec_false factKJK2XNSBPMJB) (dec_false factJ726OVRXYIJX) (dec_true factBZWPPRRN6YVJ) (dec_true factX7WTWNLUIDGR) (dec_true factCGJFRUJAG4JA) (dec_false factVHQI4ZBJWS3Q) (dec_false factLHISF7FKHWBH) (dec_false factBIELFHJDVY6D) (dec_false fact5SGEOH6ZF5FM) (dec_false factORUFR7H2Q5NB) (dec_false factZ2ZONLQNLYID) (dec_true factS7CC42ONPPUO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265822 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WThree), inferInstance, ⟨fact67YJYGVXBCMO, factTXEOVIIW63O6, factHHJ3IS2RSFCZ⟩, realises33⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WThree)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WThree), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact67YJYGVXBCMO), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factTXEOVIIW63O6), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factHHJ3IS2RSFCZ)⟩, Core.mk_realises 265822 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factJ66JQEPUW7J6)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factBPYI4GAKSM5S)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factKGYJVCPQBGIO)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factAQOT5UVKIDOM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7MSY42WIQD3Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factNSNCXF27JYVU)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr fact3NQASYI4MII2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factKJK2XNSBPMJB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factJ726OVRXYIJX)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factBZWPPRRN6YVJ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factX7WTWNLUIDGR)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factCGJFRUJAG4JA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factVHQI4ZBJWS3Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factLHISF7FKHWBH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factBIELFHJDVY6D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact5SGEOH6ZF5FM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factORUFR7H2Q5NB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factZ2ZONLQNLYID)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factS7CC42ONPPUO))⟩
-- 0000000000010000010: figure-eight-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(ContractibleSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace))) := ⟨factEHOQ4RIJWELB, fact4ZQERWWBHLAS, factSN7FJ2ACQZQ5, factPY5DFEG5ZANC, factITK2R5DLO2FC, fact5HFRZQAB3PVL, factKEJ4ACI34AL6, factLP3WUCKKOAHR, fact2TMA7F44GJ4E, factW6O45EYWG52L, factQLMJWNEQJW3H, factLVSIPDDWC2AM, factUR4IRERHXT5D, factB7V4EOOJIUDZ, factLJAYLNNRIEHI, factAOFPFYLU3KQZ, factUG323BWFTTMT, fact4IE43AMKYQKA, factV7EOEOUWFNCT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (133120 : Nat).testBit i.val) :=
  Core.mk_realises 133120 (dec_false factEHOQ4RIJWELB) (dec_false fact4ZQERWWBHLAS) (dec_false factSN7FJ2ACQZQ5) (dec_false factPY5DFEG5ZANC) (dec_false factITK2R5DLO2FC) (dec_false fact5HFRZQAB3PVL) (dec_false factKEJ4ACI34AL6) (dec_false factLP3WUCKKOAHR) (dec_false fact2TMA7F44GJ4E) (dec_false factW6O45EYWG52L) (dec_false factQLMJWNEQJW3H) (dec_true factLVSIPDDWC2AM) (dec_false factUR4IRERHXT5D) (dec_false factB7V4EOOJIUDZ) (dec_false factLJAYLNNRIEHI) (dec_false factAOFPFYLU3KQZ) (dec_false factUG323BWFTTMT) (dec_true fact4IE43AMKYQKA) (dec_false factV7EOEOUWFNCT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133120 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨fact3PM6LKFATNBO, factFVMC353VFQFQ, factJXNCDDG5G5PH⟩, realises49⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact3PM6LKFATNBO), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factFVMC353VFQFQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJXNCDDG5G5PH)⟩, Core.mk_realises 133120 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factEHOQ4RIJWELB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4ZQERWWBHLAS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factSN7FJ2ACQZQ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factPY5DFEG5ZANC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factITK2R5DLO2FC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact5HFRZQAB3PVL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factKEJ4ACI34AL6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factLP3WUCKKOAHR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact2TMA7F44GJ4E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factW6O45EYWG52L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factQLMJWNEQJW3H)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factLVSIPDDWC2AM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factUR4IRERHXT5D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factB7V4EOOJIUDZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factLJAYLNNRIEHI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factAOFPFYLU3KQZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factUG323BWFTTMT)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact4IE43AMKYQKA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factV7EOEOUWFNCT))⟩
-- 0010101000110000000: circle-cross-three-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(ContractibleSpace TopologyByExample.Wild.PTube3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube3)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3)) := ⟨factGMI7P37EAPJY, factYYTNF5X7G7K4, factSA2K7D5IV7IC, factU76MVAWLCN7P, factL56Y5QW5E6YY, fact4TZ5WFBRWBF2, factG3BBRUELQLCK, fact6BZKXPFWIAIV, factRRVCC3SAX7MM, factRLMIBDHQMINZ, factV3XSTMCXRFWF, factHVFDH5PLI5XH, fact33GM7N5M5KTX, fact6B4FQ32NT65I, fact4WWVVUJAOB26, factDY4MOG4JZY5K, factGD4CKCARLG66, fact6N6L75QEPGDD, factEV6IT42VXLFF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow (TopologyByExample.Wild.PTube3) = (fun i ↦ (3156 : Nat).testBit i.val) :=
  Core.mk_realises 3156 (dec_false factGMI7P37EAPJY) (dec_false factYYTNF5X7G7K4) (dec_true factSA2K7D5IV7IC) (dec_false factU76MVAWLCN7P) (dec_true factL56Y5QW5E6YY) (dec_false fact4TZ5WFBRWBF2) (dec_true factG3BBRUELQLCK) (dec_false fact6BZKXPFWIAIV) (dec_false factRRVCC3SAX7MM) (dec_false factRLMIBDHQMINZ) (dec_true factV3XSTMCXRFWF) (dec_true factHVFDH5PLI5XH) (dec_false fact33GM7N5M5KTX) (dec_false fact6B4FQ32NT65I) (dec_false fact4WWVVUJAOB26) (dec_false factDY4MOG4JZY5K) (dec_false factGD4CKCARLG66) (dec_false fact6N6L75QEPGDD) (dec_false factEV6IT42VXLFF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTube3), inferInstance, ⟨factZ5JFC62X2FKE, factMBKLHL2GJA24, factH7W6XRMC3WJC⟩, realises65⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTube3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTube3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factZ5JFC62X2FKE), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factMBKLHL2GJA24), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factH7W6XRMC3WJC)⟩, Core.mk_realises 3156 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factGMI7P37EAPJY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factYYTNF5X7G7K4)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factSA2K7D5IV7IC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factU76MVAWLCN7P)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factL56Y5QW5E6YY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact4TZ5WFBRWBF2)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factG3BBRUELQLCK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact6BZKXPFWIAIV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factRRVCC3SAX7MM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factRLMIBDHQMINZ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factV3XSTMCXRFWF)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factHVFDH5PLI5XH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact33GM7N5M5KTX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact6B4FQ32NT65I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact4WWVVUJAOB26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factDY4MOG4JZY5K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factGD4CKCARLG66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact6N6L75QEPGDD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factEV6IT42VXLFF))⟩
-- 0000100000010000011: klein-bottle-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(ContractibleSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.KleinProducts.Sphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) := ⟨factB5EWOHH5YC4E, factFWMJJWJXEKKC, factPBLPMWQHIBP2, factGJFWRYGS6WD3, factRV4LPCDJA4KH, fact3PU7DARCPSAK, fact7MXFUDZ4FSKY, factWXGFVNLTZ43B, factF7FAHUCGBL32, factM5UTQ4QGSZ5P, factLQJDPA5TYSWX, factTSPXHDXDELER, fact5WK4CP65BAZT, factVU75XNQKZBVA, factVD2UVWELQTQQ, factPRPYRA3GIMUB, factD4IVQGYYEESO, factHTBDI57ZSM4V, factZYBKDJ6BZD23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.KleinProducts.Sphere.Stick) = (fun i ↦ (395280 : Nat).testBit i.val) :=
  Core.mk_realises 395280 (dec_false factB5EWOHH5YC4E) (dec_false factFWMJJWJXEKKC) (dec_false factPBLPMWQHIBP2) (dec_false factGJFWRYGS6WD3) (dec_true factRV4LPCDJA4KH) (dec_false fact3PU7DARCPSAK) (dec_false fact7MXFUDZ4FSKY) (dec_false factWXGFVNLTZ43B) (dec_false factF7FAHUCGBL32) (dec_false factM5UTQ4QGSZ5P) (dec_false factLQJDPA5TYSWX) (dec_true factTSPXHDXDELER) (dec_false fact5WK4CP65BAZT) (dec_false factVU75XNQKZBVA) (dec_false factVD2UVWELQTQQ) (dec_false factPRPYRA3GIMUB) (dec_false factD4IVQGYYEESO) (dec_true factHTBDI57ZSM4V) (dec_true factZYBKDJ6BZD23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395280 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.KleinProducts.Sphere.Stick), inferInstance, ⟨factPDZN5JKFRMW3, factGKBQIEGWYDNO, factUXAKKYYYBEGB⟩, realises81⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.KleinProducts.Sphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.KleinProducts.Sphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factPDZN5JKFRMW3), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factGKBQIEGWYDNO), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factUXAKKYYYBEGB)⟩, Core.mk_realises 395280 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factB5EWOHH5YC4E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factFWMJJWJXEKKC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factPBLPMWQHIBP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factGJFWRYGS6WD3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factRV4LPCDJA4KH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact3PU7DARCPSAK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact7MXFUDZ4FSKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factWXGFVNLTZ43B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factF7FAHUCGBL32)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factM5UTQ4QGSZ5P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factLQJDPA5TYSWX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factTSPXHDXDELER)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5WK4CP65BAZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factVU75XNQKZBVA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factVD2UVWELQTQQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factPRPYRA3GIMUB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factD4IVQGYYEESO)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factHTBDI57ZSM4V)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factZYBKDJ6BZD23))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
