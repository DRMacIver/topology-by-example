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
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWGraphProducts
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev spH7IBP2N5MPW4 := (TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane
private noncomputable abbrev spDAZ6T6A57PK2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private theorem factX26B2BWRRJDT : TopologyByExample.TrivialFirstHomologySpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ Shared00.factCD4AZZ534LDA (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (spDAZ6T6A57PK2)))
private theorem factVGBOXT52FJVP : TopologyByExample.TorsionFreeHomologySpace (spDAZ6T6A57PK2) := TopologyByExample.CWManifolds.sphere_torsionFreeHomology
private theorem factSW3CNERRKIBP : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spDAZ6T6A57PK2)) := TopologyByExample.CWManifolds.sphere_not_eulerCharacteristicZero
private theorem factEU57CLE27V4M : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (spDAZ6T6A57PK2) := by
  have h4 : Nonempty (spDAZ6T6A57PK2) := TopologyByExample.Sphere.nonempty
  exact h4
private theorem factJUUZORDKRNKK : ¬(Subsingleton (spDAZ6T6A57PK2)) :=
  have _h5 : Nonempty (spDAZ6T6A57PK2) := conditionLCYCLDCIIDL2
  propLogicBTI3WTX5LYSO _ _ factEU57CLE27V4M (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (spDAZ6T6A57PK2)))
