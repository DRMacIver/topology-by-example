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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealProjectivePlane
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev spFLURB6RBWJGI := TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane
private theorem factQ5X6QQZBTMRZ : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ Shared01.factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factUKLD3JMT2P5H : ¬(Subsingleton TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact7UF5BDYYGYVS (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factVHU6ALZFPLJ3 : ¬(SimplyConnectedSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.notSimply
private theorem factSMOZ6FG4HOHM : ¬(ContractibleSpace TopologyByExample.RP2Stick) :=
  propLogicHSOW4744KAQM _ _ factVHU6ALZFPLJ3 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.RP2Stick)))
private theorem fact4NQQONCRI6GC : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.abelian
private theorem factLSHV2LECZPTF : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.finite
private theorem factQ2OSDTKKSDZC : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.rational
private theorem fact3MCOW2AKZSE3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RP2Stick :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2OSDTKKSDZC (fun _ ↦ «conditional_rule.rationally-acyclic-implies-path-connected» (X := (TopologyByExample.RP2Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5PENEABKVEGD : Nonempty TopologyByExample.RP2Stick := by
  have h10 : Nonempty TopologyByExample.RP2Stick := inferInstance
  exact h10
private theorem fact2WZ6APJXKRIK : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP2Stick) :=
  have _h11 : Nonempty TopologyByExample.RP2Stick := condition5PENEABKVEGD
  propLogicMRIYWJYDYRXC _ _ _ _ fact3MCOW2AKZSE3 factLSHV2LECZPTF factVHU6ALZFPLJ3 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.RP2Stick)))
private theorem factTZCPXNXJA4DX : TopologyByExample.CWComplexSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.cw
private theorem fact3GSCKVK26JZB : CompactSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.compact
private theorem factD3AJHD6OJET4 : PreconnectedSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.connected
private theorem fact56HMAZ6HB3IJ : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP2Stick) :=
  propLogic27A7SAUGIGCQ _ _ factQ2OSDTKKSDZC (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RP2Stick)))
private theorem fact4DBEMTECS5GF : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RP2Stick) :=
  propLogicE562BXRMTQ2W _ _ _ _ _ _ _ factTZCPXNXJA4DX fact3GSCKVK26JZB factD3AJHD6OJET4 fact4NQQONCRI6GC factSMOZ6FG4HOHM fact56HMAZ6HB3IJ (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-abelian-aspherical-not-contractible-implies-euler-zero» (X := (TopologyByExample.RP2Stick)) (h6 := h6))
private theorem factKJNCDEXUQ42N : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.noHSpace
private theorem factLDKOGTO2DIST : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP2Stick) :=
  have _h19 : Nonempty TopologyByExample.RP2Stick := condition5PENEABKVEGD
  propLogicMRIYWJYDYRXC _ _ _ _ fact3MCOW2AKZSE3 fact4NQQONCRI6GC factVHU6ALZFPLJ3 (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.RP2Stick)))
private theorem fact7UV73KYEHTLG : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RP2Stick) :=
  propLogicHSOW4744KAQM _ _ factLDKOGTO2DIST (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.RP2Stick)))
private theorem fact4LLOFGRBLEXY : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP2Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ fact3MCOW2AKZSE3 fact4NQQONCRI6GC fact2WZ6APJXKRIK (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RP2Stick)))
private theorem factQY2NPBL2C5GQ : TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.fpp
private theorem factSYXDNFUSNUN3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP2Stick) :=
  propLogicHSOW4744KAQM _ _ factKJNCDEXUQ42N (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RP2Stick)))
private theorem fact3PUPP3MGIVZW : ¬(Subsingleton TopologyByExample.RP2Stick) :=
  have _h27 : Nonempty TopologyByExample.RP2Stick := condition5PENEABKVEGD
  propLogicBTI3WTX5LYSO _ _ factSYXDNFUSNUN3 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (TopologyByExample.RP2Stick)))
