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
public import TopologyByExample.Spaces.CWCylinderExamples
import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.Torus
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev spLF7AAYQRPEIZ := TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane
private noncomputable abbrev sp46U2DV4E6Q3I := (Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval
private noncomputable abbrev spSDB6AVWCQRPE := TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2
private theorem factEBXGUNOK5DCE : ¬(ContractibleSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_contractible
private theorem fact2YJIKVPVN5RA : ¬(SimplyConnectedSpace (Circle × Circle)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (Circle)))
private theorem factAZ4INYVWLGIL : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) := TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
private theorem factBPLP7DCSWBWO : TopologyByExample.AbelianFundamentalGroupSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factAZ4INYVWLGIL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h6
private theorem factHMME73YA37MO : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × Circle)) :=
  have _h7 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h8 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (Circle)))
private theorem fact3QM22RZCQ2YT : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × Circle) :=
  have _h11 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h12 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicY4TS5ZRCONYK _ _ Shared00.factUPOOCH7WGC35 Shared00.factUPOOCH7WGC35 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (Circle)))
private theorem factP5E3IATMBUMO : TopologyByExample.AsphericalSpace (Circle × Circle) :=
  have _h15 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h16 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicY4TS5ZRCONYK _ _ Shared00.factSKJGDFVVHLU5 Shared00.factSKJGDFVVHLU5 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (Circle)))
private theorem factCP43YFF5I6ZB : TopologyByExample.AdmitsHSpaceStructure (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factAZ4INYVWLGIL (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle × Circle)))
private theorem factL4A6XXNFXFAW : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × Circle)) := TopologyByExample.CWManifolds.torus_not_trivialFirstHomology
private theorem factUJC4RZNFXID7 : ¬(TopologyByExample.AcyclicSpace (Circle × Circle)) :=
  propLogicHSOW4744KAQM _ _ factL4A6XXNFXFAW (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (Circle × Circle)))
private theorem factCHIJN5V2W3GR : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × Circle)) :=
  have _h23 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h24 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ Shared00.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (Circle)))
private theorem factBRFIPR5K3F7I : TopologyByExample.TorsionFreeHomologySpace (Circle × Circle) := TopologyByExample.CWManifolds.torus_torsionFreeHomology
private theorem factWTCAPM6BI26E : TopologyByExample.EulerCharacteristicZeroSpace (Circle × Circle) := TopologyByExample.CWManifolds.torus_eulerCharacteristicZero
private theorem factORQS34Y77UYZ : ¬(TopologyByExample.FixedPointProperty (Circle × Circle)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h30 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h30
  have h31 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h31
  have h29 : Nonempty (Circle × Circle) := inferInstance
  exact h29
private theorem fact6CG7PF3HJKZ5 : ¬(Subsingleton (Circle × Circle)) :=
  have _h32 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicBTI3WTX5LYSO _ _ factEBXGUNOK5DCE (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle × Circle)))
private theorem factU3BKNHRGSD2Z : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
private theorem fact7DRDWZHCZW4H : TopologyByExample.HomogeneousSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact3YBNUIIUYUH2 Shared00.fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (Circle)))
private theorem factTFHE4G2MES7R : TopologyByExample.FinitelyManyOrbitsSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.factMPOZHKJOSQ6I Shared00.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (Circle)))
private theorem factNW2SHXEO2JVG : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × Circle)) :=
  have _h39 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h40 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2A4QOZ2YRGUV _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (Circle)))
private theorem factF255LCAKNVUB : TopologyByExample.CWComplexSpace (Circle × Circle) :=
  propLogicV5NG7MQCDZND _ _ _ Shared00.factBWDBZK2R3JOV Shared00.factBWDBZK2R3JOV Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem factSWBRHVHWIERI : PreconnectedSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.fact7IOEVKABKI3D Shared00.fact7IOEVKABKI3D (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Circle)))