private theorem factPBDGUBL5AX5L : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.asph
private theorem factD3WQTRF7CQLE : ¬(ContractibleSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ factPBDGUBL5AX5L (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factMIBZKNL2O6RX : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.finite
private theorem factIDBJ4GNPZA2W : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ factMIBZKNL2O6RX (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factV6LPI3MU2CQC : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.cw
private theorem factZ7OQDDHRFJVQ : PreconnectedSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.connected
private theorem factU6OFQR35UQFS : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTubeP3 :=
  propLogicIRMZMUXRMMDI _ _ _ factV6LPI3MU2CQC factZ7OQDDHRFJVQ (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factCSGDM4L7JNEG : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.hspace
private theorem factKOG4YGKWAC2N : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP3 :=
  propLogicZ5QG5UVBVFQI _ _ _ factU6OFQR35UQFS factCSGDM4L7JNEG (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factDGI4AKMNDAIO : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.torsion
private theorem fact2NJJ3ETKKDPJ : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.euler
private theorem fact6LUT6WAKB5BB : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicMWKKQGY7A2YT _ _ fact2NJJ3ETKKDPJ (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factJNEXLORSA4R2 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicHSOW4744KAQM _ _ fact6LUT6WAKB5BB (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTubeP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWSCYNLO7NYBA : Nonempty TopologyByExample.Wild.WTubeP3 := by
  have h20 : Nonempty TopologyByExample.Wild.WTubeP3 := inferInstance
  exact h20
private theorem factNR5XJHU2KBG2 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP3) :=
  have _h21 : Nonempty TopologyByExample.Wild.WTubeP3 := conditionWSCYNLO7NYBA
  propLogicMRIYWJYDYRXC _ _ _ _ factU6OFQR35UQFS factKOG4YGKWAC2N factIDBJ4GNPZA2W (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factJXJ2EBDVWFOJ : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP3) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factU6OFQR35UQFS factKOG4YGKWAC2N factDGI4AKMNDAIO (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factDMKFU3NBNQWX : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.fpp
private theorem fact3OGAU2YZHGFL : ¬(Subsingleton TopologyByExample.Wild.WTubeP3) :=
  have _h26 : Nonempty TopologyByExample.Wild.WTubeP3 := conditionWSCYNLO7NYBA
  propLogicBTI3WTX5LYSO _ _ factDMKFU3NBNQWX (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factCQP4UZLOQH6R : CompactSpace TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.compact
private theorem factG6TNTVE4F6KR : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3) := TopologyByExample.Wild.WTubeP3.orbits
private theorem factCF7AWDOJNACI : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factV6LPI3MU2CQC factCQP4UZLOQH6R factG6TNTVE4F6KR (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factB4YILPV5R4T6 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ factG6TNTVE4F6KR (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem fact7PPUILX7GUE3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3 := TopologyByExample.Wild.WTubeP3.hfpp
private theorem factFINZIMO7I2EP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP3) :=
  propLogicPO62FX7M2V75 _ _ _ fact7PPUILX7GUE3 fact3OGAU2YZHGFL (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTubeP3)))
private theorem factVNWYOU5CGUXV : ¬(ContractibleSpace (spH7IBP2N5MPW4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factS2F45YDFKYY2 («conditional_rule.product-contractible» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4BC5UPBUTPHQ : ¬(SimplyConnectedSpace (spH7IBP2N5MPW4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGH7UYNZHV7WM («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2ODRA4EEM3T5 : Nonempty TopologyByExample.ThetaGraph := by
  have h40 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h42 : Nonempty unitInterval := inferInstance
  exact h42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQCVBDH32XE7U : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := by
  have h41 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  let : Nonempty TopologyByExample.ThetaGraph := h41
  have h43 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h43
  have h39 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := inferInstance
  exact h39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h45 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h45
private theorem factLXYPQD6ACK47 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spH7IBP2N5MPW4)) :=
  have _h44 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h46 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDKUVD54BVGRO («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact57M4CBRZIU6X : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spH7IBP2N5MPW4)) :=
  have _h49 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h50 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFWYGMIL3S76X («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factRJLC2UAA53Y3 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spH7IBP2N5MPW4)) :=
  have _h53 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h54 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicEORSNBC7IGRK _ _ _ Shared00.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKEWOGXJDMYW5 : ¬(TopologyByExample.AsphericalSpace (spH7IBP2N5MPW4)) :=
  have _h57 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h58 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicEORSNBC7IGRK _ _ _ Shared00.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWTMSDJLVDPRE : ¬(TopologyByExample.AdmitsHSpaceStructure (spH7IBP2N5MPW4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factIJPOXKRQSJOQ («conditional_rule.product-h-space» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factJRO53N7NDBWI : ¬(TopologyByExample.TorsionFreeHomologySpace (spH7IBP2N5MPW4)) := TopologyByExample.GraphProducts.RealProjectivePlane.homology
private theorem factPSLB5NT52IMQ : ¬(TopologyByExample.AcyclicSpace (spH7IBP2N5MPW4)) :=
  propLogicHSOW4744KAQM _ _ factJRO53N7NDBWI (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (spH7IBP2N5MPW4)))
private theorem factNWSYES6HYS65 : ¬(TopologyByExample.RationallyAcyclicSpace (spH7IBP2N5MPW4)) :=
  have _h65 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h66 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAQEP42RROULG _ _ _ Shared00.factDBR3NI2MU3WM («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factIII5H5QRLDLQ : ¬(TopologyByExample.TrivialFirstHomologySpace (spH7IBP2N5MPW4)) := TopologyByExample.GraphProducts.RealProjectivePlane.firstHomology
private theorem fact3OV76D6GENS5 : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spH7IBP2N5MPW4)) := TopologyByExample.GraphProducts.RealProjectivePlane.euler
private theorem fact2N7SNDMCFXNA : ¬(TopologyByExample.FixedPointProperty (spH7IBP2N5MPW4)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factHETBL7IFMQT2 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factHKVUH2EICANV : ¬(Subsingleton (spH7IBP2N5MPW4)) :=
  propLogicHSOW4744KAQM _ _ factJRO53N7NDBWI (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (spH7IBP2N5MPW4)))
private theorem factPCST2545Y7XM : ¬(TopologyByExample.DimAtMostOneSpace (spH7IBP2N5MPW4)) :=
  have _h73 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h74 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factNGJEC4ITQDTL («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factHWRLMNDXNAF7 : ¬(TopologyByExample.HomogeneousSpace (spH7IBP2N5MPW4)) := TopologyByExample.GraphProducts.RealProjectivePlane.nonhomogeneous
private theorem factUPEL4KQCOH22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spH7IBP2N5MPW4)) :=
  propLogicHSOW4744KAQM _ _ factWTMSDJLVDPRE (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spH7IBP2N5MPW4)))
private theorem fact4MH5WWMKVHGW : TopologyByExample.FinitelyManyOrbitsSpace (spH7IBP2N5MPW4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factWLOLV4VFKFFR Shared00.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPNS2N2EEGSXN : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spH7IBP2N5MPW4)) :=
  have _h81 : Nonempty (TopologyByExample.ThetaGraph × unitInterval) := conditionQCVBDH32XE7U
  have _h82 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAQEP42RROULG _ _ _ Shared00.factSDEXYO7SGJ2T («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factSJK2YCFHF7FR : TopologyByExample.CWComplexSpace (spH7IBP2N5MPW4) :=
  propLogicMIM6DNLFJOFV _ _ _ _ _ Shared00.factQCIRBMWFOEW2 Shared00.factB2Y7EOFMGUHM Shared00.fact4NW5TMX3M7MA («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKX5TWR64YOCG : PreconnectedSpace (spH7IBP2N5MPW4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factGVHY7NVU3FFO Shared00.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factAK3Z3NYRPB6I : CompactSpace (spH7IBP2N5MPW4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factJCARWZUUQLF3 Shared00.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThetaGraph × unitInterval)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factOHBIUZ67IZ6C : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.asph
private theorem factSXYVHLJHP5JR : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factOHBIUZ67IZ6C (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factON24CN7C4WDW : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonabelian
private theorem fact4Q2UDVDJ3LZD : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factON24CN7C4WDW (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factRDTZKOHNWZWQ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.infiniteGroup
private theorem factYCSQVM2R6FFW : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.torsion
private theorem factMP6R7QALQ52Z : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.cw
private theorem factMZTX5ETFAUAJ : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.connected
private theorem fact7RRKI6Y6BTUN : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factMP6R7QALQ52Z factMZTX5ETFAUAJ (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factM2DADIBQY3ZS : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ fact7RRKI6Y6BTUN factON24CN7C4WDW (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem fact3XKOYPHC3LHE : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.homology
private theorem factZLC35IMRQLP2 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicHSOW4744KAQM _ _ fact3XKOYPHC3LHE (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factTJAUMZO22ZZ2 : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.compact
private theorem factMCDB2QOFXXVV : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.noFpp
private theorem factILAOURB6AWKG : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factMP6R7QALQ52Z factTJAUMZO22ZZ2 factMCDB2QOFXXVV (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factUG32SHOZ62UW : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.first
private theorem factNP3QN72FXBRN : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.euler
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionE6ZHIUOQTDUZ : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := by
  have h103 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := inferInstance
  exact h103
private theorem factF67JVDBTSEFA : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  have _h104 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := conditionE6ZHIUOQTDUZ
  propLogicBTI3WTX5LYSO _ _ factMCDB2QOFXXVV (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factQTUHB3Y6I3LI : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factMP6R7QALQ52Z factTJAUMZO22ZZ2 fact3XKOYPHC3LHE (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factYECKUNWWRJWN : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonhomogeneous
private theorem factFFYA45R2FJVW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factON24CN7C4WDW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)))
private theorem factQRE223V2DOLW : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.orbits
private theorem factLRP3LIZM7AFN : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := TopologyByExample.GraphManifoldSticks.RealProjectivePlane.hfpp
-- 0010111000110011110: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(ContractibleSpace Circle)) ∧ (¬(SimplyConnectedSpace Circle)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Circle) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace Circle)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Circle) ∧ (TopologyByExample.AsphericalSpace Circle) ∧ (TopologyByExample.AdmitsHSpaceStructure Circle) ∧ (¬(TopologyByExample.AcyclicSpace Circle)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace Circle)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace Circle)) ∧ (TopologyByExample.TorsionFreeHomologySpace Circle) ∧ (TopologyByExample.EulerCharacteristicZeroSpace Circle) ∧ (¬(TopologyByExample.FixedPointProperty Circle)) ∧ (¬(Subsingleton Circle)) ∧ (TopologyByExample.DimAtMostOneSpace Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) := ⟨Shared00.fact5BF4YIWU5KYP, Shared00.fact3GL43PISXF6E, Shared00.factYLJMLOZTVLK4, Shared00.factZKEDKUGDAHOB, Shared00.factUPOOCH7WGC35, Shared00.factSKJGDFVVHLU5, Shared00.factXZ64NSC37FKI, Shared00.fact3CRPV7TX6EO2, Shared00.factQQKGVP34JPFB, Shared00.fact4CHUTI2GBRTX, Shared00.factUEK2IZJ7HCXW, Shared00.factZBOTCV46LJ37, Shared00.factOKAXLSZNSLYC, Shared00.fact346XHJ7BJDIW, Shared00.fact4GQDWPDDYQYM, Shared00.fact3YBNUIIUYUH2, Shared00.factUGFSLWTW37TR, Shared00.factMPOZHKJOSQ6I, Shared00.factBKJEVG7OKWW4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (Circle) = (fun i ↦ (248948 : Nat).testBit i.val) :=
  Core.mk_realises 248948 (dec_false Shared00.fact5BF4YIWU5KYP) (dec_false Shared00.fact3GL43PISXF6E) (dec_true Shared00.factYLJMLOZTVLK4) (dec_false Shared00.factZKEDKUGDAHOB) (dec_true Shared00.factUPOOCH7WGC35) (dec_true Shared00.factSKJGDFVVHLU5) (dec_true Shared00.factXZ64NSC37FKI) (dec_false Shared00.fact3CRPV7TX6EO2) (dec_false Shared00.factQQKGVP34JPFB) (dec_false Shared00.fact4CHUTI2GBRTX) (dec_true Shared00.factUEK2IZJ7HCXW) (dec_true Shared00.factZBOTCV46LJ37) (dec_false Shared00.factOKAXLSZNSLYC) (dec_false Shared00.fact346XHJ7BJDIW) (dec_true Shared00.fact4GQDWPDDYQYM) (dec_true Shared00.fact3YBNUIIUYUH2) (dec_true Shared00.factUGFSLWTW37TR) (dec_true Shared00.factMPOZHKJOSQ6I) (dec_false Shared00.factBKJEVG7OKWW4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (248948 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle), inferInstance, ⟨Shared00.factBWDBZK2R3JOV, Shared00.fact7IOEVKABKI3D, Shared00.factZDGZINGKFVX6⟩, realises7⟩
  | let smallEquiv := (equivShrink.{0} (Circle)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factBWDBZK2R3JOV), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.fact7IOEVKABKI3D), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factZDGZINGKFVX6)⟩, Core.mk_realises 248948 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact5BF4YIWU5KYP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact3GL43PISXF6E)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factYLJMLOZTVLK4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factZKEDKUGDAHOB)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factUPOOCH7WGC35)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared00.factSKJGDFVVHLU5)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared00.factXZ64NSC37FKI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.fact3CRPV7TX6EO2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factQQKGVP34JPFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.fact4CHUTI2GBRTX)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared00.factUEK2IZJ7HCXW)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared00.factZBOTCV46LJ37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factOKAXLSZNSLYC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr Shared00.fact346XHJ7BJDIW)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared00.fact4GQDWPDDYQYM)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared00.fact3YBNUIIUYUH2)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared00.factUGFSLWTW37TR)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factMPOZHKJOSQ6I)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factBKJEVG7OKWW4))⟩