private theorem factW7FKORUDSZV4 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.dimension
private theorem fact7VAECDMEPKYZ : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick) := TopologyByExample.RP2Stick.nonhomogeneous
private theorem factE64D5F6T6EOB : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick := TopologyByExample.RP2Stick.finitelyManyOrbits
private theorem factLJ6BQ4VFNCSR : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP2Stick :=
  propLogic2ONNXVYZFURY _ _ factQY2NPBL2C5GQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RP2Stick)))
private theorem factFV42JAJBIXKX : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.first
private theorem factRE3GBXK7DWUL : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WLoops) :=
  propLogicHSOW4744KAQM _ _ factFV42JAJBIXKX (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WLoops)))
private theorem factUVU32R56TU7E : ¬(ContractibleSpace TopologyByExample.Wild.WLoops) :=
  propLogicBTI3WTX5LYSO _ _ factRE3GBXK7DWUL (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WLoops)))
private theorem factOISZRTENXTEZ : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.abelian
private theorem factJTJZTCKWZN6M : ¬(SimplyConnectedSpace TopologyByExample.Wild.WLoops) :=
  propLogicBTI3WTX5LYSO _ _ factOISZRTENXTEZ (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem factWGEJKNJBIZLB : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.torsion
private theorem fact5W6UXX75C7GP : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WLoops) :=
  propLogic4UB2S7LKD7V7 _ _ _ factWGEJKNJBIZLB factOISZRTENXTEZ (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem factZIIDIXZC2MF6 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.asph
private theorem factHBQ5YAKOZEYG : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.cw
private theorem factESHON6W2CQLF : PreconnectedSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.connected
private theorem factVLHA5ZT5S5LM : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WLoops :=
  propLogicIRMZMUXRMMDI _ _ _ factHBQ5YAKOZEYG factESHON6W2CQLF (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WLoops)))
private theorem factOAWHES56WPWC : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WLoops) :=
  propLogic7P4VMALEVM6E _ _ _ factVLHA5ZT5S5LM factOISZRTENXTEZ (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem factJMQNXVTQESSM : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.euler
private theorem factXU63DU3U4VCR : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WLoops) :=
  propLogicMWKKQGY7A2YT _ _ factJMQNXVTQESSM (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WLoops)))
private theorem factWF5JMNGFHVRR : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.hom
private theorem factOQ53AFIDN22X : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6AZLAQ4SBEBI : Nonempty TopologyByExample.Wild.WLoops := by
  have h46 : Nonempty TopologyByExample.Wild.WLoops := inferInstance
  exact h46
private theorem factXIQY2S7OZ2GA : ¬(Subsingleton TopologyByExample.Wild.WLoops) :=
  have _h47 : Nonempty TopologyByExample.Wild.WLoops := condition6AZLAQ4SBEBI
  propLogicBTI3WTX5LYSO _ _ factOQ53AFIDN22X (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WLoops)))
private theorem factXZW7ZNLJUYWK : CompactSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.compact
private theorem fact27OA3LI4G4OO : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.orbits
private theorem factFYPVMHWBLGAU : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WLoops) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factHBQ5YAKOZEYG factXZW7ZNLJUYWK fact27OA3LI4G4OO (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WLoops)))
private theorem factJPJRIY6QKQGH : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WLoops) :=
  propLogicBTI3WTX5LYSO _ _ fact27OA3LI4G4OO (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WLoops)))
private theorem factW2GJDPRWEFI4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WLoops) :=
  propLogicBTI3WTX5LYSO _ _ factOISZRTENXTEZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem factANQW37QCFJ7W : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.hfpp
private theorem factRST4LWN2N3N5 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.euler
private theorem factRGC4OEEGMB5C : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PThree) :=
  propLogicMWKKQGY7A2YT _ _ factRST4LWN2N3N5 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PThree)))