private theorem factV64C2AT5MJKR : CompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared00.factZDGZINGKFVX6 Shared00.factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem factKG7CKRK63G4J : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.first
private theorem fact4FKUIJIWNS2A : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Loops) :=
  propLogicHSOW4744KAQM _ _ factKG7CKRK63G4J (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factNV255NWIRODO : ¬(ContractibleSpace TopologyByExample.GraphStick.Loops) :=
  propLogicBTI3WTX5LYSO _ _ fact4FKUIJIWNS2A (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factO4AMPVK7W7KO : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.nonabelian
private theorem factQ6C3MPLDZWVV : ¬(SimplyConnectedSpace TopologyByExample.GraphStick.Loops) :=
  propLogicBTI3WTX5LYSO _ _ factO4AMPVK7W7KO (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factZ3X3UEYBGSJ3 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.torsionFree
private theorem factMRRZ6YW6MDA4 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Loops) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZ3X3UEYBGSJ3 factO4AMPVK7W7KO (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factEFANUHUO7BIU : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.aspherical
private theorem factDS6BYWUPUO6J : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.cw
private theorem factQTK4SHQ6WZWU : PreconnectedSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.connected
private theorem factCEKVAQAK2IEF : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphStick.Loops :=
  propLogicIRMZMUXRMMDI _ _ _ factDS6BYWUPUO6J factQTK4SHQ6WZWU (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factMANA52I7KYJD : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Loops) :=
  propLogic7P4VMALEVM6E _ _ _ factCEKVAQAK2IEF factO4AMPVK7W7KO (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factN4YSWLX45UJV : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.euler
private theorem factXLKCAC5AOUJP : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Loops) :=
  propLogicMWKKQGY7A2YT _ _ factN4YSWLX45UJV (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factNTCYUKGQT6PV : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.homology
private theorem factI5GGBJVBHJYU : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBKZP6KNKAQAA : Nonempty TopologyByExample.GraphStick.Loops := by
  have h63 : Nonempty TopologyByExample.GraphStick.Loops := inferInstance
  exact h63
private theorem factUF4COFHBP2A4 : ¬(Subsingleton TopologyByExample.GraphStick.Loops) :=
  have _h64 : Nonempty TopologyByExample.GraphStick.Loops := conditionBKZP6KNKAQAA
  propLogicBTI3WTX5LYSO _ _ factI5GGBJVBHJYU (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factLYO7P7H3HZQO : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.dimension
private theorem factMDWPI22YIPLA : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.nonhomogeneous
private theorem factTW7AOJ3EPNNI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Loops) :=
  propLogicBTI3WTX5LYSO _ _ factO4AMPVK7W7KO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem factWEV22JKWQ6GQ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.finitelyManyOrbits
private theorem factISVQ47I3GLP5 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.hfpp
private theorem factXFCBPC3XUVVY : CompactSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.compact
private theorem factLKJ7VVJLOWX2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.asph
private theorem fact5TYQFQRCU7EO : ¬(ContractibleSpace TopologyByExample.Wild.WTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factLKJ7VVJLOWX2 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact3NUSEUDNO4JP : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.finite
private theorem factZOIW3PSHJXWL : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP) :=
  propLogicBTI3WTX5LYSO _ _ fact3NUSEUDNO4JP (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact2GFXPTQRIRNF : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.abelian
private theorem factON3DCWJLWDZT : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.torsion
private theorem factRT2PNJH7QK4S : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.hspace
private theorem fact4VLVVF5U4RMM : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.euler
private theorem factICX56UJ54WJE : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP) :=
  propLogicMWKKQGY7A2YT _ _ fact4VLVVF5U4RMM (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factGATA3EOIMYLI : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP) :=
  propLogicHSOW4744KAQM _ _ factICX56UJ54WJE (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factTI4CDJ3AGBKF : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.cw
private theorem factYQ7XPSKS2E55 : PreconnectedSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.connected
private theorem factR5OEUSNJ4CZU : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTubeP :=
  propLogicIRMZMUXRMMDI _ _ _ factTI4CDJ3AGBKF factYQ7XPSKS2E55 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTubeP)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionZM2VZR7PJO3T : Nonempty TopologyByExample.Wild.WTubeP := by
  have h79 : Nonempty TopologyByExample.Wild.WTubeP := inferInstance
  exact h79
private theorem factHWDGJNX7XON4 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP) :=
  have _h80 : Nonempty TopologyByExample.Wild.WTubeP := conditionZM2VZR7PJO3T
  propLogicMRIYWJYDYRXC _ _ _ _ factR5OEUSNJ4CZU fact2GFXPTQRIRNF factZOIW3PSHJXWL (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factMRGC2ST3XY6H : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factR5OEUSNJ4CZU fact2GFXPTQRIRNF factON3DCWJLWDZT (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact2ZLKLKJPF5WO : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.fpp
private theorem factOW4OIIRMV2F2 : ¬(Subsingleton TopologyByExample.Wild.WTubeP) :=
  have _h85 : Nonempty TopologyByExample.Wild.WTubeP := conditionZM2VZR7PJO3T
  propLogicBTI3WTX5LYSO _ _ fact2ZLKLKJPF5WO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTubeP)))
private theorem fact2UWTKBBWAFN5 : CompactSpace TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.compact
private theorem factEWIF52PQRIOW : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP) := TopologyByExample.Wild.WTubeP.orbits
private theorem factLY2IBRAVQ2J7 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factTI4CDJ3AGBKF fact2UWTKBBWAFN5 factEWIF52PQRIOW (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factVFGMIVIIGL3V : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factEWIF52PQRIOW (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factZ6BMNLDKED4K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP) :=
  propLogicHSOW4744KAQM _ _ factRT2PNJH7QK4S (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WTubeP)))