-- 0111100001100001010: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.TrivialFirstHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Subsingleton (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨Shared00.factC5PLLKP6UVWB, Shared00.factCD4AZZ534LDA, Shared00.factXXIHMHEQH7LN, Shared00.factJLU365SRD6YD, Shared00.factEZ4JDBSYYZBE, Shared00.factC3MZAY4255HO, Shared00.fact2B3J67EEDRSR, Shared00.factO6OWYOJUQBUG, Shared00.factUR6AA6RAUZ4R, factX26B2BWRRJDT, factVGBOXT52FJVP, factSW3CNERRKIBP, Shared00.factE3CHKBTIUWY6, factJUUZORDKRNKK, Shared00.factIDIYT3MT3A3B, Shared00.factVO23UFJMPULX, factEU57CLE27V4M, Shared00.fact25C676OUATZB, Shared00.factMXY3KDMXVJ5J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (165406 : Nat).testBit i.val) :=
  Core.mk_realises 165406 (dec_false Shared00.factC5PLLKP6UVWB) (dec_true Shared00.factCD4AZZ534LDA) (dec_true Shared00.factXXIHMHEQH7LN) (dec_true Shared00.factJLU365SRD6YD) (dec_true Shared00.factEZ4JDBSYYZBE) (dec_false Shared00.factC3MZAY4255HO) (dec_false Shared00.fact2B3J67EEDRSR) (dec_false Shared00.factO6OWYOJUQBUG) (dec_false Shared00.factUR6AA6RAUZ4R) (dec_true factX26B2BWRRJDT) (dec_true factVGBOXT52FJVP) (dec_false factSW3CNERRKIBP) (dec_false Shared00.factE3CHKBTIUWY6) (dec_false factJUUZORDKRNKK) (dec_false Shared00.factIDIYT3MT3A3B) (dec_true Shared00.factVO23UFJMPULX) (dec_false factEU57CLE27V4M) (dec_true Shared00.fact25C676OUATZB) (dec_false Shared00.factMXY3KDMXVJ5J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165406 : Nat).testBit i.val) := by
  first
  | exact ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ⟨Shared00.factUT65C33GL4JN, Shared00.factTFDWUWKYC2IF, Shared00.factLVLBALH3SVLA⟩, realises23⟩
  | let smallEquiv := (equivShrink.{0} (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factUT65C33GL4JN), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factTFDWUWKYC2IF), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factLVLBALH3SVLA)⟩, Core.mk_realises 165406 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.factC5PLLKP6UVWB)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factCD4AZZ534LDA)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factXXIHMHEQH7LN)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factJLU365SRD6YD)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factEZ4JDBSYYZBE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared00.factC3MZAY4255HO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.fact2B3J67EEDRSR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factO6OWYOJUQBUG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factUR6AA6RAUZ4R)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factX26B2BWRRJDT)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factVGBOXT52FJVP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factSW3CNERRKIBP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factE3CHKBTIUWY6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factJUUZORDKRNKK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared00.factIDIYT3MT3A3B)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared00.factVO23UFJMPULX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factEU57CLE27V4M)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.fact25C676OUATZB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factMXY3KDMXVJ5J))⟩