private theorem factDIFMGJI7YNG3 : ¬(ContractibleSpace TopologyByExample.Wild.PThree) :=
  propLogicHSOW4744KAQM _ _ factRGC4OEEGMB5C (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PThree)))
private theorem factJVS5E5O76NWP : SimplyConnectedSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.simply
private theorem fact4FCSD373EGHQ : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogicOVQ5B3QYRHE2 _ _ factJVS5E5O76NWP (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
private theorem fact3HRVOJ4AXVHM : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogicOVQ5B3QYRHE2 _ _ factJVS5E5O76NWP (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
private theorem fact3KB5FLOL6JLG : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PThree :=
  propLogic2ONNXVYZFURY _ _ factJVS5E5O76NWP (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PThree)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFNP73JP6DUCV : Nonempty TopologyByExample.Wild.PThree := by
  have h66 : Nonempty TopologyByExample.Wild.PThree := inferInstance
  exact h66
private theorem factIWAQYBPHIGH2 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PThree) :=
  have _h67 : Nonempty TopologyByExample.Wild.PThree := conditionFNP73JP6DUCV
  propLogicDV2UOA6B2ALK _ _ _ _ fact3HRVOJ4AXVHM fact3KB5FLOL6JLG factRST4LWN2N3N5 (fun _ _ _ ↦ «conditional_rule.aspherical-finite-torsion-free-pi1-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PThree)))
private theorem factPQPEJSDIL5W2 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.hspace
private theorem factKBQPHG7ISNUJ : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PThree) :=
  propLogicHSOW4744KAQM _ _ factRGC4OEEGMB5C (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PThree)))
private theorem factBGA6PT4QRH4V : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PThree :=
  propLogic2ONNXVYZFURY _ _ factJVS5E5O76NWP (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PThree)))
private theorem factRK5PWSPLAUZD : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.hom
private theorem fact7HPADOH62Y46 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree) := TopologyByExample.Wild.PThree.hfpp
private theorem factX4FRLQRRYR2X : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PThree) :=
  propLogicHSOW4744KAQM _ _ fact7HPADOH62Y46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PThree)))
private theorem factCY6EGQ7INKY2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree) := TopologyByExample.Wild.PThree.orbits
private theorem fact2Z3SRRT2USYE : ¬(Subsingleton TopologyByExample.Wild.PThree) :=
  propLogicBTI3WTX5LYSO _ _ factCY6EGQ7INKY2 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem factDVCYWVEOT4QK : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.cw
private theorem factEEDGJTAD5HCW : CompactSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.compact
private theorem fact5OU3PWOLIZWI : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PThree) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factDVCYWVEOT4QK factEEDGJTAD5HCW factCY6EGQ7INKY2 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem factUVUSZVP5FHUX : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PThree) :=
  propLogicBTI3WTX5LYSO _ _ factCY6EGQ7INKY2 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PThree)))
private theorem factZUKCQ77YDDZP : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PThree) :=
  propLogicHSOW4744KAQM _ _ factUVUSZVP5FHUX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PThree)))
private theorem factIC4HHJWIOWRU : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PThree) :=
  propLogicHSOW4744KAQM _ _ factZUKCQ77YDDZP (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PThree)))
private theorem factTPEH2MJMZ6XD : PreconnectedSpace TopologyByExample.Wild.PThree := TopologyByExample.Wild.PThree.connected
private theorem factS2F45YDFKYY2 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
private theorem factGJH7CBGXL3FZ : ¬(ContractibleSpace (spFLURB6RBWJGI)) :=
  propLogicOANGXDX5MQHV _ _ _ factS2F45YDFKYY2 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factGH7UYNZHV7WM : ¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ Shared01.factY6QL6AWZJUFR (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectivePlane)))