private theorem factLVECF24BX7NM : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP := TopologyByExample.Wild.WTubeP.hfpp
private theorem factXHKI2IKPRIUA : ¬(ContractibleSpace (sp46U2DV4E6Q3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact7VSEKMXGX7ET («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factJUGUPDDKTZDR : ¬(SimplyConnectedSpace (sp46U2DV4E6Q3I)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factXIBMZYF5EEVK («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h100 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDAH7UBD5EXZZ : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := by
  have h99 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h99
  have h101 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h101
  have h98 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
  exact h98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h103 : Nonempty unitInterval := inferInstance
  exact h103
private theorem factPNAHOC2XVDPJ : TopologyByExample.AbelianFundamentalGroupSpace (sp46U2DV4E6Q3I) :=
  have _h102 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h104 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4THJKXAOWZZC Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factF5FXDKGF6GHD : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp46U2DV4E6Q3I)) :=
  have _h107 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h108 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMY6GFVKQ7P5N («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factPUKBJCGGSCQW : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp46U2DV4E6Q3I)) :=
  have _h111 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h112 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPFM3OJ6UVIWN («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factI5BI6IOUO3BN : ¬(TopologyByExample.AsphericalSpace (sp46U2DV4E6Q3I)) :=
  have _h115 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h116 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact43S35JWM7VOV («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factTUQEJYLRF5RR : TopologyByExample.AdmitsHSpaceStructure (sp46U2DV4E6Q3I) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLZR3LDBFZBRH Shared00.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factAI53M5S26P55 : ¬(TopologyByExample.AcyclicSpace (sp46U2DV4E6Q3I)) :=
  have _h121 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h122 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factLWHHIWPB6JZ6 («conditional_rule.product-acyclic-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factK4KSTMEN4QAA : ¬(TopologyByExample.RationallyAcyclicSpace (sp46U2DV4E6Q3I)) :=
  have _h125 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h126 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factVJUIAUXGQBT2 («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factZULSWMWBPRV4 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp46U2DV4E6Q3I)) :=
  have _h129 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h130 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factD4DNL65NNGIN («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact3ZWUHNHEZHUK : ¬(TopologyByExample.TorsionFreeHomologySpace (sp46U2DV4E6Q3I)) :=
  have _h133 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h134 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factMDZGYL2V5TIQ («conditional_rule.product-torsion-free-homology-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factUYQJEV4S2ICP : TopologyByExample.EulerCharacteristicZeroSpace (sp46U2DV4E6Q3I) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factMSF3FKZ4HRKU («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factFTP2K6KPH2DB : ¬(TopologyByExample.FixedPointProperty (sp46U2DV4E6Q3I)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact4KJ36Y6Q4S6S («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factAK5M3PGMQYZD : ¬(DiscreteTopology (sp46U2DV4E6Q3I)) :=
  have _h142 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ Shared00.fact5P2LCLY2HBDO («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factUUVU6WUV3KGX : ¬(Subsingleton (sp46U2DV4E6Q3I)) :=
  propLogicBTI3WTX5LYSO _ _ factAK5M3PGMQYZD (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp46U2DV4E6Q3I)))
private theorem factSS2CPT67BJFU : ¬(TopologyByExample.DimAtMostOneSpace (sp46U2DV4E6Q3I)) :=
  have _h146 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h147 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factET2DINIOVTPZ («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factZM3NQ2GYOIT7 : ¬(TopologyByExample.HomogeneousSpace (sp46U2DV4E6Q3I)) := TopologyByExample.Cylinders.realProjectiveThreeSpaceCircle
private theorem factSY4XH2W5J3ZY : ¬(TopologyByExample.BihomogeneousSpace (sp46U2DV4E6Q3I)) :=
  propLogicHSOW4744KAQM _ _ factZM3NQ2GYOIT7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp46U2DV4E6Q3I)))
private theorem factA5KVCFQCG62C : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp46U2DV4E6Q3I)) :=
  propLogicHSOW4744KAQM _ _ factSY4XH2W5J3ZY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp46U2DV4E6Q3I)))
private theorem factSPBLIV6UXEGU : TopologyByExample.FinitelyManyOrbitsSpace (sp46U2DV4E6Q3I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact6BMA7HFHNBO5 Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact5JJHP3LKS7CZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp46U2DV4E6Q3I)) :=
  have _h156 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  have _h157 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ Shared00.factPF3H7LZM2YW7 («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factHTNLPKF6OMY7 : LocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factQ7XVQMLE23S5 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factBMY7MMWSVTM5 : TopologyByExample.CWComplexSpace (sp46U2DV4E6Q3I) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ Shared00.fact6CGHTAIB3EUG Shared00.fact6JIIX4VPO64F factHTNLPKF6OMY7 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factUCAKOUQ6PF6P : PreconnectedSpace (sp46U2DV4E6Q3I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factUJ2FGNPIJXXQ Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factT3KQJZWE7KJM : CompactSpace (sp46U2DV4E6Q3I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factFD3N6IJLTPJW Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factHQ4BFYLYQXO3 : ¬(ContractibleSpace (spSDB6AVWCQRPE)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact2R4CGD57AEXL («conditional_rule.product-contractible» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factGBYGXESH3QCW : ¬(SimplyConnectedSpace (spSDB6AVWCQRPE)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factK2DT5MCXBK25 («conditional_rule.product-simply-connected» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYZAO6EC2W2NS : Nonempty TopologyByExample.CWKleinBottle := by
  have h172 : Nonempty TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.nonempty
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h174 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h174
private theorem factY36DQJ7LQ2Q3 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spSDB6AVWCQRPE)) :=
  have _h173 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h175 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact7O6OG5K6MFOM («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factMUTP7AMFYCDE : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spSDB6AVWCQRPE)) :=
  have _h178 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h179 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicLPSBYM6D73SM _ _ _ Shared00.fact35IJSWHYTJHM («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factWBSUIRA2PCXL : TopologyByExample.TorsionFreeFundamentalGroupSpace (spSDB6AVWCQRPE) :=
  have _h182 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h183 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic4VMYNYUZUSO5 _ _ _ Shared00.factPZ2VKOEEC2LU Shared00.factEZ4JDBSYYZBE («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factK3WY5QW52E5J : ¬(TopologyByExample.AsphericalSpace (spSDB6AVWCQRPE)) :=
  have _h186 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h187 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factHOAJZN7UG4DK : ¬(TopologyByExample.AdmitsHSpaceStructure (spSDB6AVWCQRPE)) :=
  propLogicLPSBYM6D73SM _ _ _ Shared00.factYJ7BZYG7EG3Z («conditional_rule.product-h-space» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factZHCHHZUA2AV3 : ¬(TopologyByExample.TorsionFreeHomologySpace (spSDB6AVWCQRPE)) := TopologyByExample.KleinProducts.Sphere.homology
private theorem factRNCZ5MZ63XQ2 : ¬(TopologyByExample.AcyclicSpace (spSDB6AVWCQRPE)) :=
  propLogicHSOW4744KAQM _ _ factZHCHHZUA2AV3 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (spSDB6AVWCQRPE)))
private theorem factZMZ3SMJFZCD7 : ¬(TopologyByExample.RationallyAcyclicSpace (spSDB6AVWCQRPE)) :=
  have _h194 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h195 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact5OEPQFSACTRH («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact3SB4WO4OULZP : ¬(TopologyByExample.TrivialFirstHomologySpace (spSDB6AVWCQRPE)) := TopologyByExample.KleinProducts.Sphere.firstHomology
private theorem factFHVHW7UG2UL4 : TopologyByExample.EulerCharacteristicZeroSpace (spSDB6AVWCQRPE) := TopologyByExample.KleinProducts.Sphere.eulerProduct
private theorem factWNAHQAAYXGXZ : ¬(TopologyByExample.FixedPointProperty (spSDB6AVWCQRPE)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factZVEY2K4TZ2UH («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factHFEFEDJF7M6P : ¬(Subsingleton (spSDB6AVWCQRPE)) :=
  propLogicHSOW4744KAQM _ _ factZHCHHZUA2AV3 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (spSDB6AVWCQRPE)))
private theorem factTXXYS3DCWAMX : ¬(TopologyByExample.DimAtMostOneSpace (spSDB6AVWCQRPE)) :=
  have _h202 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h203 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factNKBSMDWN6ANG («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factXAIRPBUPBSHE : TopologyByExample.HomogeneousSpace (spSDB6AVWCQRPE) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.fact2LBI7YVBSTS6 Shared00.factVO23UFJMPULX (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factKGQXLUULPMJ5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spSDB6AVWCQRPE)) :=
  propLogicHSOW4744KAQM _ _ factHOAJZN7UG4DK (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spSDB6AVWCQRPE)))
private theorem factGCWF4CRGFQVR : TopologyByExample.FinitelyManyOrbitsSpace (spSDB6AVWCQRPE) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factH7FDJIE6I575 Shared00.fact25C676OUATZB (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact5P44B6IGVPKX : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spSDB6AVWCQRPE)) :=
  have _h212 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h213 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.fact7HAXD3IRR433 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCEPOGUGUVMEP : LocallyCompactSpace TopologyByExample.CWKleinBottle :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factHOG3IFCTAHDH Shared00.factHNXDTAKJEAQC (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.CWKleinBottle)))
private theorem factTTIQVMNJLAPE : TopologyByExample.CWComplexSpace (spSDB6AVWCQRPE) :=
  propLogic7DAQD2SPIM6P _ _ _ _ _ Shared00.factHOG3IFCTAHDH Shared00.factUT65C33GL4JN factCEPOGUGUVMEP («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCF7UU6HIJX3X : PreconnectedSpace (spSDB6AVWCQRPE) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factQPLD6XAFR64L Shared00.factTFDWUWKYC2IF (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factGDBOVLXH7LPM : CompactSpace (spSDB6AVWCQRPE) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factHNXDTAKJEAQC Shared00.factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factX43MRY4HNIIU : ¬(ContractibleSpace (spLF7AAYQRPEIZ)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact2R4CGD57AEXL («conditional_rule.product-contractible» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factOJU5GKZSEYGM : ¬(SimplyConnectedSpace (spLF7AAYQRPEIZ)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factK2DT5MCXBK25 («conditional_rule.product-simply-connected» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h229 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h229
private theorem factS6SSMTKOYLSE : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spLF7AAYQRPEIZ)) :=
  have _h228 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h230 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact7O6OG5K6MFOM («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBTVURA2B7BZN : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spLF7AAYQRPEIZ)) :=
  have _h233 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h234 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact35IJSWHYTJHM («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7DU7V7HRU732 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spLF7AAYQRPEIZ)) :=
  have _h237 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h238 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factU4HI2BGSLS7G : ¬(TopologyByExample.AsphericalSpace (spLF7AAYQRPEIZ)) :=
  have _h241 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h242 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTSX7THIU4R4H : ¬(TopologyByExample.AdmitsHSpaceStructure (spLF7AAYQRPEIZ)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factYJ7BZYG7EG3Z («conditional_rule.product-h-space» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factVGFUPTNFHO5D : ¬(TopologyByExample.TorsionFreeHomologySpace (spLF7AAYQRPEIZ)) := TopologyByExample.KleinProducts.RealProjectivePlane.homology
private theorem factVQFPXGBDNSNK : ¬(TopologyByExample.AcyclicSpace (spLF7AAYQRPEIZ)) :=
  propLogicHSOW4744KAQM _ _ factVGFUPTNFHO5D (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (spLF7AAYQRPEIZ)))
private theorem factTPTRYEIRMPUZ : ¬(TopologyByExample.RationallyAcyclicSpace (spLF7AAYQRPEIZ)) :=
  have _h249 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h250 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact5OEPQFSACTRH («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWS6VVDKPNDL5 : ¬(TopologyByExample.TrivialFirstHomologySpace (spLF7AAYQRPEIZ)) := TopologyByExample.KleinProducts.RealProjectivePlane.firstHomology
private theorem fact2L6WMZURAA2A : TopologyByExample.EulerCharacteristicZeroSpace (spLF7AAYQRPEIZ) := TopologyByExample.KleinProducts.RealProjectivePlane.eulerProduct
private theorem factZT2UXHAQEOAA : ¬(TopologyByExample.FixedPointProperty (spLF7AAYQRPEIZ)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factZVEY2K4TZ2UH («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factP6HO5VBZUIHW : ¬(Subsingleton (spLF7AAYQRPEIZ)) :=
  propLogicHSOW4744KAQM _ _ factVGFUPTNFHO5D (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (spLF7AAYQRPEIZ)))
private theorem factD23AMI3JZCOH : ¬(TopologyByExample.DimAtMostOneSpace (spLF7AAYQRPEIZ)) :=
  have _h257 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h258 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factNKBSMDWN6ANG («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factZKNNMPZJWQ5I : TopologyByExample.HomogeneousSpace (spLF7AAYQRPEIZ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact2LBI7YVBSTS6 Shared00.factGZQINBWKNT5U (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factG5IMRSLLRS7N : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLF7AAYQRPEIZ)) :=
  propLogicHSOW4744KAQM _ _ factTSX7THIU4R4H (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spLF7AAYQRPEIZ)))
private theorem factOXC7U232USRF : TopologyByExample.FinitelyManyOrbitsSpace (spLF7AAYQRPEIZ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factH7FDJIE6I575 Shared00.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPJHOAOAXPCRT : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spLF7AAYQRPEIZ)) :=
  have _h267 : Nonempty TopologyByExample.CWKleinBottle := conditionYZAO6EC2W2NS
  have _h268 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact7HAXD3IRR433 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factXDTFBSGDDS4X : TopologyByExample.CWComplexSpace (spLF7AAYQRPEIZ) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factHOG3IFCTAHDH Shared00.factB2Y7EOFMGUHM factCEPOGUGUVMEP («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factDPZFC2PDZCRO : PreconnectedSpace (spLF7AAYQRPEIZ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factQPLD6XAFR64L Shared00.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factIZ72FON5WBWU : CompactSpace (spLF7AAYQRPEIZ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factHNXDTAKJEAQC Shared00.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CWKleinBottle)) (Y := (TopologyByExample.RealProjectivePlane)))
-- 0010111000110001110: torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(ContractibleSpace (Circle × Circle))) ∧ (¬(SimplyConnectedSpace (Circle × Circle))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × Circle)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × Circle))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × Circle)) ∧ (TopologyByExample.AsphericalSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × Circle)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × Circle))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × Circle))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × Circle))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × Circle)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × Circle)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × Circle))) ∧ (¬(Subsingleton (Circle × Circle))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle))) ∧ (TopologyByExample.HomogeneousSpace (Circle × Circle)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × Circle)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × Circle))) := ⟨factEBXGUNOK5DCE, fact2YJIKVPVN5RA, factBPLP7DCSWBWO, factHMME73YA37MO, fact3QM22RZCQ2YT, factP5E3IATMBUMO, factCP43YFF5I6ZB, factUJC4RZNFXID7, factCHIJN5V2W3GR, factL4A6XXNFXFAW, factBRFIPR5K3F7I, factWTCAPM6BI26E, factORQS34Y77UYZ, fact6CG7PF3HJKZ5, factU3BKNHRGSD2Z, fact7DRDWZHCZW4H, factAZ4INYVWLGIL, factTFHE4G2MES7R, factNW2SHXEO2JVG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (Circle × Circle) = (fun i ↦ (232564 : Nat).testBit i.val) :=
  Core.mk_realises 232564 (dec_false factEBXGUNOK5DCE) (dec_false fact2YJIKVPVN5RA) (dec_true factBPLP7DCSWBWO) (dec_false factHMME73YA37MO) (dec_true fact3QM22RZCQ2YT) (dec_true factP5E3IATMBUMO) (dec_true factCP43YFF5I6ZB) (dec_false factUJC4RZNFXID7) (dec_false factCHIJN5V2W3GR) (dec_false factL4A6XXNFXFAW) (dec_true factBRFIPR5K3F7I) (dec_true factWTCAPM6BI26E) (dec_false factORQS34Y77UYZ) (dec_false fact6CG7PF3HJKZ5) (dec_false factU3BKNHRGSD2Z) (dec_true fact7DRDWZHCZW4H) (dec_true factAZ4INYVWLGIL) (dec_true factTFHE4G2MES7R) (dec_false factNW2SHXEO2JVG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (232564 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × Circle), inferInstance, ⟨factF255LCAKNVUB, factSWBRHVHWIERI, factV64C2AT5MJKR⟩, realises5⟩
  | let smallEquiv := (equivShrink.{0} (Circle × Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × Circle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factF255LCAKNVUB), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSWBRHVHWIERI), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factV64C2AT5MJKR)⟩, Core.mk_realises 232564 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factEBXGUNOK5DCE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact2YJIKVPVN5RA)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factBPLP7DCSWBWO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factHMME73YA37MO)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3QM22RZCQ2YT)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factP5E3IATMBUMO)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factCP43YFF5I6ZB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factUJC4RZNFXID7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factCHIJN5V2W3GR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factL4A6XXNFXFAW)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factBRFIPR5K3F7I)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factWTCAPM6BI26E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factORQS34Y77UYZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact6CG7PF3HJKZ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factU3BKNHRGSD2Z)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact7DRDWZHCZW4H)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr factAZ4INYVWLGIL)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factTFHE4G2MES7R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factNW2SHXEO2JVG))⟩