-- 0010001000010000001: circle-cross-rp3-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(ContractibleSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTubeP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3) := ⟨factD3WQTRF7CQLE, factIDBJ4GNPZA2W, factKOG4YGKWAC2N, factMIBZKNL2O6RX, factDGI4AKMNDAIO, factPBDGUBL5AX5L, factCSGDM4L7JNEG, factJNEXLORSA4R2, fact6LUT6WAKB5BB, factNR5XJHU2KBG2, factJXJ2EBDVWFOJ, fact2NJJ3ETKKDPJ, factDMKFU3NBNQWX, fact3OGAU2YZHGFL, factCF7AWDOJNACI, factB4YILPV5R4T6, factFINZIMO7I2EP, factG6TNTVE4F6KR, fact7PPUILX7GUE3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.Wild.WTubeP3) = (fun i ↦ (264260 : Nat).testBit i.val) :=
  Core.mk_realises 264260 (dec_false factD3WQTRF7CQLE) (dec_false factIDBJ4GNPZA2W) (dec_true factKOG4YGKWAC2N) (dec_false factMIBZKNL2O6RX) (dec_false factDGI4AKMNDAIO) (dec_false factPBDGUBL5AX5L) (dec_true factCSGDM4L7JNEG) (dec_false factJNEXLORSA4R2) (dec_false fact6LUT6WAKB5BB) (dec_false factNR5XJHU2KBG2) (dec_false factJXJ2EBDVWFOJ) (dec_true fact2NJJ3ETKKDPJ) (dec_false factDMKFU3NBNQWX) (dec_false fact3OGAU2YZHGFL) (dec_false factCF7AWDOJNACI) (dec_false factB4YILPV5R4T6) (dec_false factFINZIMO7I2EP) (dec_false factG6TNTVE4F6KR) (dec_true fact7PPUILX7GUE3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264260 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTubeP3), inferInstance, ⟨factV6LPI3MU2CQC, factZ7OQDDHRFJVQ, factCQP4UZLOQH6R⟩, realises39⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTubeP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTubeP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factV6LPI3MU2CQC), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factZ7OQDDHRFJVQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factCQP4UZLOQH6R)⟩, Core.mk_realises 264260 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factD3WQTRF7CQLE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factIDBJ4GNPZA2W)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factKOG4YGKWAC2N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMIBZKNL2O6RX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factDGI4AKMNDAIO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factPBDGUBL5AX5L)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factCSGDM4L7JNEG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factJNEXLORSA4R2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact6LUT6WAKB5BB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factNR5XJHU2KBG2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factJXJ2EBDVWFOJ)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact2NJJ3ETKKDPJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factDMKFU3NBNQWX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact3OGAU2YZHGFL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factCF7AWDOJNACI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factB4YILPV5R4T6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFINZIMO7I2EP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factG6TNTVE4F6KR)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact7PPUILX7GUE3))⟩