private theorem fact4Z7F3DKU5I44 : ¬(SimplyConnectedSpace (spFLURB6RBWJGI)) :=
  propLogicOANGXDX5MQHV _ _ _ factGH7UYNZHV7WM («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h92 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h94 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h94
private theorem fact4VWYVGXS3NY2 : TopologyByExample.AbelianFundamentalGroupSpace (spFLURB6RBWJGI) :=
  have _h93 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h95 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared01.factXXIHMHEQH7LN Shared01.factTKSFZRHWMDMD («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact2L4PAIR5T4GS : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
private theorem factPPELUNDKFDJI : TopologyByExample.FiniteFundamentalGroupSpace (spFLURB6RBWJGI) :=
  have _h98 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h99 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared01.factJLU365SRD6YD fact2L4PAIR5T4GS («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factMR3JV6MUPJO4 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spFLURB6RBWJGI)) :=
  have _h102 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h103 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared01.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact5GLFCXCE4DCZ : ¬(TopologyByExample.AsphericalSpace (spFLURB6RBWJGI)) :=
  have _h106 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h107 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared01.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact2ON3WI3ASGJJ : ¬(TopologyByExample.AdmitsHSpaceStructure (spFLURB6RBWJGI)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared01.factIJPOXKRQSJOQ («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factFZYFOWPQ7DDV : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ Shared01.factAKMD2UT3IPZ6 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factDJIQLBFSAMGC : ¬(TopologyByExample.AcyclicSpace (spFLURB6RBWJGI)) :=
  have _h114 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h115 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ factFZYFOWPQ7DDV («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact26TV2CRYGA5F : ¬(TopologyByExample.RationallyAcyclicSpace (spFLURB6RBWJGI)) :=
  have _h118 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h119 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factUR6AA6RAUZ4R («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factORJ3H5IDQFCY : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_trivialFirstHomology
private theorem factAIX6E2YDOCZH : ¬(TopologyByExample.TrivialFirstHomologySpace (spFLURB6RBWJGI)) :=
  have _h122 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h123 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ factORJ3H5IDQFCY («conditional_rule.product-trivial-first-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factSNVZN3YSRZFQ : ¬(TopologyByExample.TorsionFreeHomologySpace (spFLURB6RBWJGI)) :=
  have _h126 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h127 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factAKMD2UT3IPZ6 («conditional_rule.product-torsion-free-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factGBUPCCSIJC4P : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spFLURB6RBWJGI)) := TopologyByExample.SphereManifolds.RealProjectivePlane.eulerProduct
private theorem factYZYDBVCU3BX6 : ¬(TopologyByExample.FixedPointProperty (spFLURB6RBWJGI)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factE3CHKBTIUWY6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCO7VP7ULVYKF : ¬(DiscreteTopology (spFLURB6RBWJGI)) :=
  have _h133 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAHLBXSEGHYIE _ _ Shared01.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factORIEVKPUS2UN : ¬(Subsingleton (spFLURB6RBWJGI)) :=
  propLogicBTI3WTX5LYSO _ _ factCO7VP7ULVYKF (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spFLURB6RBWJGI)))
private theorem factVENEX7MGYIFJ : ¬(TopologyByExample.DimAtMostOneSpace (spFLURB6RBWJGI)) :=
  have _h137 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h138 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factNGJEC4ITQDTL («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPWJZJTEWS3U4 : TopologyByExample.HomogeneousSpace (spFLURB6RBWJGI) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factVO23UFJMPULX Shared01.factGZQINBWKNT5U (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factRTMWF7UJ6JUG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFLURB6RBWJGI)) :=
  propLogicHSOW4744KAQM _ _ fact2ON3WI3ASGJJ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spFLURB6RBWJGI)))
private theorem factOUNKJMJB3JZV : TopologyByExample.FinitelyManyOrbitsSpace (spFLURB6RBWJGI) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact25C676OUATZB Shared01.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTDYEIH77BVAF : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spFLURB6RBWJGI)) :=
  have _h147 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h148 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4NW5TMX3M7MA : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factB2Y7EOFMGUHM Shared01.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factL2HLAXHWAZ7I : TopologyByExample.CWComplexSpace (spFLURB6RBWJGI) :=
  propLogicKYDVF47OZCWH _ _ _ _ _ Shared01.factUT65C33GL4JN Shared01.factB2Y7EOFMGUHM fact4NW5TMX3M7MA («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factOIL3V7BUH3KS : PreconnectedSpace (spFLURB6RBWJGI) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTFDWUWKYC2IF Shared01.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBR3PBAWH2HZP : CompactSpace (spFLURB6RBWJGI) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factLVLBALH3SVLA Shared01.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
-- 0011001000010001110: real-projective-three-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(ContractibleSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(Subsingleton TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectiveThreeSpace) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace)) := ⟨Shared01.factS23SZ6FXF7IO, Shared01.factXUIL77Z7C7ZH, Shared01.factCV7A7ZRRN2A2, Shared01.factULTGDLTIJFZC, Shared01.fact6SGH6676X5FU, Shared01.fact7UF5BDYYGYVS, factQ5X6QQZBTMRZ, Shared01.factYDSX5KX3LI6Y, Shared01.factNTPL772U47HB, Shared01.factGMZAXFQUN576, Shared01.factCDZ7VQJEU7NH, Shared01.factOCPARYWET3OJ, Shared01.fact4Z37QLB7IGBY, factUKLD3JMT2P5H, Shared01.factLAK6VNNGUWKS, Shared01.fact3JRCBLNQNCUU, Shared01.factJQRUY7IQQQHN, Shared01.factKXQRTE5POGLN, Shared01.factNRYQRQGWKQDW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow (TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (231500 : Nat).testBit i.val) :=
  Core.mk_realises 231500 (dec_false Shared01.factS23SZ6FXF7IO) (dec_false Shared01.factXUIL77Z7C7ZH) (dec_true Shared01.factCV7A7ZRRN2A2) (dec_true Shared01.factULTGDLTIJFZC) (dec_false Shared01.fact6SGH6676X5FU) (dec_false Shared01.fact7UF5BDYYGYVS) (dec_true factQ5X6QQZBTMRZ) (dec_false Shared01.factYDSX5KX3LI6Y) (dec_false Shared01.factNTPL772U47HB) (dec_false Shared01.factGMZAXFQUN576) (dec_false Shared01.factCDZ7VQJEU7NH) (dec_true Shared01.factOCPARYWET3OJ) (dec_false Shared01.fact4Z37QLB7IGBY) (dec_false factUKLD3JMT2P5H) (dec_false Shared01.factLAK6VNNGUWKS) (dec_true Shared01.fact3JRCBLNQNCUU) (dec_true Shared01.factJQRUY7IQQQHN) (dec_true Shared01.factKXQRTE5POGLN) (dec_false Shared01.factNRYQRQGWKQDW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (231500 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨Shared01.factGLAI7NN7NWMU, Shared01.fact7IKDMCZRLJ7K, Shared01.factCMK3MUC3PON2⟩, realises9⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared01.factGLAI7NN7NWMU), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.fact7IKDMCZRLJ7K), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.factCMK3MUC3PON2)⟩, Core.mk_realises 231500 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared01.factS23SZ6FXF7IO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared01.factXUIL77Z7C7ZH)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factCV7A7ZRRN2A2)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factULTGDLTIJFZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact6SGH6676X5FU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared01.fact7UF5BDYYGYVS)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factQ5X6QQZBTMRZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.factYDSX5KX3LI6Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared01.factNTPL772U47HB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.factGMZAXFQUN576)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared01.factCDZ7VQJEU7NH)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr Shared01.factOCPARYWET3OJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.fact4Z37QLB7IGBY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factUKLD3JMT2P5H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared01.factLAK6VNNGUWKS)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared01.fact3JRCBLNQNCUU)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr Shared01.factJQRUY7IQQQHN)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factKXQRTE5POGLN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared01.factNRYQRQGWKQDW))⟩