-- 0000110000110000011: circle-cross-tailed-figure-eight-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(ContractibleSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops)) ∧ (¬(Subsingleton TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops) := ⟨factNV255NWIRODO, factQ6C3MPLDZWVV, factO4AMPVK7W7KO, factMRRZ6YW6MDA4, factZ3X3UEYBGSJ3, factEFANUHUO7BIU, factMANA52I7KYJD, fact4FKUIJIWNS2A, factXLKCAC5AOUJP, factKG7CKRK63G4J, factNTCYUKGQT6PV, factN4YSWLX45UJV, factI5GGBJVBHJYU, factUF4COFHBP2A4, factLYO7P7H3HZQO, factMDWPI22YIPLA, factTW7AOJ3EPNNI, factWEV22JKWQ6GQ, factISVQ47I3GLP5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.GraphStick.Loops) = (fun i ↦ (396336 : Nat).testBit i.val) :=
  Core.mk_realises 396336 (dec_false factNV255NWIRODO) (dec_false factQ6C3MPLDZWVV) (dec_false factO4AMPVK7W7KO) (dec_false factMRRZ6YW6MDA4) (dec_true factZ3X3UEYBGSJ3) (dec_true factEFANUHUO7BIU) (dec_false factMANA52I7KYJD) (dec_false fact4FKUIJIWNS2A) (dec_false factXLKCAC5AOUJP) (dec_false factKG7CKRK63G4J) (dec_true factNTCYUKGQT6PV) (dec_true factN4YSWLX45UJV) (dec_false factI5GGBJVBHJYU) (dec_false factUF4COFHBP2A4) (dec_false factLYO7P7H3HZQO) (dec_false factMDWPI22YIPLA) (dec_false factTW7AOJ3EPNNI) (dec_true factWEV22JKWQ6GQ) (dec_true factISVQ47I3GLP5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396336 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphStick.Loops), inferInstance, ⟨factDS6BYWUPUO6J, factQTK4SHQ6WZWU, factXFCBPC3XUVVY⟩, realises21⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphStick.Loops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphStick.Loops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factDS6BYWUPUO6J), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factQTK4SHQ6WZWU), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factXFCBPC3XUVVY)⟩, Core.mk_realises 396336 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factNV255NWIRODO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factQ6C3MPLDZWVV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factO4AMPVK7W7KO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMRRZ6YW6MDA4)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factZ3X3UEYBGSJ3)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factEFANUHUO7BIU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factMANA52I7KYJD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact4FKUIJIWNS2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factXLKCAC5AOUJP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factKG7CKRK63G4J)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factNTCYUKGQT6PV)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factN4YSWLX45UJV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factI5GGBJVBHJYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factUF4COFHBP2A4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factLYO7P7H3HZQO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factMDWPI22YIPLA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factTW7AOJ3EPNNI)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factWEV22JKWQ6GQ)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factISVQ47I3GLP5))⟩