-- 0000000000000000010: theta-cylinder-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(ContractibleSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane))) := ⟨factVNWYOU5CGUXV, fact4BC5UPBUTPHQ, factLXYPQD6ACK47, fact57M4CBRZIU6X, factRJLC2UAA53Y3, factKEWOGXJDMYW5, factWTMSDJLVDPRE, factPSLB5NT52IMQ, factNWSYES6HYS65, factIII5H5QRLDLQ, factJRO53N7NDBWI, fact3OV76D6GENS5, fact2N7SNDMCFXNA, factHKVUH2EICANV, factPCST2545Y7XM, factHWRLMNDXNAF7, factUPEL4KQCOH22, fact4MH5WWMKVHGW, factPNS2N2EEGSXN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane) = (fun i ↦ (131072 : Nat).testBit i.val) :=
  Core.mk_realises 131072 (dec_false factVNWYOU5CGUXV) (dec_false fact4BC5UPBUTPHQ) (dec_false factLXYPQD6ACK47) (dec_false fact57M4CBRZIU6X) (dec_false factRJLC2UAA53Y3) (dec_false factKEWOGXJDMYW5) (dec_false factWTMSDJLVDPRE) (dec_false factPSLB5NT52IMQ) (dec_false factNWSYES6HYS65) (dec_false factIII5H5QRLDLQ) (dec_false factJRO53N7NDBWI) (dec_false fact3OV76D6GENS5) (dec_false fact2N7SNDMCFXNA) (dec_false factHKVUH2EICANV) (dec_false factPCST2545Y7XM) (dec_false factHWRLMNDXNAF7) (dec_false factUPEL4KQCOH22) (dec_true fact4MH5WWMKVHGW) (dec_false factPNS2N2EEGSXN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131072 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane), inferInstance, ⟨factSJK2YCFHF7FR, factKX5TWR64YOCG, factAK3Z3NYRPB6I⟩, realises55⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.ThetaGraph × unitInterval) × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factSJK2YCFHF7FR), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factKX5TWR64YOCG), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factAK3Z3NYRPB6I)⟩, Core.mk_realises 131072 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factVNWYOU5CGUXV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4BC5UPBUTPHQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factLXYPQD6ACK47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact57M4CBRZIU6X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factRJLC2UAA53Y3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factKEWOGXJDMYW5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factWTMSDJLVDPRE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factPSLB5NT52IMQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factNWSYES6HYS65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factIII5H5QRLDLQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factJRO53N7NDBWI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact3OV76D6GENS5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact2N7SNDMCFXNA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factHKVUH2EICANV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factPCST2545Y7XM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factHWRLMNDXNAF7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factUPEL4KQCOH22)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact4MH5WWMKVHGW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factPNS2N2EEGSXN))⟩