-- 0011000010001000011: real-projective-plane-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(ContractibleSpace TopologyByExample.RP2Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RP2Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RP2Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RP2Stick) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RP2Stick)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RP2Stick) ∧ (¬(Subsingleton TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RP2Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RP2Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RP2Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RP2Stick) := ⟨factSMOZ6FG4HOHM, factVHU6ALZFPLJ3, fact4NQQONCRI6GC, factLSHV2LECZPTF, fact2WZ6APJXKRIK, fact4DBEMTECS5GF, factKJNCDEXUQ42N, fact7UV73KYEHTLG, factQ2OSDTKKSDZC, factLDKOGTO2DIST, fact4LLOFGRBLEXY, fact56HMAZ6HB3IJ, factQY2NPBL2C5GQ, fact3PUPP3MGIVZW, factW7FKORUDSZV4, fact7VAECDMEPKYZ, factSYXDNFUSNUN3, factE64D5F6T6EOB, factLJ6BQ4VFNCSR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.RP2Stick) = (fun i ↦ (397580 : Nat).testBit i.val) :=
  Core.mk_realises 397580 (dec_false factSMOZ6FG4HOHM) (dec_false factVHU6ALZFPLJ3) (dec_true fact4NQQONCRI6GC) (dec_true factLSHV2LECZPTF) (dec_false fact2WZ6APJXKRIK) (dec_false fact4DBEMTECS5GF) (dec_false factKJNCDEXUQ42N) (dec_false fact7UV73KYEHTLG) (dec_true factQ2OSDTKKSDZC) (dec_false factLDKOGTO2DIST) (dec_false fact4LLOFGRBLEXY) (dec_false fact56HMAZ6HB3IJ) (dec_true factQY2NPBL2C5GQ) (dec_false fact3PUPP3MGIVZW) (dec_false factW7FKORUDSZV4) (dec_false fact7VAECDMEPKYZ) (dec_false factSYXDNFUSNUN3) (dec_true factE64D5F6T6EOB) (dec_true factLJ6BQ4VFNCSR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (397580 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RP2Stick), inferInstance, ⟨factTZCPXNXJA4DX, factD3AJHD6OJET4, fact3GSCKVK26JZB⟩, realises25⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RP2Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RP2Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTZCPXNXJA4DX), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factD3AJHD6OJET4), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact3GSCKVK26JZB)⟩, Core.mk_realises 397580 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factSMOZ6FG4HOHM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factVHU6ALZFPLJ3)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4NQQONCRI6GC)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factLSHV2LECZPTF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact2WZ6APJXKRIK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact4DBEMTECS5GF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factKJNCDEXUQ42N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact7UV73KYEHTLG)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factQ2OSDTKKSDZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factLDKOGTO2DIST)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact4LLOFGRBLEXY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact56HMAZ6HB3IJ)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factQY2NPBL2C5GQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact3PUPP3MGIVZW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factW7FKORUDSZV4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7VAECDMEPKYZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factSYXDNFUSNUN3)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factE64D5F6T6EOB)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factLJ6BQ4VFNCSR))⟩