-- 0010000000010000001: circle-cross-real-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(ContractibleSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP) := ⟨fact5TYQFQRCU7EO, factZOIW3PSHJXWL, fact2GFXPTQRIRNF, fact3NUSEUDNO4JP, factON3DCWJLWDZT, factLKJ7VVJLOWX2, factRT2PNJH7QK4S, factGATA3EOIMYLI, factICX56UJ54WJE, factHWDGJNX7XON4, factMRGC2ST3XY6H, fact4VLVVF5U4RMM, fact2ZLKLKJPF5WO, factOW4OIIRMV2F2, factLY2IBRAVQ2J7, factVFGMIVIIGL3V, factZ6BMNLDKED4K, factEWIF52PQRIOW, factLVECF24BX7NM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow (TopologyByExample.Wild.WTubeP) = (fun i ↦ (264196 : Nat).testBit i.val) :=
  Core.mk_realises 264196 (dec_false fact5TYQFQRCU7EO) (dec_false factZOIW3PSHJXWL) (dec_true fact2GFXPTQRIRNF) (dec_false fact3NUSEUDNO4JP) (dec_false factON3DCWJLWDZT) (dec_false factLKJ7VVJLOWX2) (dec_false factRT2PNJH7QK4S) (dec_false factGATA3EOIMYLI) (dec_false factICX56UJ54WJE) (dec_false factHWDGJNX7XON4) (dec_false factMRGC2ST3XY6H) (dec_true fact4VLVVF5U4RMM) (dec_false fact2ZLKLKJPF5WO) (dec_false factOW4OIIRMV2F2) (dec_false factLY2IBRAVQ2J7) (dec_false factVFGMIVIIGL3V) (dec_false factZ6BMNLDKED4K) (dec_false factEWIF52PQRIOW) (dec_true factLVECF24BX7NM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264196 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTubeP), inferInstance, ⟨factTI4CDJ3AGBKF, factYQ7XPSKS2E55, fact2UWTKBBWAFN5⟩, realises37⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTubeP)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTubeP), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTI4CDJ3AGBKF), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factYQ7XPSKS2E55), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact2UWTKBBWAFN5)⟩, Core.mk_realises 264196 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact5TYQFQRCU7EO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factZOIW3PSHJXWL)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact2GFXPTQRIRNF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3NUSEUDNO4JP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factON3DCWJLWDZT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factLKJ7VVJLOWX2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factRT2PNJH7QK4S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factGATA3EOIMYLI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factICX56UJ54WJE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factHWDGJNX7XON4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factMRGC2ST3XY6H)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact4VLVVF5U4RMM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact2ZLKLKJPF5WO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factOW4OIIRMV2F2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factLY2IBRAVQ2J7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factVFGMIVIIGL3V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factZ6BMNLDKED4K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factEWIF52PQRIOW)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factLVECF24BX7NM))⟩