-- 0000000000000000011: theta-cylinder-cross-rp2-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) := ⟨factSXYVHLJHP5JR, fact4Q2UDVDJ3LZD, factON24CN7C4WDW, factRDTZKOHNWZWQ, factYCSQVM2R6FFW, factOHBIUZ67IZ6C, factM2DADIBQY3ZS, factZLC35IMRQLP2, factILAOURB6AWKG, factUG32SHOZ62UW, fact3XKOYPHC3LHE, factNP3QN72FXBRN, factMCDB2QOFXXVV, factF67JVDBTSEFA, factQTUHB3Y6I3LI, factYECKUNWWRJWN, factFFYA45R2FJVW, factQRE223V2DOLW, factLRP3LIZM7AFN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) = (fun i ↦ (393216 : Nat).testBit i.val) :=
  Core.mk_realises 393216 (dec_false factSXYVHLJHP5JR) (dec_false fact4Q2UDVDJ3LZD) (dec_false factON24CN7C4WDW) (dec_false factRDTZKOHNWZWQ) (dec_false factYCSQVM2R6FFW) (dec_false factOHBIUZ67IZ6C) (dec_false factM2DADIBQY3ZS) (dec_false factZLC35IMRQLP2) (dec_false factILAOURB6AWKG) (dec_false factUG32SHOZ62UW) (dec_false fact3XKOYPHC3LHE) (dec_false factNP3QN72FXBRN) (dec_false factMCDB2QOFXXVV) (dec_false factF67JVDBTSEFA) (dec_false factQTUHB3Y6I3LI) (dec_false factYECKUNWWRJWN) (dec_false factFFYA45R2FJVW) (dec_true factQRE223V2DOLW) (dec_true factLRP3LIZM7AFN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (393216 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick), inferInstance, ⟨factMP6R7QALQ52Z, factMZTX5ETFAUAJ, factTJAUMZO22ZZ2⟩, realises71⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factMP6R7QALQ52Z), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factMZTX5ETFAUAJ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factTJAUMZO22ZZ2)⟩, Core.mk_realises 393216 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factSXYVHLJHP5JR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4Q2UDVDJ3LZD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factON24CN7C4WDW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factRDTZKOHNWZWQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factYCSQVM2R6FFW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factOHBIUZ67IZ6C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factM2DADIBQY3ZS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZLC35IMRQLP2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factILAOURB6AWKG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factUG32SHOZ62UW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact3XKOYPHC3LHE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factNP3QN72FXBRN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factMCDB2QOFXXVV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factF67JVDBTSEFA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factQTUHB3Y6I3LI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factYECKUNWWRJWN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFFYA45R2FJVW)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factQRE223V2DOLW)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factLRP3LIZM7AFN))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