-- 0000110000110000001: circle-cross-tailed-figure-eight-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(ContractibleSpace TopologyByExample.Wild.WLoops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops)) ∧ (¬(Subsingleton TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops) := ⟨factUVU32R56TU7E, factJTJZTCKWZN6M, factOISZRTENXTEZ, fact5W6UXX75C7GP, factWGEJKNJBIZLB, factZIIDIXZC2MF6, factOAWHES56WPWC, factRE3GBXK7DWUL, factXU63DU3U4VCR, factFV42JAJBIXKX, factWF5JMNGFHVRR, factJMQNXVTQESSM, factOQ53AFIDN22X, factXIQY2S7OZ2GA, factFYPVMHWBLGAU, factJPJRIY6QKQGH, factW2GJDPRWEFI4, fact27OA3LI4G4OO, factANQW37QCFJ7W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.Wild.WLoops) = (fun i ↦ (265264 : Nat).testBit i.val) :=
  Core.mk_realises 265264 (dec_false factUVU32R56TU7E) (dec_false factJTJZTCKWZN6M) (dec_false factOISZRTENXTEZ) (dec_false fact5W6UXX75C7GP) (dec_true factWGEJKNJBIZLB) (dec_true factZIIDIXZC2MF6) (dec_false factOAWHES56WPWC) (dec_false factRE3GBXK7DWUL) (dec_false factXU63DU3U4VCR) (dec_false factFV42JAJBIXKX) (dec_true factWF5JMNGFHVRR) (dec_true factJMQNXVTQESSM) (dec_false factOQ53AFIDN22X) (dec_false factXIQY2S7OZ2GA) (dec_false factFYPVMHWBLGAU) (dec_false factJPJRIY6QKQGH) (dec_false factW2GJDPRWEFI4) (dec_false fact27OA3LI4G4OO) (dec_true factANQW37QCFJ7W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265264 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WLoops), inferInstance, ⟨factHBQ5YAKOZEYG, factESHON6W2CQLF, factXZW7ZNLJUYWK⟩, realises41⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WLoops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WLoops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factHBQ5YAKOZEYG), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factESHON6W2CQLF), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factXZW7ZNLJUYWK)⟩, Core.mk_realises 265264 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factUVU32R56TU7E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factJTJZTCKWZN6M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factOISZRTENXTEZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5W6UXX75C7GP)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWGEJKNJBIZLB)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factZIIDIXZC2MF6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factOAWHES56WPWC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factRE3GBXK7DWUL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factXU63DU3U4VCR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factFV42JAJBIXKX)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factWF5JMNGFHVRR)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factJMQNXVTQESSM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factOQ53AFIDN22X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factXIQY2S7OZ2GA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factFYPVMHWBLGAU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factJPJRIY6QKQGH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factW2GJDPRWEFI4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact27OA3LI4G4OO)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factANQW37QCFJ7W))⟩