-- 0010001000010000010: circle-rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(ContractibleSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) := ⟨factXHKI2IKPRIUA, factJUGUPDDKTZDR, factPNAHOC2XVDPJ, factF5FXDKGF6GHD, factPUKBJCGGSCQW, factI5BI6IOUO3BN, factTUQEJYLRF5RR, factAI53M5S26P55, factK4KSTMEN4QAA, factZULSWMWBPRV4, fact3ZWUHNHEZHUK, factUYQJEV4S2ICP, factFTP2K6KPH2DB, factUUVU6WUV3KGX, factSS2CPT67BJFU, factZM3NQ2GYOIT7, factA5KVCFQCG62C, factSPBLIV6UXEGU, fact5JJHP3LKS7CZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) = (fun i ↦ (133188 : Nat).testBit i.val) :=
  Core.mk_realises 133188 (dec_false factXHKI2IKPRIUA) (dec_false factJUGUPDDKTZDR) (dec_true factPNAHOC2XVDPJ) (dec_false factF5FXDKGF6GHD) (dec_false factPUKBJCGGSCQW) (dec_false factI5BI6IOUO3BN) (dec_true factTUQEJYLRF5RR) (dec_false factAI53M5S26P55) (dec_false factK4KSTMEN4QAA) (dec_false factZULSWMWBPRV4) (dec_false fact3ZWUHNHEZHUK) (dec_true factUYQJEV4S2ICP) (dec_false factFTP2K6KPH2DB) (dec_false factUUVU6WUV3KGX) (dec_false factSS2CPT67BJFU) (dec_false factZM3NQ2GYOIT7) (dec_false factA5KVCFQCG62C) (dec_true factSPBLIV6UXEGU) (dec_false fact5JJHP3LKS7CZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133188 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ⟨factBMY7MMWSVTM5, factUCAKOUQ6PF6P, factT3KQJZWE7KJM⟩, realises53⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factBMY7MMWSVTM5), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factUCAKOUQ6PF6P), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factT3KQJZWE7KJM)⟩, Core.mk_realises 133188 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factXHKI2IKPRIUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factJUGUPDDKTZDR)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factPNAHOC2XVDPJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factF5FXDKGF6GHD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factPUKBJCGGSCQW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factI5BI6IOUO3BN)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factTUQEJYLRF5RR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factAI53M5S26P55)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factK4KSTMEN4QAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factZULSWMWBPRV4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact3ZWUHNHEZHUK)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factUYQJEV4S2ICP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factFTP2K6KPH2DB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factUUVU6WUV3KGX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factSS2CPT67BJFU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factZM3NQ2GYOIT7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factA5KVCFQCG62C)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factSPBLIV6UXEGU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5JJHP3LKS7CZ))⟩