-- 0111101001110000000: three-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(ContractibleSpace TopologyByExample.Wild.PThree)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PThree)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PThree)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PThree) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PThree) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PThree)) ∧ (¬(Subsingleton TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PThree)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PThree)) := ⟨factDIFMGJI7YNG3, factJVS5E5O76NWP, fact4FCSD373EGHQ, fact3HRVOJ4AXVHM, fact3KB5FLOL6JLG, factIWAQYBPHIGH2, factPQPEJSDIL5W2, factKBQPHG7ISNUJ, factRGC4OEEGMB5C, factBGA6PT4QRH4V, factRK5PWSPLAUZD, factRST4LWN2N3N5, factX4FRLQRRYR2X, fact2Z3SRRT2USYE, fact5OU3PWOLIZWI, factUVUSZVP5FHUX, factIC4HHJWIOWRU, factCY6EGQ7INKY2, fact7HPADOH62Y46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (TopologyByExample.Wild.PThree) = (fun i ↦ (3678 : Nat).testBit i.val) :=
  Core.mk_realises 3678 (dec_false factDIFMGJI7YNG3) (dec_true factJVS5E5O76NWP) (dec_true fact4FCSD373EGHQ) (dec_true fact3HRVOJ4AXVHM) (dec_true fact3KB5FLOL6JLG) (dec_false factIWAQYBPHIGH2) (dec_true factPQPEJSDIL5W2) (dec_false factKBQPHG7ISNUJ) (dec_false factRGC4OEEGMB5C) (dec_true factBGA6PT4QRH4V) (dec_true factRK5PWSPLAUZD) (dec_true factRST4LWN2N3N5) (dec_false factX4FRLQRRYR2X) (dec_false fact2Z3SRRT2USYE) (dec_false fact5OU3PWOLIZWI) (dec_false factUVUSZVP5FHUX) (dec_false factIC4HHJWIOWRU) (dec_false factCY6EGQ7INKY2) (dec_false fact7HPADOH62Y46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3678 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PThree), inferInstance, ⟨factDVCYWVEOT4QK, factTPEH2MJMZ6XD, factEEDGJTAD5HCW⟩, realises57⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PThree)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PThree), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factDVCYWVEOT4QK), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factTPEH2MJMZ6XD), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factEEDGJTAD5HCW)⟩, Core.mk_realises 3678 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factDIFMGJI7YNG3)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factJVS5E5O76NWP)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4FCSD373EGHQ)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3HRVOJ4AXVHM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3KB5FLOL6JLG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factIWAQYBPHIGH2)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factPQPEJSDIL5W2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factKBQPHG7ISNUJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factRGC4OEEGMB5C)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factBGA6PT4QRH4V)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factRK5PWSPLAUZD)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factRST4LWN2N3N5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factX4FRLQRRYR2X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact2Z3SRRT2USYE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact5OU3PWOLIZWI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factUVUSZVP5FHUX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factIC4HHJWIOWRU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factCY6EGQ7INKY2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact7HPADOH62Y46))⟩