-- 0000100000010001010: klein-bottle-cross-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(ContractibleSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(Subsingleton (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2))) := ⟨factHQ4BFYLYQXO3, factGBYGXESH3QCW, factY36DQJ7LQ2Q3, factMUTP7AMFYCDE, factWBSUIRA2PCXL, factK3WY5QW52E5J, factHOAJZN7UG4DK, factRNCZ5MZ63XQ2, factZMZ3SMJFZCD7, fact3SB4WO4OULZP, factZHCHHZUA2AV3, factFHVHW7UG2UL4, factWNAHQAAYXGXZ, factHFEFEDJF7M6P, factTXXYS3DCWAMX, factXAIRPBUPBSHE, factKGQXLUULPMJ5, factGCWF4CRGFQVR, fact5P44B6IGVPKX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) = (fun i ↦ (165904 : Nat).testBit i.val) :=
  Core.mk_realises 165904 (dec_false factHQ4BFYLYQXO3) (dec_false factGBYGXESH3QCW) (dec_false factY36DQJ7LQ2Q3) (dec_false factMUTP7AMFYCDE) (dec_true factWBSUIRA2PCXL) (dec_false factK3WY5QW52E5J) (dec_false factHOAJZN7UG4DK) (dec_false factRNCZ5MZ63XQ2) (dec_false factZMZ3SMJFZCD7) (dec_false fact3SB4WO4OULZP) (dec_false factZHCHHZUA2AV3) (dec_true factFHVHW7UG2UL4) (dec_false factWNAHQAAYXGXZ) (dec_false factHFEFEDJF7M6P) (dec_false factTXXYS3DCWAMX) (dec_true factXAIRPBUPBSHE) (dec_false factKGQXLUULPMJ5) (dec_true factGCWF4CRGFQVR) (dec_false fact5P44B6IGVPKX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165904 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2), inferInstance, ⟨factTTIQVMNJLAPE, factCF7UU6HIJX3X, factGDBOVLXH7LPM⟩, realises69⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTTIQVMNJLAPE), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factCF7UU6HIJX3X), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factGDBOVLXH7LPM)⟩, Core.mk_realises 165904 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factHQ4BFYLYQXO3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factGBYGXESH3QCW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factY36DQJ7LQ2Q3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMUTP7AMFYCDE)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWBSUIRA2PCXL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factK3WY5QW52E5J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factHOAJZN7UG4DK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factRNCZ5MZ63XQ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factZMZ3SMJFZCD7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact3SB4WO4OULZP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factZHCHHZUA2AV3)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factFHVHW7UG2UL4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factWNAHQAAYXGXZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factHFEFEDJF7M6P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factTXXYS3DCWAMX)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factXAIRPBUPBSHE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factKGQXLUULPMJ5)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factGCWF4CRGFQVR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5P44B6IGVPKX))⟩
-- 0000000000010001010: klein-bottle-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(ContractibleSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane))) := ⟨factX43MRY4HNIIU, factOJU5GKZSEYGM, factS6SSMTKOYLSE, factBTVURA2B7BZN, fact7DU7V7HRU732, factU4HI2BGSLS7G, factTSX7THIU4R4H, factVQFPXGBDNSNK, factTPTRYEIRMPUZ, factWS6VVDKPNDL5, factVGFUPTNFHO5D, fact2L6WMZURAA2A, factZT2UXHAQEOAA, factP6HO5VBZUIHW, factD23AMI3JZCOH, factZKNNMPZJWQ5I, factG5IMRSLLRS7N, factOXC7U232USRF, factPJHOAOAXPCRT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) = (fun i ↦ (165888 : Nat).testBit i.val) :=
  Core.mk_realises 165888 (dec_false factX43MRY4HNIIU) (dec_false factOJU5GKZSEYGM) (dec_false factS6SSMTKOYLSE) (dec_false factBTVURA2B7BZN) (dec_false fact7DU7V7HRU732) (dec_false factU4HI2BGSLS7G) (dec_false factTSX7THIU4R4H) (dec_false factVQFPXGBDNSNK) (dec_false factTPTRYEIRMPUZ) (dec_false factWS6VVDKPNDL5) (dec_false factVGFUPTNFHO5D) (dec_true fact2L6WMZURAA2A) (dec_false factZT2UXHAQEOAA) (dec_false factP6HO5VBZUIHW) (dec_false factD23AMI3JZCOH) (dec_true factZKNNMPZJWQ5I) (dec_false factG5IMRSLLRS7N) (dec_true factOXC7U232USRF) (dec_false factPJHOAOAXPCRT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165888 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane), inferInstance, ⟨factXDTFBSGDDS4X, factDPZFC2PDZCRO, factIZ72FON5WBWU⟩, realises85⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factXDTFBSGDDS4X), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factDPZFC2PDZCRO), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factIZ72FON5WBWU)⟩, Core.mk_realises 165888 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factX43MRY4HNIIU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factOJU5GKZSEYGM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factS6SSMTKOYLSE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factBTVURA2B7BZN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact7DU7V7HRU732)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factU4HI2BGSLS7G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factTSX7THIU4R4H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factVQFPXGBDNSNK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factTPTRYEIRMPUZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factWS6VVDKPNDL5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factVGFUPTNFHO5D)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact2L6WMZURAA2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factZT2UXHAQEOAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factP6HO5VBZUIHW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factD23AMI3JZCOH)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factZKNNMPZJWQ5I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factG5IMRSLLRS7N)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factOXC7U232USRF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factPJHOAOAXPCRT))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