-- 0011000000000001010: sphere-cross-rp2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane))) := ⟨factGJH7CBGXL3FZ, fact4Z7F3DKU5I44, fact4VWYVGXS3NY2, factPPELUNDKFDJI, factMR3JV6MUPJO4, fact5GLFCXCE4DCZ, fact2ON3WI3ASGJJ, factDJIQLBFSAMGC, fact26TV2CRYGA5F, factAIX6E2YDOCZH, factSNVZN3YSRZFQ, factGBUPCCSIJC4P, factYZYDBVCU3BX6, factORIEVKPUS2UN, factVENEX7MGYIFJ, factPWJZJTEWS3U4, factRTMWF7UJ6JUG, factOUNKJMJB3JZV, factTDYEIH77BVAF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) = (fun i ↦ (163852 : Nat).testBit i.val) :=
  Core.mk_realises 163852 (dec_false factGJH7CBGXL3FZ) (dec_false fact4Z7F3DKU5I44) (dec_true fact4VWYVGXS3NY2) (dec_true factPPELUNDKFDJI) (dec_false factMR3JV6MUPJO4) (dec_false fact5GLFCXCE4DCZ) (dec_false fact2ON3WI3ASGJJ) (dec_false factDJIQLBFSAMGC) (dec_false fact26TV2CRYGA5F) (dec_false factAIX6E2YDOCZH) (dec_false factSNVZN3YSRZFQ) (dec_false factGBUPCCSIJC4P) (dec_false factYZYDBVCU3BX6) (dec_false factORIEVKPUS2UN) (dec_false factVENEX7MGYIFJ) (dec_true factPWJZJTEWS3U4) (dec_false factRTMWF7UJ6JUG) (dec_true factOUNKJMJB3JZV) (dec_false factTDYEIH77BVAF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163852 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane), inferInstance, ⟨factL2HLAXHWAZ7I, factOIL3V7BUH3KS, factBR3PBAWH2HZP⟩, realises73⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factL2HLAXHWAZ7I), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOIL3V7BUH3KS), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factBR3PBAWH2HZP)⟩, Core.mk_realises 163852 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factGJH7CBGXL3FZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact4Z7F3DKU5I44)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4VWYVGXS3NY2)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factPPELUNDKFDJI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMR3JV6MUPJO4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact5GLFCXCE4DCZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact2ON3WI3ASGJJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factDJIQLBFSAMGC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact26TV2CRYGA5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factAIX6E2YDOCZH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factSNVZN3YSRZFQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factGBUPCCSIJC4P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factYZYDBVCU3BX6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factORIEVKPUS2UN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factVENEX7MGYIFJ)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factPWJZJTEWS3U4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factRTMWF7UJ6JUG)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factOUNKJMJB3JZV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factTDYEIH77BVAF))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
