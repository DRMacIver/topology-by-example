/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Slices.PolishSpaces.WitnessShared01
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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev spQDW7MXUOSWFY := (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))
private noncomputable abbrev spOGOLYBAPNRE7 := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spYLNKKPRVRWIV := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev spNL7LPKQQEWJ2 := (TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spR47Q5LINU3GZ := ((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spU4HVT2L2OTCD := (TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)
private noncomputable abbrev spF5HYR24GHICP := (TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)
private noncomputable abbrev sp4N26NNVMRJFT := (ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spMKRSEJ4OTNJ7 := (ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spAGRCBGNGXYFY := (ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spJAWVIF7BRU6J := (ℕ) × (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev spPB23TQ2EVLQS := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev spZHPNA47VXL7X := (TopologyByExample.CompactCubes) ⊕ (ℕ)
private noncomputable abbrev sp3XWW4XQB7LJA := (ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)
private noncomputable abbrev spZGCL443FUE7F := (ℕ → Bool) ⊕ (OnePoint (ℕ))
private noncomputable abbrev spHJKCU3GEZNAR := (ℕ) ⊕ (ℕ → unitInterval)
private theorem factNYZON3D6CZEG : PreconnectedSpace (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSJLG26TS5YOE Shared01.factVRBLL2DX3FKH (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h5 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h7 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBAT5KXUJWGJF : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h6 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h6
  have h8 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  let : Nonempty TopologyByExample.RationalTangentDisc := h8
  have h4 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h10 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h10
private theorem factOZ6ZI2T3B26X : ¬(TopologyByExample.PathPreconnectedSpace (spOGOLYBAPNRE7)) :=
  have _h9 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h11 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6BABSPGCRHWY («conditional_rule.product-path-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXG7YHY5J2R7G : ¬(LocallyConnectedSpace (spOGOLYBAPNRE7)) :=
  have _h14 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h15 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factB5MH4FFS4CP4 («conditional_rule.product-locally-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMFOZ6L523HOX : ¬(TopologyByExample.BiconnectedSpace (spOGOLYBAPNRE7)) :=
  have _h18 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h19 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factGVDG54M2HSBO («conditional_rule.product-biconnected-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKMBARKTRPREI : ¬(TopologyByExample.HasDispersionPoint (spOGOLYBAPNRE7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact3S6JZTEVQ45Y («conditional_rule.product-has-dispersion-point-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJSGNCWRINZK5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spOGOLYBAPNRE7)) :=
  have _h24 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h25 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factILCBUHKY26W5 («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTIMOTDA2O3NB : ¬(TotallyDisconnectedSpace (spOGOLYBAPNRE7)) :=
  have _h28 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h29 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4PWAS33EEYIX («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factE7UQ45TFLYY3 : ¬(TotallySeparatedSpace (spOGOLYBAPNRE7)) :=
  have _h32 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h33 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factA3KCLEELXOGX («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factK75JCOAIGONK : ¬(ZeroDimensionalSpace (spOGOLYBAPNRE7)) :=
  have _h36 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h37 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDK4KPX7NILBM («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factA3M3VKMECQ5I : ¬(TopologyByExample.ScatteredSpace (spOGOLYBAPNRE7)) :=
  have _h40 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h41 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVKMTDPX37K2W («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDPBY5C4E6UAN : ¬(DiscreteTopology (spOGOLYBAPNRE7)) :=
  have _h44 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicFMFBO3QBI4TO _ _ Shared01.factKOYWHMN6GSDX («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSBGKJEBWAWEO : ¬(TopologyByExample.PunctiformSpace (spOGOLYBAPNRE7)) :=
  have _h47 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h48 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factRCKFLFLUHYJY («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6V5I6SPMYNQC : ¬(TopologyByExample.HasCountableDispersionSet (spOGOLYBAPNRE7)) :=
  have _h51 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h52 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSBHXNWAZXRRZ («conditional_rule.product-has-countable-dispersion-set-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factH4JABOVAOKKW : ¬(ContractibleSpace (spOGOLYBAPNRE7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYALDKNKP4U2Y («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLYGMK3PWYWWF : ¬(TopologyByExample.FixedPointProperty (spOGOLYBAPNRE7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factPBVP5XFRIUH6 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factST65VGJ6G4TV : ¬(CompactSpace (spOGOLYBAPNRE7)) :=
  have _h59 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h60 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTMA5YXBVYUJZ («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJ4ISEB54P2HI : ¬(LocallyCompactSpace (spOGOLYBAPNRE7)) :=
  have _h63 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h64 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factEIJ2DJ74UAWH («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQ4VSFVUYOORG : SigmaCompactSpace (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact5WNBKGRVZXCZ Shared01.factRCZ5SPYXZ3A3 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOSS3ZZEIAANL : ¬(TopologyByExample.NowhereLocallyCompactSpace (spOGOLYBAPNRE7)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factFVXMEBFS2ICB Shared01.factJX6DY3I26D3G («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBSUI4PAUQOS3 : ¬(TopologyByExample.HasIsolatedPoint (spOGOLYBAPNRE7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2FC6XN6EVXY («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPBVZ2E6EODUZ : ¬(WeaklyLocallyCompactSpace (spOGOLYBAPNRE7)) :=
  have _h74 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h75 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXVWYKYBW2HVL («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYEMSLY5HRB7W : ¬(TopologyByExample.HomogeneousSpace (spOGOLYBAPNRE7)) :=
  propLogicNBUBIG26CRZ5 _ _ _ factPBVZ2E6EODUZ factOSS3ZZEIAANL (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spOGOLYBAPNRE7)) (h2 := h2))
private theorem fact7NGI7OYTBQK5 : ¬(TopologyByExample.BihomogeneousSpace (spOGOLYBAPNRE7)) :=
  propLogicHSOW4744KAQM _ _ factYEMSLY5HRB7W (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spOGOLYBAPNRE7)))
private theorem factZIYNR3N5F64S : SecondCountableTopology (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIYIDMNLJPXLY Shared01.fact2MRZEV6WOUVR (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5TWHQ6UISEP7 : T2Space (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSG6OVWARWEIJ Shared01.factSV5XQVAVPYCR (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBLQCPHZRR2FA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spOGOLYBAPNRE7)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factQ4VSFVUYOORG factZIYNR3N5F64S fact5TWHQ6UISEP7 factJ4ISEB54P2HI (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spOGOLYBAPNRE7)))
private theorem factSU75WSX3V523 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOGOLYBAPNRE7)) :=
  propLogicHSOW4744KAQM _ _ fact7NGI7OYTBQK5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spOGOLYBAPNRE7)))
private theorem factPM65MIFF2G3W : ¬(TopologyByExample.RigidSpace (spOGOLYBAPNRE7)) :=
  have _h89 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h90 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKJM6VXANJZGI («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4ZSDCJVLELA4 : ¬(∃ o : LinearOrder (spOGOLYBAPNRE7), @OrderTopology (spOGOLYBAPNRE7) _ o.toPreorder) :=
  have _h93 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h94 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factPI2Q42V52REO Shared01.factTSXWCPEO3XPI («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTRPAPDWXV3BW : ¬(TopologyByExample.EmbeddableInRealLine (spOGOLYBAPNRE7)) :=
  have _h97 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h98 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact36IBAYFO5PIT («conditional_rule.product-embeddable-in-real-line-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVAY6FUERIDTN : ¬(TopologyByExample.DimAtMostOneSpace (spOGOLYBAPNRE7)) :=
  have _h101 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h102 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factNW5OFE5Z7ZJJ («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSIONNS3ZPZS5 : ¬(TopologyByExample.FiniteDimensionalSpace (spOGOLYBAPNRE7)) :=
  have _h105 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h106 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIN2RS5PTNDN7 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5RGZ3RLXIUXU : ¬(TopologyByExample.CountableDimensionalSpace (spOGOLYBAPNRE7)) :=
  have _h109 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h110 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factHPGBIBNDS6MO («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOELMKQ7Y42HC : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spOGOLYBAPNRE7)) :=
  have _h113 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h114 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSWZU4OHN2FJX («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact37TFLK6JE7GW : TopologicalSpace.IsCompletelyMetrizableSpace (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIIKCK2F3BDKF Shared01.fact5GTO63DFULGW (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZUHVCFD5VWH2 : TopologicalSpace.SeparableSpace (spOGOLYBAPNRE7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact6DTYSPBH7H5Q Shared01.factJCCGHPON2GYX (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h122 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h122
  have h121 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h122
    exact (inferInstance))
  exact h121
private theorem factNJKODUCXNX2A : ¬(PreconnectedSpace (spHJKCU3GEZNAR)) :=
  have _h123 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h124 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact4XUVXKUIWUQ6 : ¬(TopologyByExample.PathPreconnectedSpace (spHJKCU3GEZNAR)) :=
  have _h127 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h128 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factGZZGFEH5BXU3 : LocallyConnectedSpace (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact276S4DMEXZMQ Shared01.factNQDZCFWX5QJK («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factURAUQAARSXN4 : ¬(TopologyByExample.BiconnectedSpace (spHJKCU3GEZNAR)) :=
  propLogicHSOW4744KAQM _ _ factNJKODUCXNX2A (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spHJKCU3GEZNAR)))
private theorem factQUKCKKKPTWPY : ¬(TopologyByExample.HasCountableDispersionSet (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTJBMSXPZJS33 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factRHKR6CZ53ANR : ¬(TopologyByExample.HasDispersionPoint (spHJKCU3GEZNAR)) :=
  propLogicBTI3WTX5LYSO _ _ factQUKCKKKPTWPY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spHJKCU3GEZNAR)))
private theorem factE5KYSXMEREKY : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3RVZ2P4MIDJ («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factIL7SNSO6LIRN : ¬(TotallyDisconnectedSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact3XQP7UZCAJAZ : ¬(TotallySeparatedSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQI3NFMB45YZB («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact7JVTKRJPOBPN : ¬(ZeroDimensionalSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA4WW5HVOKBN («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factN3RC3EZVQYHZ : ¬(TopologyByExample.ScatteredSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ36ZVPYVQGZI («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factROPGULY3KLCC : ¬(DiscreteTopology (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYWXVSCYXAMHD («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factPN25G62SL2C2 : ¬(TopologyByExample.PunctiformSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7PKZBPFNEF5 («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factXKVVQ6GS2I7A : ¬(ContractibleSpace (spHJKCU3GEZNAR)) :=
  propLogicHSOW4744KAQM _ _ fact4XUVXKUIWUQ6 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spHJKCU3GEZNAR)))
private theorem factWGK333D4NFQW : ¬(TopologyByExample.FixedPointProperty (spHJKCU3GEZNAR)) :=
  propLogicBTI3WTX5LYSO _ _ factNJKODUCXNX2A (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spHJKCU3GEZNAR)))
private theorem factT2H5OOOC4LFS : ¬(CompactSpace (spHJKCU3GEZNAR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factYENYZ4MUCE4Q : LocallyCompactSpace (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factD6VHW4RVWGLK Shared01.factARPEQTBSRJEB («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact3LEXTWEDVGFK : SigmaCompactSpace (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEID3ZHK6EUD Shared01.factYRAJRO6SDM3F («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact5VPCFPGIMHFS : ¬(TopologyByExample.NowhereLocallyCompactSpace (spHJKCU3GEZNAR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factBGXXPKPF7747 : TopologyByExample.HasIsolatedPoint (spHJKCU3GEZNAR) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factZT4X3XJ4U45N : ¬(TopologyByExample.HomogeneousSpace (spHJKCU3GEZNAR)) :=
  have _h167 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h168 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.fact2KPDKFJQFP3S («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factKWSATIZ4FUQE : ¬(TopologyByExample.BihomogeneousSpace (spHJKCU3GEZNAR)) :=
  propLogicHSOW4744KAQM _ _ factZT4X3XJ4U45N (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHJKCU3GEZNAR)))
private theorem factE46KLFGADAB5 : TopologyByExample.CountableDenseHomogeneousSpace (spHJKCU3GEZNAR) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact5KWQUD5MS5TH Shared01.factGR4MK4YAUWN7 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factNJPNAP7AZPPM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHJKCU3GEZNAR)) :=
  propLogicHSOW4744KAQM _ _ factKWSATIZ4FUQE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHJKCU3GEZNAR)))
private theorem factXUVN376PKKBM : ¬(TopologyByExample.RigidSpace (spHJKCU3GEZNAR)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factXEPDQXVKRMNE : SecondCountableTopology (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQKYQHGSQS6WJ Shared01.factS5GX4FV7JWLI («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem fact4GDJ4UFMG24V : ¬(TopologyByExample.EmbeddableInRealLine (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RKWKV5355FK («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDFS5QPIGL4NE : ¬(∃ o : LinearOrder (spHJKCU3GEZNAR), @OrderTopology (spHJKCU3GEZNAR) _ o.toPreorder) := by
  have h183 : (SecondCountableTopology (spHJKCU3GEZNAR)) → (∃ o : LinearOrder (spHJKCU3GEZNAR), @OrderTopology (spHJKCU3GEZNAR) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spHJKCU3GEZNAR)) := by
    clear * -
    let X : Type _ := spHJKCU3GEZNAR
    intro h1 h2
    let : SecondCountableTopology (spHJKCU3GEZNAR) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spHJKCU3GEZNAR))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spHJKCU3GEZNAR))
  have h178 : ¬(∃ o : LinearOrder (spHJKCU3GEZNAR), @OrderTopology (spHJKCU3GEZNAR) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spHJKCU3GEZNAR)) (∃ o : LinearOrder (spHJKCU3GEZNAR), @OrderTopology (spHJKCU3GEZNAR) _ o.toPreorder) (SecondCountableTopology (spHJKCU3GEZNAR)) factXEPDQXVKRMNE fact4GDJ4UFMG24V h183
  exact h178
private theorem fact7PULGFGGOGHY : ¬(TopologyByExample.DimAtMostOneSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIYGJA6MDKTFW («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factZOJFW7VQ6LOI : ¬(TopologyByExample.FiniteDimensionalSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF3W4W6S3WKGI («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factPGP23C3SMHSE : ¬(TopologyByExample.CountableDimensionalSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO2N2KQGDDZQF («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factDOT4DXWB2LVA : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spHJKCU3GEZNAR)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJLYLL7HX5NB5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factMRTDWZORKK4S : TopologicalSpace.IsCompletelyMetrizableSpace (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYT723KE6FN7 Shared01.factOZOYN7CDL3EK («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
private theorem factRCNLRYHAVML3 : TopologicalSpace.SeparableSpace (spHJKCU3GEZNAR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factJXJGZP5NLAMX («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTU6VUFOSIE7D : Nonempty TopologyByExample.CompactCubes := by
  have h197 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h197
private theorem factTGR34K6URFSU : ¬(PreconnectedSpace (spZHPNA47VXL7X)) :=
  have _h198 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h199 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factS2PQBRVNZQ3N : ¬(TopologyByExample.PathPreconnectedSpace (spZHPNA47VXL7X)) :=
  have _h202 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h203 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factZ7VZOMGFV3XE : ¬(LocallyConnectedSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact65CYMTC5HQS6 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factNDNCJTDMC55L : ¬(TopologyByExample.BiconnectedSpace (spZHPNA47VXL7X)) :=
  propLogicHSOW4744KAQM _ _ factTGR34K6URFSU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spZHPNA47VXL7X)))
private theorem fact4EPUFGX3QVRR : ¬(TopologyByExample.HasCountableDispersionSet (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEUD64BZTMS5R («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factAKX24RFG422J : ¬(TopologyByExample.HasDispersionPoint (spZHPNA47VXL7X)) :=
  propLogicBTI3WTX5LYSO _ _ fact4EPUFGX3QVRR (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spZHPNA47VXL7X)))
private theorem fact4EUBF7RS32RW : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factN346WXLYRYZG («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact5KQBA4CF5BYJ : ¬(TotallyDisconnectedSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUVBDUXRH3ZXR («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factYUETFQZYR7TW : ¬(TotallySeparatedSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBJVEXTMOLXU3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factDFUQJD7EXMBG : ¬(ZeroDimensionalSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEIUP33AT2JFL («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factJK5SWCSWNQXX : ¬(TopologyByExample.ScatteredSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBZI4FXRW4LW6 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factFZKAGNFXUXJS : ¬(DiscreteTopology (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factA67Z4XPBTSIL («conditional_rule.sum-discrete» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact4V56BRHPBRWC : ¬(TopologyByExample.PunctiformSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4LHF5CT2445M («conditional_rule.sum-punctiform» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factY5FP3XXDCRG3 : ¬(ContractibleSpace (spZHPNA47VXL7X)) :=
  propLogicHSOW4744KAQM _ _ factS2PQBRVNZQ3N (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spZHPNA47VXL7X)))
private theorem factH4Q6V3ZIIBT6 : ¬(TopologyByExample.FixedPointProperty (spZHPNA47VXL7X)) :=
  propLogicBTI3WTX5LYSO _ _ factTGR34K6URFSU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spZHPNA47VXL7X)))
private theorem fact6O57ZHGMOH65 : ¬(CompactSpace (spZHPNA47VXL7X)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factSH7BSIT2VUHV : LocallyCompactSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factC5ZXWJW27FAS Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact6BOZQMV6UMZK : SigmaCompactSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact5JU2GMBWFFNW Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factKI5XHT5XESAD : ¬(TopologyByExample.NowhereLocallyCompactSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact734EQTAX3J3O («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factRYZ3F76QJY3B : TopologyByExample.HasIsolatedPoint (spZHPNA47VXL7X) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact755C3NLONOID : ¬(TopologyByExample.HomogeneousSpace (spZHPNA47VXL7X)) :=
  have _h242 : Nonempty TopologyByExample.CompactCubes := conditionTU6VUFOSIE7D
  have _h243 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicTFPEMK7M3Q2Y _ _ _ Shared01.fact65CYMTC5HQS6 Shared01.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact4OF7WVN2JJR7 : ¬(TopologyByExample.BihomogeneousSpace (spZHPNA47VXL7X)) :=
  propLogicHSOW4744KAQM _ _ fact755C3NLONOID (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZHPNA47VXL7X)))
private theorem factPPWECLQIIDUV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZHPNA47VXL7X)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared01.fact4ZYBHEO5WNRB Shared01.factDA5EWWZ2Q4L7 Shared01.factRZ7IEOGQSINB Shared01.factRSWT63ZE73VV Shared01.factDZFZIHQ4LPVN («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factLX4GKDENT5UW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZHPNA47VXL7X)) :=
  propLogicHSOW4744KAQM _ _ fact4OF7WVN2JJR7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZHPNA47VXL7X)))
private theorem fact4FRG4DBIKHK4 : ¬(TopologyByExample.RigidSpace (spZHPNA47VXL7X)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIRV2KEY44AOZ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact46XCPP2QVPJ6 : SecondCountableTopology (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factC4HFFYA3SET3 Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factSYZJMWZ4IR3O : ¬(TopologyByExample.EmbeddableInRealLine (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLIIWFY3TOXAQ («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP3IYPPH3H4O5 : ¬(∃ o : LinearOrder (spZHPNA47VXL7X), @OrderTopology (spZHPNA47VXL7X) _ o.toPreorder) := by
  have h258 : (SecondCountableTopology (spZHPNA47VXL7X)) → (∃ o : LinearOrder (spZHPNA47VXL7X), @OrderTopology (spZHPNA47VXL7X) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spZHPNA47VXL7X)) := by
    clear * -
    let X : Type _ := spZHPNA47VXL7X
    intro h1 h2
    let : SecondCountableTopology (spZHPNA47VXL7X) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spZHPNA47VXL7X))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spZHPNA47VXL7X))
  have h253 : ¬(∃ o : LinearOrder (spZHPNA47VXL7X), @OrderTopology (spZHPNA47VXL7X) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spZHPNA47VXL7X)) (∃ o : LinearOrder (spZHPNA47VXL7X), @OrderTopology (spZHPNA47VXL7X) _ o.toPreorder) (SecondCountableTopology (spZHPNA47VXL7X)) fact46XCPP2QVPJ6 factSYZJMWZ4IR3O h258
  exact h253
private theorem fact7IYXCFNKGQGA : ¬(TopologyByExample.DimAtMostOneSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factT5PGSBOO25PM («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factEKF5XN5NGT4D : ¬(TopologyByExample.FiniteDimensionalSpace (spZHPNA47VXL7X)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLSXSSQPDTHM3 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem fact5VXMU6CYUHUC : TopologyByExample.CountableDimensionalSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGPTAKFMAMJB3 Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factJKOCW5TJQAC3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSUOTT6NUVB2T Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factKGFS3KEBWZXW : TopologicalSpace.IsCompletelyMetrizableSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNBQMXDLUH76T Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factXOHR25S4MAA7 : TopologicalSpace.SeparableSpace (spZHPNA47VXL7X) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4ZYBHEO5WNRB Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactCubes)) (Y := (ℕ)))
private theorem factJED5EZTUQUIC : ¬(PreconnectedSpace (spJAWVIF7BRU6J)) :=
  have _h272 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h273 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact6IOQE63HCVW2 : ¬(TopologyByExample.PathPreconnectedSpace (spJAWVIF7BRU6J)) :=
  have _h276 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h277 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factDDYFS2XN7NDM : LocallyConnectedSpace (spJAWVIF7BRU6J) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact276S4DMEXZMQ Shared01.factFNHJBOSI7ZSB (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7MK4YISR2PKB : ¬(TopologyByExample.BiconnectedSpace (spJAWVIF7BRU6J)) :=
  have _h282 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h283 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ Shared01.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factFFO2PXOCOWVR : ¬(TopologyByExample.HasDispersionPoint (spJAWVIF7BRU6J)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2RANAUP4PP3K : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spJAWVIF7BRU6J)) :=
  have _h288 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h289 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTZNJFNT7F7TV («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3TMIYYKUJ7RM : ¬(TotallyDisconnectedSpace (spJAWVIF7BRU6J)) :=
  have _h292 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h293 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ Shared01.factECCVJXVBOJER («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factE3NAF4QF2HOT : ¬(TotallySeparatedSpace (spJAWVIF7BRU6J)) :=
  have _h296 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h297 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNODZFUVFPAAS («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factGN2B4RXJXZUN : ¬(ZeroDimensionalSpace (spJAWVIF7BRU6J)) :=
  have _h300 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h301 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRJ7DZ2GFN7CZ («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factBLFB3XH73MYO : ¬(TopologyByExample.ScatteredSpace (spJAWVIF7BRU6J)) :=
  have _h304 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h305 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHPVLAIN35LIB («conditional_rule.product-scattered» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2R72DXUVRXHM : ¬(DiscreteTopology (spJAWVIF7BRU6J)) :=
  have _h308 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMFBO3QBI4TO _ _ Shared01.factSYKP65UA33FC («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factACGLR5FGI5UM : ¬(TopologyByExample.PunctiformSpace (spJAWVIF7BRU6J)) :=
  have _h311 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h312 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact3OKXSJJBENZ3 («conditional_rule.product-punctiform-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPOEEKF25XIMX : ¬(TopologyByExample.HasCountableDispersionSet (spJAWVIF7BRU6J)) :=
  have _h315 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h316 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factMVTGDX4P5YN5 («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factG2OCFORHKI3N : ¬(ContractibleSpace (spJAWVIF7BRU6J)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4LFCQEDUHDVY («conditional_rule.product-contractible» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factOK3AD5FHGRUG : ¬(TopologyByExample.FixedPointProperty (spJAWVIF7BRU6J)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2MZFPP5R2CP4 : ¬(CompactSpace (spJAWVIF7BRU6J)) :=
  have _h323 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h324 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factJBGKRUFLDLMF : ¬(LocallyCompactSpace (spJAWVIF7BRU6J)) :=
  have _h327 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h328 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factMX3ZUIDF2KM2 («conditional_rule.product-locally-compact-factors» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factB55JSEUNCBQ4 : SigmaCompactSpace (spJAWVIF7BRU6J) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factSEID3ZHK6EUD Shared01.factHNUYFAOXK2NX (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factYHNFPHAYY2FO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spJAWVIF7BRU6J)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factDT647Q4HHE2V Shared01.factBDMEZ25ALTAI («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factTLCV6X4VGXGQ : ¬(TopologyByExample.HasIsolatedPoint (spJAWVIF7BRU6J)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFWZMXDXEEJ67 («conditional_rule.product-has-isolated-point» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factHBFICYZEN6TA : ¬(TopologyByExample.HomogeneousSpace (spJAWVIF7BRU6J)) :=
  have _h337 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h338 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.fact526JNMM4QRA7 Shared01.factPW6IGKTGWC7X («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37U46HS5RMSE : ¬(TopologyByExample.BihomogeneousSpace (spJAWVIF7BRU6J)) :=
  propLogicHSOW4744KAQM _ _ factHBFICYZEN6TA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJAWVIF7BRU6J)))
private theorem factC276AYX7HAGH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJAWVIF7BRU6J)) :=
  have _h343 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h344 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factUVHLNSEAZAAW Shared01.factDA5EWWZ2Q4L7 Shared01.fact526JNMM4QRA7 Shared01.factBO3QIG6P7HFA Shared01.factPW6IGKTGWC7X («conditional_rule.product-td-connected-symmetry» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factTWYYIT5BJPGU : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJAWVIF7BRU6J)) :=
  propLogicHSOW4744KAQM _ _ fact37U46HS5RMSE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJAWVIF7BRU6J)))
private theorem factUYNHH6KNDD4U : ¬(TopologyByExample.RigidSpace (spJAWVIF7BRU6J)) :=
  have _h349 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h350 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicAQEP42RROULG _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLMOU76QSLTTU : ¬(∃ o : LinearOrder (spJAWVIF7BRU6J), @OrderTopology (spJAWVIF7BRU6J) _ o.toPreorder) := by
  have h353 : (LocallyConnectedSpace (spJAWVIF7BRU6J)) → (∃ o : LinearOrder (spJAWVIF7BRU6J), @OrderTopology (spJAWVIF7BRU6J) _ o.toPreorder) → (LocallyCompactSpace (spJAWVIF7BRU6J)) := by
    clear * -
    let X : Type _ := spJAWVIF7BRU6J
    intro h1 h2
    let : LocallyConnectedSpace (spJAWVIF7BRU6J) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spJAWVIF7BRU6J))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spJAWVIF7BRU6J))
  have h352 : ¬(∃ o : LinearOrder (spJAWVIF7BRU6J), @OrderTopology (spJAWVIF7BRU6J) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spJAWVIF7BRU6J), @OrderTopology (spJAWVIF7BRU6J) _ o.toPreorder) (LocallyCompactSpace (spJAWVIF7BRU6J)) (LocallyConnectedSpace (spJAWVIF7BRU6J)) factDDYFS2XN7NDM factJBGKRUFLDLMF h353
  exact h352
private theorem factAYPD5JJXYGY4 : ¬(TopologyByExample.EmbeddableInRealLine (spJAWVIF7BRU6J)) :=
  have _h355 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h356 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factKCFVGGSSRM6R («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factK4SDZLQ4IXEJ : ¬(TopologyByExample.DimAtMostOneSpace (spJAWVIF7BRU6J)) :=
  have _h359 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h360 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factPSJR4VSVAZUK («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factDL5222B5EHVJ : TopologyByExample.FiniteDimensionalSpace (spJAWVIF7BRU6J) :=
  propLogicLLY5JY722KXE _ _ _ _ _ _ _ _ Shared01.factRSWT63ZE73VV Shared01.factKBQPFHEY4ND3 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factGGCKIEE45AZC : TopologyByExample.CountableDimensionalSpace (spJAWVIF7BRU6J) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVHFYU5U3RL45 Shared01.factDZPNGJMGLCH4 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factF4IKFQ4ARMEX : NormalSpace (spJAWVIF7BRU6J) :=
  have _h368 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic4OFN7ABRPNTA _ _ _ Shared01.factRSWT63ZE73VV Shared01.factNPXO3UYJA725 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factHMIUVW6RTL56 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spJAWVIF7BRU6J) :=
  propLogicIRMZMUXRMMDI _ _ _ factF4IKFQ4ARMEX factDL5222B5EHVJ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spJAWVIF7BRU6J)))
private theorem factF3FXSBXOBLMC : TopologicalSpace.IsCompletelyMetrizableSpace (spJAWVIF7BRU6J) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factAYT723KE6FN7 Shared01.factZMDOVVQSZ3CC (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXO6MLRXK5JIX : TopologicalSpace.SeparableSpace (spJAWVIF7BRU6J) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factRTCWSLZF2LIL (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h377 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h379 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6WZYUDNYYCQ : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h378 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h378
  have h380 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h380
  have h376 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h376
private theorem factS22E3NVUN4IH : ¬(PreconnectedSpace (sp3XWW4XQB7LJA)) :=
  have _h381 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h382 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factFA6PYV7PUMO6 : ¬(TopologyByExample.PathPreconnectedSpace (sp3XWW4XQB7LJA)) :=
  have _h385 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h386 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factXI2HWIGZN7TN : LocallyConnectedSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFHN3CDRPTJZK Shared01.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factREEQHVQHBYCD : ¬(TopologyByExample.BiconnectedSpace (sp3XWW4XQB7LJA)) :=
  propLogicHSOW4744KAQM _ _ factS22E3NVUN4IH (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3XWW4XQB7LJA)))
private theorem factWOZWE6FS5GJD : ¬(TopologyByExample.HasCountableDispersionSet (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFRJUPCPJ5W6H («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factJ3RVX6ISYG4J : ¬(TopologyByExample.HasDispersionPoint (sp3XWW4XQB7LJA)) :=
  propLogicBTI3WTX5LYSO _ _ factWOZWE6FS5GJD (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp3XWW4XQB7LJA)))
private theorem factXWWJO7ZUKHKB : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6237Z7RIMEI4 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factZNYOUU4Q3WV5 : ¬(TotallyDisconnectedSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMFI7EYF5QNHL («conditional_rule.sum-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factXFZSGBZ4CPFW : ¬(TotallySeparatedSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3PVJUQYFOYMV («conditional_rule.sum-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factYUMBYRGD4MV5 : ¬(ZeroDimensionalSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJNKXW2JR2CG2 («conditional_rule.sum-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factYL5KMJQ2THTE : ¬(TopologyByExample.ScatteredSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5DSY75OGUMQI («conditional_rule.sum-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factHWKIWIQMGTWX : ¬(DiscreteTopology (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2UYMN22H6UAM («conditional_rule.sum-discrete» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factKCRYANELGOIY : ¬(TopologyByExample.PunctiformSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM5KXAVTS3CTT («conditional_rule.sum-punctiform» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factHBQ7ZZLBLPD4 : ¬(ContractibleSpace (sp3XWW4XQB7LJA)) :=
  propLogicHSOW4744KAQM _ _ factFA6PYV7PUMO6 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp3XWW4XQB7LJA)))
private theorem factXXJMTJH7W2ER : ¬(TopologyByExample.FixedPointProperty (sp3XWW4XQB7LJA)) :=
  propLogicBTI3WTX5LYSO _ _ factS22E3NVUN4IH (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp3XWW4XQB7LJA)))
private theorem factIGVPEESDBHMZ : ¬(CompactSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7ANHAKZLXEJW («conditional_rule.sum-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factXUJ4L2JDB4ZD : LocallyCompactSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUZHZXO3WGRBC Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact245O3CZOUZPQ : SigmaCompactSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEWZBWKZMF7NO Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factRKBVDBDEGRBM : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLG6D4WBLN4CU («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factXZPIHG5M3MLT : TopologyByExample.HasIsolatedPoint (sp3XWW4XQB7LJA) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factD2CVAAUHFENA : ¬(TopologyByExample.HomogeneousSpace (sp3XWW4XQB7LJA)) :=
  have _h425 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h426 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared01.factMFI7EYF5QNHL Shared01.factUVHLNSEAZAAW («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact2ZA6M3VB35TW : ¬(TopologyByExample.BihomogeneousSpace (sp3XWW4XQB7LJA)) :=
  propLogicHSOW4744KAQM _ _ factD2CVAAUHFENA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3XWW4XQB7LJA)))
private theorem factBV7MGZSRKJ63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3XWW4XQB7LJA)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ Shared01.factSIUNK5DWW35B Shared01.factDA5EWWZ2Q4L7 Shared01.fact5P44BXJPEVQJ Shared01.factRSWT63ZE73VV Shared01.factKUSPXSQTAEJK («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factB3U6F7NSSRKD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3XWW4XQB7LJA)) :=
  propLogicHSOW4744KAQM _ _ fact2ZA6M3VB35TW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3XWW4XQB7LJA)))
private theorem factBPHX3E4IFK7K : ¬(TopologyByExample.RigidSpace (sp3XWW4XQB7LJA)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact3LBUU4SROAPM («conditional_rule.sum-not-rigid-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factPENAPPQLGRNX : SecondCountableTopology (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact46OCAPTM34WR Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factCW7YDQT5KZ5C : ¬(TopologyByExample.EmbeddableInRealLine (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSRR2KQOLVLCB («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLKLBMRU6FD6V : ¬(∃ o : LinearOrder (sp3XWW4XQB7LJA), @OrderTopology (sp3XWW4XQB7LJA) _ o.toPreorder) := by
  have h441 : (SecondCountableTopology (sp3XWW4XQB7LJA)) → (∃ o : LinearOrder (sp3XWW4XQB7LJA), @OrderTopology (sp3XWW4XQB7LJA) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (sp3XWW4XQB7LJA)) := by
    clear * -
    let X : Type _ := sp3XWW4XQB7LJA
    intro h1 h2
    let : SecondCountableTopology (sp3XWW4XQB7LJA) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (sp3XWW4XQB7LJA))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (sp3XWW4XQB7LJA))
  have h436 : ¬(∃ o : LinearOrder (sp3XWW4XQB7LJA), @OrderTopology (sp3XWW4XQB7LJA) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (sp3XWW4XQB7LJA)) (∃ o : LinearOrder (sp3XWW4XQB7LJA), @OrderTopology (sp3XWW4XQB7LJA) _ o.toPreorder) (SecondCountableTopology (sp3XWW4XQB7LJA)) factPENAPPQLGRNX factCW7YDQT5KZ5C h441
  exact h436
private theorem factBWP6HA7BYNSE : ¬(TopologyByExample.DimAtMostOneSpace (sp3XWW4XQB7LJA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPJGEVU5VN2KM («conditional_rule.sum-dim-at-most-one» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact4DFPRDZ4SV44 : TopologyByExample.FiniteDimensionalSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY7CCF2MTD7L3 Shared01.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factMVPDF6TWWW3M : TopologyByExample.CountableDimensionalSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factM5XKUJ2DG2XM Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem fact52CL4L6KW3L3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRHIYTDK3RCDQ Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factBYABB2OGSV6B : TopologicalSpace.IsCompletelyMetrizableSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAPXYBEMWEO22 Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
private theorem factHVSTZ4QLDLAL : TopologicalSpace.SeparableSpace (sp3XWW4XQB7LJA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSIUNK5DWW35B Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h456 : Nonempty (ℕ → Bool) := inferInstance
  exact h456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionR64EMQPHMCCL : Nonempty ((ℕ → Bool) × (ℕ)) := by
  have h457 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h457
  have h458 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h458
  have h455 : Nonempty ((ℕ → Bool) × (ℕ)) := inferInstance
  exact h455
private theorem factPANAY3LQ3GJB : ¬(PreconnectedSpace (spR47Q5LINU3GZ)) :=
  have _h459 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h460 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5JNQOGFXSGML : ¬(TopologyByExample.PathPreconnectedSpace (spR47Q5LINU3GZ)) :=
  have _h463 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h464 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUF3XWRS2YNVZ : ¬(LocallyConnectedSpace (spR47Q5LINU3GZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNBY4KUKO3JP4 («conditional_rule.sum-locally-connected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJDAYQ3HPU6GI : ¬(TopologyByExample.BiconnectedSpace (spR47Q5LINU3GZ)) :=
  propLogicHSOW4744KAQM _ _ factPANAY3LQ3GJB (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spR47Q5LINU3GZ)))
private theorem factVY7JQBY6Q4FY : ¬(TopologyByExample.HasCountableDispersionSet (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVEJA4HG7REIJ : ¬(TopologyByExample.HasDispersionPoint (spR47Q5LINU3GZ)) :=
  propLogicBTI3WTX5LYSO _ _ factVY7JQBY6Q4FY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spR47Q5LINU3GZ)))
private theorem factK4UQ2FXOK6PP : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJENTAEOU43NR Shared01.factYH63BDNP45YY (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factMT4XGA6QPSNA : TopologyByExample.TotallyPathDisconnectedSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factK4UQ2FXOK6PP Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVWEAIEY64FKL : ¬(TotallyDisconnectedSpace (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPXOFC74X4GXU : ¬(TotallySeparatedSpace (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJCG2YW3FUNAA : ¬(ZeroDimensionalSpace (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEBXTULIY2L56 : ¬(TopologyByExample.ScatteredSpace (spR47Q5LINU3GZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ7TDSWSLYPSY («conditional_rule.sum-scattered» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBJYVKNP3LR4F : ¬(DiscreteTopology (spR47Q5LINU3GZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCEGEIJM4KEDV («conditional_rule.sum-discrete» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLKWNMNMPAFKK : ¬(TopologyByExample.PunctiformSpace (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYKY7H36RPJHG : ¬(ContractibleSpace (spR47Q5LINU3GZ)) :=
  propLogicHSOW4744KAQM _ _ fact5JNQOGFXSGML (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spR47Q5LINU3GZ)))
private theorem factDL77WKPYGPD5 : ¬(TopologyByExample.FixedPointProperty (spR47Q5LINU3GZ)) :=
  propLogicBTI3WTX5LYSO _ _ factPANAY3LQ3GJB (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spR47Q5LINU3GZ)))
private theorem factKDCFVVORH54M : ¬(CompactSpace (spR47Q5LINU3GZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3G5X7SHKJ2SD («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHTAYXDFLMP7I : LocallyCompactSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factE3LP2B6PM57H Shared01.factWKQE63PPPEZY («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEJHTFYQNUF32 : SigmaCompactSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRLTR7JEXYFPC Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWAZLN2RTRE5M : ¬(TopologyByExample.NowhereLocallyCompactSpace (spR47Q5LINU3GZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMAALP3RX3G2Q («conditional_rule.sum-nowhere-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7E642GCKBAR3 : ¬(TopologyByExample.HasIsolatedPoint (spR47Q5LINU3GZ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factX7RQICGJANWX Shared01.factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h506 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h506
private theorem factPYHPZGKLIH6L : ¬(TopologyByExample.HomogeneousSpace (spR47Q5LINU3GZ)) :=
  have _h505 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h507 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factYMNPQ3AVDKK4 Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factP5M6XFHDDRQ5 : ¬(TopologyByExample.BihomogeneousSpace (spR47Q5LINU3GZ)) :=
  propLogicHSOW4744KAQM _ _ factPYHPZGKLIH6L (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spR47Q5LINU3GZ)))
private theorem factT4Z4TXHAOYZD : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ Shared01.fact5GTO63DFULGW Shared01.factJCCGHPON2GYX Shared01.factVRBLL2DX3FKH Shared01.factWKQE63PPPEZY Shared01.factB5MH4FFS4CP4 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factM5R4CRJIRXBW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spR47Q5LINU3GZ)) :=
  have _h514 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  have _h515 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared01.factCXCBKLNCSJU5 Shared01.factJCCGHPON2GYX Shared01.factYMNPQ3AVDKK4 Shared01.factVRBLL2DX3FKH factT4Z4TXHAOYZD («conditional_rule.sum-td-connected-symmetry» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factANHXCP7YSAJI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spR47Q5LINU3GZ)) :=
  propLogicHSOW4744KAQM _ _ factP5M6XFHDDRQ5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spR47Q5LINU3GZ)))
private theorem factQDZFCH66HEVA : ¬(TopologyByExample.RigidSpace (spR47Q5LINU3GZ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factP2I7J455T5AA («conditional_rule.sum-not-rigid-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYMD44FN77HAD : SecondCountableTopology (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact62JSLGRCZCB7 Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRCOP62PDIRH4 : ¬(TopologyByExample.EmbeddableInRealLine (spR47Q5LINU3GZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW5MRHVKC3KZW : ¬(∃ o : LinearOrder (spR47Q5LINU3GZ), @OrderTopology (spR47Q5LINU3GZ) _ o.toPreorder) := by
  have h526 : (SecondCountableTopology (spR47Q5LINU3GZ)) → (∃ o : LinearOrder (spR47Q5LINU3GZ), @OrderTopology (spR47Q5LINU3GZ) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spR47Q5LINU3GZ)) := by
    clear * -
    let X : Type _ := spR47Q5LINU3GZ
    intro h1 h2
    let : SecondCountableTopology (spR47Q5LINU3GZ) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spR47Q5LINU3GZ))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spR47Q5LINU3GZ))
  have h521 : ¬(∃ o : LinearOrder (spR47Q5LINU3GZ), @OrderTopology (spR47Q5LINU3GZ) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spR47Q5LINU3GZ)) (∃ o : LinearOrder (spR47Q5LINU3GZ), @OrderTopology (spR47Q5LINU3GZ) _ o.toPreorder) (SecondCountableTopology (spR47Q5LINU3GZ)) factYMD44FN77HAD factRCOP62PDIRH4 h526
  exact h521
private theorem factJZHDOMK3KQW5 : TopologyByExample.DimAtMostOneSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2DBZUBWZTTWJ Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factPLPK56MAT467 : TopologyByExample.FiniteDimensionalSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOLUPXXK5LMIY Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7TOHXY4MHJXA : TopologyByExample.CountableDimensionalSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKWLNQWTXZMUU Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRPHZOIPYJKM7 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDOMPOONA24JR Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVOC44YQUFGRO : TopologicalSpace.IsCompletelyMetrizableSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDHIEE6Z24UTN Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMKIJ3B7GPZQF : TopologicalSpace.SeparableSpace (spR47Q5LINU3GZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCXCBKLNCSJU5 Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h541 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h541
private theorem factQNAIJZZLIJY6 : ¬(PreconnectedSpace (spAGRCBGNGXYFY)) :=
  have _h540 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h542 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXE43MPX5AIYR : ¬(TopologyByExample.PathPreconnectedSpace (spAGRCBGNGXYFY)) :=
  have _h545 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h546 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6HKJLG66RDWJ : ¬(LocallyConnectedSpace (spAGRCBGNGXYFY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factF7WN3NL2VYTK : ¬(TopologyByExample.BiconnectedSpace (spAGRCBGNGXYFY)) :=
  propLogicHSOW4744KAQM _ _ factQNAIJZZLIJY6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spAGRCBGNGXYFY)))
private theorem factCSLRBPZVFGIY : T1Space (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factV4OTU6PK6WCA : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDHMRKGDYTXMA («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIMSMQFH7Q6KE : ¬(TopologyByExample.HasDispersionPoint (spAGRCBGNGXYFY)) :=
  propLogicNXLAYIACK4BU _ _ _ factCSLRBPZVFGIY factV4OTU6PK6WCA (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spAGRCBGNGXYFY)))
private theorem factMZSVE3WL2GRP : ¬(TotallyDisconnectedSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3RVIWOTOW3R («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5BYUCBXZBWGS : ¬(TotallySeparatedSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factYS3H5AS67NON : ¬(ZeroDimensionalSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJEBD6GUYW6AQ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factPID7LYNDTVTL : ¬(TopologyByExample.ScatteredSpace (spAGRCBGNGXYFY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2VY52GM7QBVC : ¬(DiscreteTopology (spAGRCBGNGXYFY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factZFRPUWNJKY3D : ¬(TopologyByExample.PunctiformSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMD4H4PJVTGBX («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factK6IWXVRMFBXL : TopologyByExample.HasCountableDispersionSet (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factTRULF2ZH6VJU («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDL7B63ILXW32 : ¬(ContractibleSpace (spAGRCBGNGXYFY)) :=
  propLogicHSOW4744KAQM _ _ factXE43MPX5AIYR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spAGRCBGNGXYFY)))
private theorem factYWZOWDREFOWB : ¬(TopologyByExample.FixedPointProperty (spAGRCBGNGXYFY)) :=
  propLogicBTI3WTX5LYSO _ _ factQNAIJZZLIJY6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spAGRCBGNGXYFY)))
private theorem factG2UJHPVH45VR : ¬(CompactSpace (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factEJR6EOO3BTCA : LocallyCompactSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factVYSCROMUNY7X («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVEIHR5JA4Q3K : SigmaCompactSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factE6FUZGPZFESN («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDBV3MHONLAWM : ¬(TopologyByExample.NowhereLocallyCompactSpace (spAGRCBGNGXYFY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6ZK5UQVYNU3M : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ Shared01.factOWQD2UW4V7ER Shared01.factUQ752RRYFBVT Shared01.factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factKFL74I557URU : ¬(TopologyByExample.HasIsolatedPoint (spAGRCBGNGXYFY)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3U4CR55TYHCD fact6ZK5UQVYNU3M («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h590 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h590
private theorem factNJJIXXIDIVAV : ¬(TopologyByExample.HomogeneousSpace (spAGRCBGNGXYFY)) :=
  have _h589 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h591 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factOWQD2UW4V7ER («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3EHGQRDU5SRD : ¬(TopologyByExample.BihomogeneousSpace (spAGRCBGNGXYFY)) :=
  propLogicHSOW4744KAQM _ _ factNJJIXXIDIVAV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spAGRCBGNGXYFY)))
private theorem factWYJC6RTPHNCG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spAGRCBGNGXYFY)) :=
  have _h596 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h597 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.fact3NJMOD33LRSJ Shared01.factY4JKAKQJQ4AV Shared01.factOWQD2UW4V7ER Shared01.factIOEO3TVNVT5J («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factGNWK4RGMSNK5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAGRCBGNGXYFY)) :=
  propLogicHSOW4744KAQM _ _ fact3EHGQRDU5SRD (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spAGRCBGNGXYFY)))
private theorem fact3S5KBBEM77KA : ¬(TopologyByExample.RigidSpace (spAGRCBGNGXYFY)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factSKEAAER4VZTJ : SecondCountableTopology (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factKBFQWTC7Y2IS («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factV2DLHHG7WKMA : ¬(TopologyByExample.EmbeddableInRealLine (spAGRCBGNGXYFY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJUEEDXPLXSWP («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2DAZRJW5V3OK : ¬(∃ o : LinearOrder (spAGRCBGNGXYFY), @OrderTopology (spAGRCBGNGXYFY) _ o.toPreorder) := by
  have h608 : (SecondCountableTopology (spAGRCBGNGXYFY)) → (∃ o : LinearOrder (spAGRCBGNGXYFY), @OrderTopology (spAGRCBGNGXYFY) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spAGRCBGNGXYFY)) := by
    clear * -
    let X : Type _ := spAGRCBGNGXYFY
    intro h1 h2
    let : SecondCountableTopology (spAGRCBGNGXYFY) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spAGRCBGNGXYFY))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spAGRCBGNGXYFY))
  have h603 : ¬(∃ o : LinearOrder (spAGRCBGNGXYFY), @OrderTopology (spAGRCBGNGXYFY) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spAGRCBGNGXYFY)) (∃ o : LinearOrder (spAGRCBGNGXYFY), @OrderTopology (spAGRCBGNGXYFY) _ o.toPreorder) (SecondCountableTopology (spAGRCBGNGXYFY)) factSKEAAER4VZTJ factV2DLHHG7WKMA h608
  exact h603
private theorem factGKLGPNKGWW7G : TopologyByExample.DimAtMostOneSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.fact44LDGT4JP3X7 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factJHJPYATMIXR3 : TopologyByExample.FiniteDimensionalSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factM27MUY4A7XQX («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4EFY35GRTUUJ : TopologyByExample.CountableDimensionalSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factBVOGPWDKN62W («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVYJJVK25T5NS : TopologyByExample.WeaklyInfiniteDimensionalSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factVUJMG3N4YNPN («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factSRPBFZOOUW47 : TopologicalSpace.IsCompletelyMetrizableSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factPVIOK2PCUB2S («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2PO26TEWJXZJ : TopologicalSpace.SeparableSpace (spAGRCBGNGXYFY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.fact3NJMOD33LRSJ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5LRBUO2LCP6Q : ¬(PreconnectedSpace (sp4N26NNVMRJFT)) :=
  have _h622 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h623 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGI7YP5PBQ2SM : ¬(TopologyByExample.PathPreconnectedSpace (sp4N26NNVMRJFT)) :=
  have _h626 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h627 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact4MFVAQXVHWQ6 : ¬(LocallyConnectedSpace (sp4N26NNVMRJFT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKENNKVD3BVZY : ¬(TopologyByExample.BiconnectedSpace (sp4N26NNVMRJFT)) :=
  propLogicHSOW4744KAQM _ _ fact5LRBUO2LCP6Q (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp4N26NNVMRJFT)))
private theorem factGXJVOVCUPX4U : ¬(TopologyByExample.HasCountableDispersionSet (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCXBXVRMD6RJ5 : ¬(TopologyByExample.HasDispersionPoint (sp4N26NNVMRJFT)) :=
  propLogicBTI3WTX5LYSO _ _ factGXJVOVCUPX4U (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp4N26NNVMRJFT)))
private theorem factDDE5UJMVKVFT : TopologyByExample.TotallyPathDisconnectedSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact66CWDZCJANZ7 : ¬(TotallyDisconnectedSpace (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factF43IHOCOTB66 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2CJS2U4WZEC2 : ¬(TotallySeparatedSpace (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIIBV5QUCXVLR («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factM7X6K6HOR2QX : ¬(ZeroDimensionalSpace (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3LYQESNYS4GC («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLAFD6H5U4EPH : ¬(TopologyByExample.ScatteredSpace (sp4N26NNVMRJFT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factL4Y3W6HWRAZA : ¬(DiscreteTopology (sp4N26NNVMRJFT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factT5VC3LL7YLJ7 : ¬(TopologyByExample.PunctiformSpace (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJCLNE5GUYH4O : ¬(ContractibleSpace (sp4N26NNVMRJFT)) :=
  propLogicHSOW4744KAQM _ _ factGI7YP5PBQ2SM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp4N26NNVMRJFT)))
private theorem factXB4CLPVG3QY5 : ¬(TopologyByExample.FixedPointProperty (sp4N26NNVMRJFT)) :=
  propLogicBTI3WTX5LYSO _ _ fact5LRBUO2LCP6Q (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp4N26NNVMRJFT)))
private theorem factDBYQ66S3TL7F : CompactSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factPI2Q42V52REO («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBVNOCQV66DIX : LocallyCompactSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factWKQE63PPPEZY («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFIUNJPIS26BM : SigmaCompactSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factRCZ5SPYXZ3A3 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factS3ZIJXZPGTOA : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4N26NNVMRJFT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5VCSJTI4YIGZ : ¬(TopologyByExample.HasIsolatedPoint (sp4N26NNVMRJFT)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3U4CR55TYHCD Shared01.factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factRQFJSLPQYCIN : ¬(TopologyByExample.HomogeneousSpace (sp4N26NNVMRJFT)) :=
  have _h666 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h667 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factVRBLL2DX3FKH («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factEJAQKYX247IE : ¬(TopologyByExample.BihomogeneousSpace (sp4N26NNVMRJFT)) :=
  propLogicHSOW4744KAQM _ _ factRQFJSLPQYCIN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4N26NNVMRJFT)))
private theorem factTTNAMTNURTYX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4N26NNVMRJFT)) :=
  have _h672 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h673 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factJCCGHPON2GYX Shared01.factY4JKAKQJQ4AV Shared01.factVRBLL2DX3FKH factT4Z4TXHAOYZD («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factAQOOSXYA5KZI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4N26NNVMRJFT)) :=
  propLogicHSOW4744KAQM _ _ factEJAQKYX247IE (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4N26NNVMRJFT)))
private theorem fact3V4XFFYZZGLJ : ¬(TopologyByExample.RigidSpace (sp4N26NNVMRJFT)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMVG2FOEZMJBO : ¬(∃ o : LinearOrder (sp4N26NNVMRJFT), @OrderTopology (sp4N26NNVMRJFT) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factPI2Q42V52REO Shared01.factTSXWCPEO3XPI («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMWDCYEGMXOLM : ¬(TopologyByExample.EmbeddableInRealLine (sp4N26NNVMRJFT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRXAQ6BJROY4Q («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factO24TI3ESRLWH : TopologyByExample.DimAtMostOneSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factBC3YZJRKJS7E («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYN2ZQOPZVEZ4 : TopologyByExample.FiniteDimensionalSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.fact6WIHPMQVVKFE («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJOF46CYETDKA : TopologyByExample.CountableDimensionalSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOQDBLSUCOCCC : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBAZVLNZB3ERV : TopologicalSpace.IsCompletelyMetrizableSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factDFHZAG4ZDOK5 : TopologicalSpace.SeparableSpace (sp4N26NNVMRJFT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h696 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h696
private theorem fact27OEVUT4K334 : ¬(PreconnectedSpace (spPB23TQ2EVLQS)) :=
  have _h697 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h698 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factO634CUQTNX4W : ¬(TopologyByExample.PathPreconnectedSpace (spPB23TQ2EVLQS)) :=
  have _h701 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h702 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factNYOMLXJJQE5U : LocallyConnectedSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2MCFDMHWQWU4 Shared01.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factJQVITTTST3BI : ¬(TopologyByExample.BiconnectedSpace (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ fact27OEVUT4K334 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spPB23TQ2EVLQS)))
private theorem factGCTJROMKMIPN : T1Space (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZOR4BNRAW66J Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factM4X4FSFQ3WHB : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3VY4WLRSAHOD («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact5Q2SOBHCTQTK : ¬(TopologyByExample.HasDispersionPoint (spPB23TQ2EVLQS)) :=
  propLogicNXLAYIACK4BU _ _ _ factGCTJROMKMIPN factM4X4FSFQ3WHB (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spPB23TQ2EVLQS)))
private theorem fact53AH3NSSRR5Z : ¬(TotallyDisconnectedSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM4PZJ2ZUL7AE («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factNMBLQ2GYVHP5 : ¬(TotallySeparatedSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact7OOYE6ESSEVY : ¬(ZeroDimensionalSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2ZUTREKQ6MDB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factKD5YBUMAJFYV : ¬(TopologyByExample.ScatteredSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSYGIYOP2NSBF («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factSHOD5GNJDRI7 : ¬(DiscreteTopology (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3W7LUGX2Z23J : ¬(TopologyByExample.PunctiformSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4ATK6ZD5QV23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact5RFOH7CNR7TH : TopologyByExample.HasCountableDispersionSet (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYLCXRUTIPU5L Shared01.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factQUQD3QRETI2T : ¬(ContractibleSpace (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ factO634CUQTNX4W (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spPB23TQ2EVLQS)))
private theorem factQXXM2HZLYHCI : ¬(TopologyByExample.FixedPointProperty (spPB23TQ2EVLQS)) :=
  propLogicBTI3WTX5LYSO _ _ fact27OEVUT4K334 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spPB23TQ2EVLQS)))
private theorem factGM2SUR5TCZ4G : ¬(CompactSpace (spPB23TQ2EVLQS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factQLR2QJIJ3ZR6 : LocallyCompactSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factL7CWIFC6KQ4S Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factHUPU7ZLWPM6I : SigmaCompactSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKV4EFRE4USZN Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factTDM5NVMO2KYT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spPB23TQ2EVLQS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDT647Q4HHE2V («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact37NY32RGFBC6 : TopologyByExample.HasIsolatedPoint (spPB23TQ2EVLQS) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h743 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h743
private theorem factGHFYLGAEHIHA : ¬(TopologyByExample.HomogeneousSpace (spPB23TQ2EVLQS)) :=
  have _h744 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h745 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factNE7PUE5PAYOX : ¬(TopologyByExample.BihomogeneousSpace (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ factGHFYLGAEHIHA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPB23TQ2EVLQS)))
private theorem factLVGQBSJXU7K4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPB23TQ2EVLQS)) :=
  have _h750 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h751 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factDA5EWWZ2Q4L7 Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factUWCTUBNE2TDN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ factNE7PUE5PAYOX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPB23TQ2EVLQS)))
private theorem factGOYCARJO7WQC : ¬(TopologyByExample.RigidSpace (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factBJBYITPNNVVL : SecondCountableTopology (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQPQ4FORIZAMK Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factPIBE5ZY7L5Z7 : ¬(TopologyByExample.EmbeddableInRealLine (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factD4TATKTA5UQ2 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRI3KAL6VDAVQ : ¬(∃ o : LinearOrder (spPB23TQ2EVLQS), @OrderTopology (spPB23TQ2EVLQS) _ o.toPreorder) := by
  have h762 : (SecondCountableTopology (spPB23TQ2EVLQS)) → (∃ o : LinearOrder (spPB23TQ2EVLQS), @OrderTopology (spPB23TQ2EVLQS) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spPB23TQ2EVLQS)) := by
    clear * -
    let X : Type _ := spPB23TQ2EVLQS
    intro h1 h2
    let : SecondCountableTopology (spPB23TQ2EVLQS) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spPB23TQ2EVLQS))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spPB23TQ2EVLQS))
  have h757 : ¬(∃ o : LinearOrder (spPB23TQ2EVLQS), @OrderTopology (spPB23TQ2EVLQS) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spPB23TQ2EVLQS)) (∃ o : LinearOrder (spPB23TQ2EVLQS), @OrderTopology (spPB23TQ2EVLQS) _ o.toPreorder) (SecondCountableTopology (spPB23TQ2EVLQS)) factBJBYITPNNVVL factPIBE5ZY7L5Z7 h762
  exact h757
private theorem fact7WSDXNX2D2N6 : TopologyByExample.DimAtMostOneSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHMRJB5UTK4CT Shared01.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factKSOMF57GEJOX : TopologyByExample.FiniteDimensionalSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZIXPL2TRMJH3 Shared01.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factD7EEFI2V5YOU : TopologyByExample.CountableDimensionalSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAOOGWMPHJ2WH Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factVMHFV2RJFQ3O : TopologyByExample.WeaklyInfiniteDimensionalSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSGXHSJOIP2FC Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factJDUUZ4KG36QI : TopologicalSpace.IsCompletelyMetrizableSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBHEO7RU42RHV Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factEEU3577PD4G3 : TopologicalSpace.SeparableSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factEPCZPYRZABEX : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicWPS4JJWWGAEQ _ _ _ _ Shared01.factMOCE3NJAXYTV Shared01.factGA2W32FWTYA4 Shared01.factA32YXRXOM3BS (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factLQWOXMNMINK5 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ factEPCZPYRZABEX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact6FT3H7S7TATE : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  have _h780 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogic27A7SAUGIGCQ _ _ Shared01.factMOCE3NJAXYTV (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factG3SJC4XOMEJJ : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact4WSYKLXBZIHL (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factSWLZUM3YVLJA : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factG3SJC4XOMEJJ Shared01.factDT3LUYZLND3I (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factIJHJPDBAICYW : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factSWLZUM3YVLJA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factTF26X47AWI3S : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogicZAO4KPUPURWI _ _ _ Shared01.fact4WSYKLXBZIHL Shared01.factA32YXRXOM3BS (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem factSPRIZRZZBXM5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ factTF26X47AWI3S Shared01.factA32YXRXOM3BS (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem factMCAM5MGA7LSX : TotallyDisconnectedSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factARFJEBTB6GZC («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact53ZRZNFOGX2B : ¬(DiscreteTopology (spZGCL443FUE7F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factCPNT2WSQPOUS : ¬(PreconnectedSpace (spZGCL443FUE7F)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factMCAM5MGA7LSX fact53ZRZNFOGX2B (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (spZGCL443FUE7F)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTWJWGJTKZTAR : ∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h800 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint (ℕ)
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint (ℕ))) → (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h799 : ∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace (OnePoint (ℕ))) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared01.factD66FVHDWD7OV Shared01.factTLLITFECCQSB Shared01.fact5RWTF7NYENFW Shared01.factLOMBIWWD4ENB h800
    exact h799
private theorem factA7LBHETMLOHO : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic5Q76PBUOZFX5 _ _ _ Shared01.fact7SIMYLZ75VH3 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
private theorem factZ4UUZM34JD5X : ¬(LocallyPathConnectedSpace (spZGCL443FUE7F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factA7LBHETMLOHO («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVYCDK65BNAYH : ¬(TopologyByExample.PathPreconnectedSpace (spZGCL443FUE7F)) := by
  have h805 : (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (spZGCL443FUE7F)) → (LocallyPathConnectedSpace (spZGCL443FUE7F)) := by
    clear * -
    let X : Type _ := spZGCL443FUE7F
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (spZGCL443FUE7F) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (spZGCL443FUE7F))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (spZGCL443FUE7F))
  have h798 : ¬(TopologyByExample.PathPreconnectedSpace (spZGCL443FUE7F)) := propLogic35ABAMOZBBM3 (∃ o : LinearOrder (spZGCL443FUE7F), @OrderTopology (spZGCL443FUE7F) _ o.toPreorder) (LocallyPathConnectedSpace (spZGCL443FUE7F)) (TopologyByExample.PathPreconnectedSpace (spZGCL443FUE7F)) factTWJWGJTKZTAR factZ4UUZM34JD5X h805
  exact h798
private theorem factMFWZ3AJKP46K : ¬(LocallyConnectedSpace (spZGCL443FUE7F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact56CCUAYNCDK2 : CompactSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factTLLITFECCQSB («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factXNM7LL7QHMSJ : NormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factKSLWHEGVZ7VW (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem factTB7MINIGYG5T : NormalSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ factXNM7LL7QHMSJ Shared01.factGXUHF4DRHWDN («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factLM2BJ5YAEWDI : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
private theorem factPQTUILGKOGPQ : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factLM2BJ5YAEWDI («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
private theorem factHKEX4V7KBKUK : ¬(TopologyByExample.StronglyConnectedSpace (spZGCL443FUE7F)) :=
  propLogicAQEP42RROULG _ _ _ factPQTUILGKOGPQ («conditional_rule.sum-strongly-connected-summands» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factZBUPEZTH5UXO : ¬(TopologyByExample.BiconnectedSpace (spZGCL443FUE7F)) :=
  propLogicSGO4Y4KIK3P4 _ _ _ _ fact56CCUAYNCDK2 factTB7MINIGYG5T factHKEX4V7KBKUK (fun _ _ _ ↦ «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X := (spZGCL443FUE7F)))
private theorem factNOTC6UIVMWTN : ¬(TopologyByExample.HasDispersionPoint (spZGCL443FUE7F)) :=
  propLogicBTI3WTX5LYSO _ _ factZBUPEZTH5UXO (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spZGCL443FUE7F)))
private theorem factT2477BE3YBSK : TopologyByExample.TotallyPathDisconnectedSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJENTAEOU43NR Shared01.factTLHBEMTC7YVR («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factBLECKR2UKABF : TotallySeparatedSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXVIM4DI57N57 Shared01.factYXF56QD6F3VE («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factZ2MZSE47LT57 : ZeroDimensionalSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factMKPW5XQMTYOX («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factRXYS5MHL2DGX : ¬(TopologyByExample.ScatteredSpace (spZGCL443FUE7F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact3HE7PEZK4ZLO : TopologyByExample.PunctiformSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factNKLMP4BJLK7Z («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factLBXKHPODXNG5 : TopologyByExample.HasCountableDispersionSet (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOILS73XWGSG5 Shared01.factPEULGKFQDCFQ («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact6SSETSFPEU7H : ¬(ContractibleSpace (spZGCL443FUE7F)) :=
  propLogicHSOW4744KAQM _ _ factVYCDK65BNAYH (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spZGCL443FUE7F)))
private theorem factPKBPXIZD6LKW : ¬(TopologyByExample.FixedPointProperty (spZGCL443FUE7F)) :=
  propLogicBTI3WTX5LYSO _ _ factCPNT2WSQPOUS (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spZGCL443FUE7F)))
private theorem fact5OCF6NKDT7VO : LocallyCompactSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factH7343SK6NUTW («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factUT7LTCQH54BY : SigmaCompactSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2QKYGLQH4PR Shared01.factA3X2JY4JT74H («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factRPMCZGSRWCLZ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spZGCL443FUE7F)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factJ7J36473BJKL : TopologyByExample.HasIsolatedPoint (spZGCL443FUE7F) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factH77ULC77DMHQ («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factPUASFBIWEVI3 : ¬(TopologyByExample.HomogeneousSpace (spZGCL443FUE7F)) :=
  propLogicDIZUGZOWZXQJ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factM6MNJHGZ2VKI Shared01.factH77ULC77DMHQ («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factCKTW33UDFMYQ : ¬(TopologyByExample.BihomogeneousSpace (spZGCL443FUE7F)) :=
  propLogicHSOW4744KAQM _ _ factPUASFBIWEVI3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZGCL443FUE7F)))
private theorem factAC2R5TC3VBY7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZGCL443FUE7F)) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared01.factBT7MKTLRPNFQ Shared01.factYVTRC3FWFYOI Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factRU2NCNL6XCMJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZGCL443FUE7F)) :=
  propLogicHSOW4744KAQM _ _ factCKTW33UDFMYQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZGCL443FUE7F)))
private theorem factHNK3XCFW2WZA : ¬(TopologyByExample.RigidSpace (spZGCL443FUE7F)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factNFBY36JUL227 : TopologyByExample.EmbeddableInRealLine (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6WFHAJMKSQZ Shared01.factIGRGQUIEWV2Y («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem fact3NB4ZZMS4GPC : TopologyByExample.DimAtMostOneSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5VIXBCMLH6JQ Shared01.factTQ6OAF7PQ67I («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factHAJ2PQQ762G2 : TopologyByExample.FiniteDimensionalSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5SAU2OFNOG4O Shared01.factAGRDPTRTZ7RO («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factXC4XRJNLPDAK : TopologyByExample.CountableDimensionalSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZDS34OKY6BV2 Shared01.factKJGLG433DHP4 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factW66HCUYP2JLB : TopologyByExample.WeaklyInfiniteDimensionalSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHCNIYY7Z4PX2 Shared01.factYXYGYFNYPN64 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factTS236FUZSHCQ : TopologicalSpace.IsCompletelyMetrizableSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factF3TXXHE7LFMZ Shared01.factLN4MM4DWQVO4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factFF3GQYIHTCED : TopologicalSpace.SeparableSpace (spZGCL443FUE7F) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.fact233J6M3KDARZ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (ℕ))))
private theorem factWGFAE7IXBCC5 : ¬(PreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h873 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h874 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factND46NQQEWJRY : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h877 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h878 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factYOLCSJP3U5XN : ¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ))) :=
  have _h881 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h882 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAQEP42RROULG _ _ _ Shared01.factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem fact2IA5SU6P2JRR : ¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ))) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factJIFUU25U4HM7 : TotallySeparatedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXVIM4DI57N57 Shared01.factELKY6ICUKC7W (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factYBYOHM4BTZUW : TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factY2RQGTUFGCS6 Shared01.factNHG6CL5TYFXT (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factEQOJJX7AEJCB : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ)) :=
  have _h891 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h892 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicJOZRWJ2RXML3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factOILS73XWGSG5 Shared01.factHOXYCXMPGV2K Shared01.factUVHLNSEAZAAW («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factKDQEWQANQMMF : ¬(ContractibleSpace ((ℕ → Bool) × (ℕ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factXL3CLMXCO6NL : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ))) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factSRTGJUMSXJ5I : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZ4LIDUUYOPXW Shared01.factHGPMQ6ALBPPA (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factUMHTRVKCBNJD : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMSWEGO4TOT2V Shared01.factDK2VU2T23QOX (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factRYSVYNJXQE77 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJJDDGIYBJJG7 Shared01.factXOBO2ILNO2ST (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (ℕ)))
private theorem factK6G255DY5OYT : T1Space ((ℕ → Bool) × (ℕ)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factJLP57V5TYRIU (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOJFNUMPB23DV : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h907 : (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) → (SecondCountableTopology ((ℕ → Bool) × (ℕ))) → (T1Space ((ℕ → Bool) × (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) × (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) × (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) × (ℕ)) := h2
      let : T1Space ((ℕ → Bool) × (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder)
    have h904 : ∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) × (ℕ))) (T1Space ((ℕ → Bool) × (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) Shared01.factDWESPWWKZHSU Shared01.fact62JSLGRCZCB7 factK6G255DY5OYT h907
    exact h904
private theorem factXMNFJXYFVZZM : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ)) :=
  propLogic2LR5MIIPGYPF _ _ _ _ Shared01.factDWESPWWKZHSU Shared01.fact62JSLGRCZCB7 factK6G255DY5OYT (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := ((ℕ → Bool) × (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h912 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h912
private theorem factSUT6BKIGZQHE : ¬(PreconnectedSpace (spMKRSEJ4OTNJ7)) :=
  have _h911 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h913 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJ2TO2ZKJNJA6 : ¬(TopologyByExample.PathPreconnectedSpace (spMKRSEJ4OTNJ7)) :=
  have _h916 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h917 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYPUDVVSHCPS2 : ¬(LocallyConnectedSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factABQDUDOQLIZB («conditional_rule.sum-locally-connected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact24LDHXA55FSN : ¬(TopologyByExample.BiconnectedSpace (spMKRSEJ4OTNJ7)) :=
  propLogicHSOW4744KAQM _ _ factSUT6BKIGZQHE (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spMKRSEJ4OTNJ7)))
private theorem factKN2C6Q6EJZRQ : ¬(TopologyByExample.HasCountableDispersionSet (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factC7CDT57MZ3CY («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factOCULEQIPVZNS : ¬(TopologyByExample.HasDispersionPoint (spMKRSEJ4OTNJ7)) :=
  propLogicBTI3WTX5LYSO _ _ factKN2C6Q6EJZRQ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spMKRSEJ4OTNJ7)))
private theorem factJ2SFC4XZPV4N : TopologyByExample.TotallyPathDisconnectedSpace (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYH63BDNP45YY Shared01.factOK3WXO3O6VCW («conditional_rule.sum-totally-path-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factUMLFV4MA5WSZ : ¬(TotallyDisconnectedSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factA7HAZE5C7Y42 («conditional_rule.sum-totally-disconnected» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3LLFJWHVKGYM : ¬(TotallySeparatedSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBV3JTGQPYEA4 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGO3Y6YPUF3CD : ¬(ZeroDimensionalSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7BZTQGJJIPSU («conditional_rule.sum-zero-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6L4TWN3EYQNI : ¬(TopologyByExample.ScatteredSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYAEYNQLWDEMV («conditional_rule.sum-scattered» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factP5WZU5OQBZZL : ¬(DiscreteTopology (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHKCI6A7S3GIU («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYQUIIO65LSKM : ¬(TopologyByExample.PunctiformSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHMVI7QETKC5R («conditional_rule.sum-punctiform» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQDVYAP6O7BU4 : ¬(ContractibleSpace (spMKRSEJ4OTNJ7)) :=
  propLogicHSOW4744KAQM _ _ factJ2TO2ZKJNJA6 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spMKRSEJ4OTNJ7)))
private theorem factGHIRS74UIHML : ¬(TopologyByExample.FixedPointProperty (spMKRSEJ4OTNJ7)) :=
  propLogicBTI3WTX5LYSO _ _ factSUT6BKIGZQHE (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spMKRSEJ4OTNJ7)))
private theorem fact4N7NUTBRQ3GJ : ¬(CompactSpace (spMKRSEJ4OTNJ7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5RF2ML546KN3 : LocallyCompactSpace (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factD6VHW4RVWGLK Shared01.factVPBI2YPC3ID6 («conditional_rule.sum-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7A7M2OR3NBR2 : SigmaCompactSpace (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEID3ZHK6EUD Shared01.factXQ2SNNBXQTEZ («conditional_rule.sum-sigma-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFWD5FFOMXRDV : ¬(TopologyByExample.NowhereLocallyCompactSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2IBB6KPRKVW4 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSQTJ3VT6GRIC : TopologyByExample.HasIsolatedPoint (spMKRSEJ4OTNJ7) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3XVI47OQNOO5 : ¬(TopologyByExample.HomogeneousSpace (spMKRSEJ4OTNJ7)) :=
  have _h956 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h957 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogicWRSDH7H7KJWP _ _ _ Shared01.fact276S4DMEXZMQ Shared01.factABQDUDOQLIZB («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJG4TPF4QXACG : ¬(TopologyByExample.BihomogeneousSpace (spMKRSEJ4OTNJ7)) :=
  propLogicHSOW4744KAQM _ _ fact3XVI47OQNOO5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMKRSEJ4OTNJ7)))
private theorem factM5SE47VSMR3E : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spMKRSEJ4OTNJ7)) :=
  propLogic6A4MAT34OTS3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factHYJZQQW54RY5 Shared01.factRSWT63ZE73VV Shared01.fact22GOI2P5YV46 Shared01.factN5REOUAPGHTB («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factXCBVT4V5QCJK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMKRSEJ4OTNJ7)) :=
  propLogicHSOW4744KAQM _ _ factJG4TPF4QXACG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spMKRSEJ4OTNJ7)))
private theorem factKVUY4Y4YI7WA : ¬(TopologyByExample.RigidSpace (spMKRSEJ4OTNJ7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6XEB4EV6U4EX («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLWZTXUXUVM4T : SecondCountableTopology (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQKYQHGSQS6WJ Shared01.factOHABSGWTELAN («conditional_rule.sum-second-countable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLYAPW3726AN4 : ¬(TopologyByExample.EmbeddableInRealLine (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMHO4QJXTO4IQ («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKQRVLTDM4QQX : ¬(∃ o : LinearOrder (spMKRSEJ4OTNJ7), @OrderTopology (spMKRSEJ4OTNJ7) _ o.toPreorder) := by
  have h972 : (SecondCountableTopology (spMKRSEJ4OTNJ7)) → (∃ o : LinearOrder (spMKRSEJ4OTNJ7), @OrderTopology (spMKRSEJ4OTNJ7) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spMKRSEJ4OTNJ7)) := by
    clear * -
    let X : Type _ := spMKRSEJ4OTNJ7
    intro h1 h2
    let : SecondCountableTopology (spMKRSEJ4OTNJ7) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spMKRSEJ4OTNJ7))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spMKRSEJ4OTNJ7))
  have h967 : ¬(∃ o : LinearOrder (spMKRSEJ4OTNJ7), @OrderTopology (spMKRSEJ4OTNJ7) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spMKRSEJ4OTNJ7)) (∃ o : LinearOrder (spMKRSEJ4OTNJ7), @OrderTopology (spMKRSEJ4OTNJ7) _ o.toPreorder) (SecondCountableTopology (spMKRSEJ4OTNJ7)) factLWZTXUXUVM4T factLYAPW3726AN4 h972
  exact h967
private theorem factR4ASAGGKEF2X : ¬(TopologyByExample.DimAtMostOneSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ3JJ5UA7YG3Z («conditional_rule.sum-dim-at-most-one» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWGMXAOHFZTXD : ¬(TopologyByExample.FiniteDimensionalSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFENGZVUYHRPI («conditional_rule.sum-finite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSM7MSCHK572N : ¬(TopologyByExample.CountableDimensionalSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHLEGV2KML7JN («conditional_rule.sum-countable-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFZUNABH2EAAB : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spMKRSEJ4OTNJ7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGZGP7D5YX7FV («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factO3BETJMEB4IZ : TopologicalSpace.IsCompletelyMetrizableSpace (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYT723KE6FN7 Shared01.factMDDC64Z3OPYX («conditional_rule.sum-completely-metrizable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factCCQ3THV63US2 : TopologicalSpace.SeparableSpace (spMKRSEJ4OTNJ7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDA5EWWZ2Q4L7 Shared01.factHYJZQQW54RY5 («conditional_rule.sum-separable» (X := (ℕ)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQXLTLPIUMGWO : Nonempty (spR47Q5LINU3GZ) := by
  have h987 : Nonempty ((ℕ → Bool) × (ℕ)) := conditionR64EMQPHMCCL
  let : Nonempty ((ℕ → Bool) × (ℕ)) := h987
  have h986 : Nonempty (spR47Q5LINU3GZ) := inferInstance
  exact h986
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h990 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h990
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYDGX5JGEV7TL : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := by
  have h991 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  let : Nonempty TopologyByExample.SineInsertionConstruction.Space := h991
  have h989 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := inferInstance
  exact h989
private theorem factVCD3HD2Z7IIP : ¬(PreconnectedSpace (spQDW7MXUOSWFY)) :=
  have _h988 : Nonempty (spR47Q5LINU3GZ) := conditionQXLTLPIUMGWO
  have _h992 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := conditionYDGX5JGEV7TL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factZ4SUTPTMAI3E : ¬(TopologyByExample.PathPreconnectedSpace (spQDW7MXUOSWFY)) :=
  have _h995 : Nonempty (spR47Q5LINU3GZ) := conditionQXLTLPIUMGWO
  have _h996 : Nonempty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := conditionYDGX5JGEV7TL
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factPN47HHTCEIAI : ¬(LocallyConnectedSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBVUJUCJXSSOE («conditional_rule.sum-locally-connected» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact7NSUIQJ73ND7 : ¬(TopologyByExample.BiconnectedSpace (spQDW7MXUOSWFY)) :=
  propLogicHSOW4744KAQM _ _ factVCD3HD2Z7IIP (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQDW7MXUOSWFY)))
private theorem factDEUDDTIIQNHW : ¬(TopologyByExample.HasCountableDispersionSet (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact532PHBPEK4DX («conditional_rule.sum-has-countable-dispersion-set» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factHRJ2IYCTKGQ3 : ¬(TopologyByExample.HasDispersionPoint (spQDW7MXUOSWFY)) :=
  propLogicBTI3WTX5LYSO _ _ factDEUDDTIIQNHW (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spQDW7MXUOSWFY)))
private theorem factM4JNY5MAWE4G : TopologyByExample.TotallyPathDisconnectedSpace (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMT4XGA6QPSNA Shared01.factOHI4BGY4XL5W («conditional_rule.sum-totally-path-disconnected» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factEPR7LI42QGRD : ¬(TotallyDisconnectedSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDFXPE4AGQNGW («conditional_rule.sum-totally-disconnected» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factWIS5X3CCKZBB : ¬(TotallySeparatedSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEJA7KSAPQEBD («conditional_rule.sum-totally-separated» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factW4NUZ6VTLK6Y : ¬(ZeroDimensionalSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5A2Z5BFR7IS2 («conditional_rule.sum-zero-dimensional» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factXCE7I3ZYKPBN : ¬(TopologyByExample.ScatteredSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMIH4CIYB3MGX («conditional_rule.sum-scattered» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factMXP5LNIWTNMF : ¬(DiscreteTopology (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAEQDNVN7DDT6 («conditional_rule.sum-discrete» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factLHKXERLOMHFS : ¬(TopologyByExample.PunctiformSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact26D7UN6WN3LK («conditional_rule.sum-punctiform» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factPN7EWSDDFVDH : ¬(ContractibleSpace (spQDW7MXUOSWFY)) :=
  propLogicHSOW4744KAQM _ _ factZ4SUTPTMAI3E (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQDW7MXUOSWFY)))
private theorem factZWC3ZB5BIJIX : ¬(TopologyByExample.FixedPointProperty (spQDW7MXUOSWFY)) :=
  propLogicBTI3WTX5LYSO _ _ factVCD3HD2Z7IIP (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQDW7MXUOSWFY)))
private theorem factHRW33VHOJUOH : ¬(CompactSpace (spQDW7MXUOSWFY)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKDCFVVORH54M («conditional_rule.sum-compact» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factEVCLDOCEWGA3 : LocallyCompactSpace (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHTAYXDFLMP7I Shared01.factIWNONRAG2U66 («conditional_rule.sum-locally-compact» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factGPY7IUKHQVRU : SigmaCompactSpace (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factEJHTFYQNUF32 Shared01.factO64TNRVYHEWF («conditional_rule.sum-sigma-compact» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factAZ3LPFG37BHI : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRA2HASKKN6O5 («conditional_rule.sum-nowhere-locally-compact» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact7OFC45CWGNJY : ¬(TopologyByExample.HasIsolatedPoint (spQDW7MXUOSWFY)) :=
  propLogicJZ4QQWTL2QRT _ _ _ fact7E642GCKBAR3 Shared01.factEL4MCK6OJYQP («conditional_rule.sum-has-isolated-point-clauses» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact7W73E6ZXQXRY : ¬(TopologyByExample.OpenOrbitsSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factT4Y5C56KTLWL («conditional_rule.sum-open-orbits» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factAB3O5IR6TTUR : ¬(TopologyByExample.HomogeneousSpace (spQDW7MXUOSWFY)) :=
  propLogicHSOW4744KAQM _ _ fact7W73E6ZXQXRY (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spQDW7MXUOSWFY)))
private theorem factZG6WPLD5QR2I : ¬(TopologyByExample.BihomogeneousSpace (spQDW7MXUOSWFY)) :=
  propLogicHSOW4744KAQM _ _ factAB3O5IR6TTUR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQDW7MXUOSWFY)))
private theorem factO45DLN57MGSB : SecondCountableTopology (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYMD44FN77HAD Shared01.factBBQ2WN4M2LWE («conditional_rule.sum-second-countable» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factO53OOLLU37M3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQDW7MXUOSWFY)) :=
  propLogicNDFIW4KYMVYV _ _ _ factO45DLN57MGSB fact7W73E6ZXQXRY (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spQDW7MXUOSWFY)))
private theorem fact7A76M7WHB3TK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQDW7MXUOSWFY)) :=
  propLogicHSOW4744KAQM _ _ factZG6WPLD5QR2I (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQDW7MXUOSWFY)))
private theorem factYS4RMAYAFU6X : ¬(TopologyByExample.RigidSpace (spQDW7MXUOSWFY)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factQ6IZXP2KBWZG («conditional_rule.sum-not-rigid-clauses» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem fact3SSM4YYP5ADN : ¬(TopologyByExample.EmbeddableInRealLine (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNZAXD64O2M3O («conditional_rule.sum-embeddable-in-real-line» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5B4XKVT26F4U : ¬(∃ o : LinearOrder (spQDW7MXUOSWFY), @OrderTopology (spQDW7MXUOSWFY) _ o.toPreorder) := by
  have h1051 : (SecondCountableTopology (spQDW7MXUOSWFY)) → (∃ o : LinearOrder (spQDW7MXUOSWFY), @OrderTopology (spQDW7MXUOSWFY) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spQDW7MXUOSWFY)) := by
    clear * -
    let X : Type _ := spQDW7MXUOSWFY
    intro h1 h2
    let : SecondCountableTopology (spQDW7MXUOSWFY) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spQDW7MXUOSWFY))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spQDW7MXUOSWFY))
  have h1048 : ¬(∃ o : LinearOrder (spQDW7MXUOSWFY), @OrderTopology (spQDW7MXUOSWFY) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spQDW7MXUOSWFY)) (∃ o : LinearOrder (spQDW7MXUOSWFY), @OrderTopology (spQDW7MXUOSWFY) _ o.toPreorder) (SecondCountableTopology (spQDW7MXUOSWFY)) factO45DLN57MGSB fact3SSM4YYP5ADN h1051
  exact h1048
private theorem factICVFSGMPPBOA : ¬(TopologyByExample.DimAtMostOneSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIAXBQOACNC7Y («conditional_rule.sum-dim-at-most-one» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factEB4L73256NDN : ¬(TopologyByExample.FiniteDimensionalSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7OX3YEC3RTVO («conditional_rule.sum-finite-dimensional» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factIZHJ76A32O54 : ¬(TopologyByExample.CountableDimensionalSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEDGQ5QKPN3FO («conditional_rule.sum-countable-dimensional» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factQBOJCNO4EUQY : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spQDW7MXUOSWFY)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUCCM66X5KCIQ («conditional_rule.sum-weakly-infinite-dimensional» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factAGPXUTOX6DYR : TopologicalSpace.IsCompletelyMetrizableSpace (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVOC44YQUFGRO Shared01.factBHFD3GHSRCBB («conditional_rule.sum-completely-metrizable» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
private theorem factDGF72IMTX4WA : TopologicalSpace.SeparableSpace (spQDW7MXUOSWFY) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMKIJ3B7GPZQF Shared01.factHUTIVS2SNOZ4 («conditional_rule.sum-separable» (X := (spR47Q5LINU3GZ)) (Y := ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYTSLPFE4FBPN : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h1065 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h1065
private theorem factQPTVBECRVUZR : ¬(PreconnectedSpace (spNL7LPKQQEWJ2)) :=
  have _h1066 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1067 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTOUKSN7F5ZRI : ¬(TopologyByExample.PathPreconnectedSpace (spNL7LPKQQEWJ2)) :=
  have _h1070 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1071 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact7D6EOUXCEXW7 : ¬(LocallyConnectedSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVDHLRGFJZESH : ¬(TopologyByExample.BiconnectedSpace (spNL7LPKQQEWJ2)) :=
  propLogicHSOW4744KAQM _ _ factQPTVBECRVUZR (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNL7LPKQQEWJ2)))
private theorem factSHH7LMFBDW3U : ¬(TopologyByExample.HasCountableDispersionSet (spNL7LPKQQEWJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWYU3IXPJXOVW («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factB3EWP7ND3C5N : ¬(TopologyByExample.HasDispersionPoint (spNL7LPKQQEWJ2)) :=
  propLogicBTI3WTX5LYSO _ _ factSHH7LMFBDW3U (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spNL7LPKQQEWJ2)))
private theorem factDRXPW2IHBVJU : TopologyByExample.TotallyPathDisconnectedSpace (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEGENOL3BGMX2 Shared01.factQTAAXH45RBMA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMXJLVUZI7TBW : ¬(TotallyDisconnectedSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHIBB6BS57Z4N : ¬(TotallySeparatedSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBDDJYGILUXUC : ¬(ZeroDimensionalSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factL2IT7RVZUM2O : ¬(TopologyByExample.ScatteredSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZIXXVMONW3NC («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact67E47PEVLYJ5 : ¬(DiscreteTopology (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factETSVVFYVPUT3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGJGU2TV4ERIC : ¬(TopologyByExample.PunctiformSpace (spNL7LPKQQEWJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4KGSJ6XRSRSS («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGN73MEG4CYWX : ¬(ContractibleSpace (spNL7LPKQQEWJ2)) :=
  propLogicHSOW4744KAQM _ _ factTOUKSN7F5ZRI (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNL7LPKQQEWJ2)))
private theorem factUOWRZANYTC6P : ¬(TopologyByExample.FixedPointProperty (spNL7LPKQQEWJ2)) :=
  propLogicBTI3WTX5LYSO _ _ factQPTVBECRVUZR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNL7LPKQQEWJ2)))
private theorem factNLD2DXCFCZMU : ¬(CompactSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factX2R4TDPKP7XT : ¬(LocallyCompactSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3YFPOCBDRA3I : ¬(SigmaCompactSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGQC4BDE2IQ2Z : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNL7LPKQQEWJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJX6DY3I26D3G («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factNKDPS4ADOF32 : ¬(TopologyByExample.HasIsolatedPoint (spNL7LPKQQEWJ2)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factXOTS7HPI7XVM Shared01.factW5VMAJSPKKDB («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTQ2SD52P2GRE : ¬(TopologyByExample.HomogeneousSpace (spNL7LPKQQEWJ2)) :=
  have _h1110 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1111 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicC262M67YKTE6 _ _ _ _ _ Shared01.factWPHSV3WNLLDV Shared01.factWKQE63PPPEZY («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZZSDIAD5J42M : ¬(TopologyByExample.BihomogeneousSpace (spNL7LPKQQEWJ2)) :=
  propLogicHSOW4744KAQM _ _ factTQ2SD52P2GRE (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNL7LPKQQEWJ2)))
private theorem factNKR2QWO7PU67 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNL7LPKQQEWJ2)) :=
  propLogicAJ2XE6HFWKKX _ _ _ _ _ _ _ _ _ _ Shared01.factTS634CBUQCXM Shared01.factJCCGHPON2GYX Shared01.factSH6ETXVLWJPG Shared01.factWKQE63PPPEZY Shared01.factHDFBJ7QSZZFS («conditional_rule.sum-nlc-lc-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBMCYH4FXN6QF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNL7LPKQQEWJ2)) :=
  propLogicHSOW4744KAQM _ _ factZZSDIAD5J42M (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNL7LPKQQEWJ2)))
private theorem factLUO2ADQZMMPT : ¬(TopologyByExample.RigidSpace (spNL7LPKQQEWJ2)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4LOAZ7XPHCP5 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factIGAJU22LOA5D : SecondCountableTopology (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSVYKKFHJEZ5S Shared01.fact2MRZEV6WOUVR («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factF6NLJABF274N : ¬(TopologyByExample.EmbeddableInRealLine (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUTZT2QBECDDS : ¬(∃ o : LinearOrder (spNL7LPKQQEWJ2), @OrderTopology (spNL7LPKQQEWJ2) _ o.toPreorder) := by
  have h1126 : (SecondCountableTopology (spNL7LPKQQEWJ2)) → (∃ o : LinearOrder (spNL7LPKQQEWJ2), @OrderTopology (spNL7LPKQQEWJ2) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spNL7LPKQQEWJ2)) := by
    clear * -
    let X : Type _ := spNL7LPKQQEWJ2
    intro h1 h2
    let : SecondCountableTopology (spNL7LPKQQEWJ2) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spNL7LPKQQEWJ2))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spNL7LPKQQEWJ2))
  have h1121 : ¬(∃ o : LinearOrder (spNL7LPKQQEWJ2), @OrderTopology (spNL7LPKQQEWJ2) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spNL7LPKQQEWJ2)) (∃ o : LinearOrder (spNL7LPKQQEWJ2), @OrderTopology (spNL7LPKQQEWJ2) _ o.toPreorder) (SecondCountableTopology (spNL7LPKQQEWJ2)) factIGAJU22LOA5D factF6NLJABF274N h1126
  exact h1121
private theorem factAS3EG6GVCBGR : ¬(TopologyByExample.DimAtMostOneSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQTSVG6RB62WK : ¬(TopologyByExample.FiniteDimensionalSpace (spNL7LPKQQEWJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLIUZZ3ENZ5PP : TopologyByExample.CountableDimensionalSpace (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBKFH3FUBJNF5 Shared01.factF3NDL6KG3L52 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6WTI76EQIJ4J : TopologyByExample.WeaklyInfiniteDimensionalSpace (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKQMSWSQCXCP2 Shared01.factXBFVPIEDVFGX («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVHAAYCORNTBK : TopologicalSpace.IsCompletelyMetrizableSpace (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPKNNCNXOI3V3 Shared01.fact5GTO63DFULGW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGLKTRZNC2VCF : TopologicalSpace.SeparableSpace (spNL7LPKQQEWJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTS634CBUQCXM Shared01.factJCCGHPON2GYX («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factNYFVOWPOG7NA : ¬(PreconnectedSpace (spYLNKKPRVRWIV)) :=
  have _h1140 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1141 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factGE6T5HAPS6Q6 : ¬(TopologyByExample.PathPreconnectedSpace (spYLNKKPRVRWIV)) :=
  have _h1144 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1145 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact5UH57KF2KYPC : ¬(LocallyConnectedSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factIIVTCTR6EHW3 : ¬(TopologyByExample.BiconnectedSpace (spYLNKKPRVRWIV)) :=
  propLogicHSOW4744KAQM _ _ factNYFVOWPOG7NA (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spYLNKKPRVRWIV)))
private theorem fact4VWTDCP2XV6D : ¬(TopologyByExample.HasDispersionPoint (spYLNKKPRVRWIV)) :=
  propLogicBTI3WTX5LYSO _ _ factIIVTCTR6EHW3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spYLNKKPRVRWIV)))
private theorem factH7USMQLGPU2A : TopologyByExample.TotallyPathDisconnectedSpace (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factEGENOL3BGMX2 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factUZ43NFXT2SWC : ¬(TotallyDisconnectedSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factCF37SAH6IES2 : ¬(TotallySeparatedSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7ZUVCB5FI6RH : ¬(ZeroDimensionalSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDP6XBLJJXL6X : ¬(TopologyByExample.ScatteredSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7QKKBFIWVEAH : ¬(DiscreteTopology (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factYJWYBQO4BTBJ : ¬(TopologyByExample.PunctiformSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factI7DMV4DFS2Z7 : TopologyByExample.HasCountableDispersionSet (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factI2ICZRIEUI2S («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factGQXHIXUQPEFG : ¬(ContractibleSpace (spYLNKKPRVRWIV)) :=
  propLogicHSOW4744KAQM _ _ factGE6T5HAPS6Q6 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spYLNKKPRVRWIV)))
private theorem factEPVABOKUJPVY : ¬(TopologyByExample.FixedPointProperty (spYLNKKPRVRWIV)) :=
  propLogicBTI3WTX5LYSO _ _ factNYFVOWPOG7NA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spYLNKKPRVRWIV)))
private theorem factC2ATZMR2NKKL : ¬(CompactSpace (spYLNKKPRVRWIV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDXS2JUKLLFD3 : ¬(LocallyCompactSpace (spYLNKKPRVRWIV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFRPKGPPGWFPL : ¬(SigmaCompactSpace (spYLNKKPRVRWIV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFSCGVGFRNPKP : ¬(TopologyByExample.NowhereLocallyCompactSpace (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOBYNFV2KNV2W : ¬(TopologyByExample.HasIsolatedPoint (spYLNKKPRVRWIV)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factIPLULKJNM5WK Shared01.factXOTS7HPI7XVM («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factQXSUHU3XP5L7 : ¬(TopologyByExample.HomogeneousSpace (spYLNKKPRVRWIV)) :=
  have _h1184 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h1185 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factWPHSV3WNLLDV («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact76J3CHAQCCOD : ¬(TopologyByExample.BihomogeneousSpace (spYLNKKPRVRWIV)) :=
  propLogicHSOW4744KAQM _ _ factQXSUHU3XP5L7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYLNKKPRVRWIV)))
private theorem factFZL7BPJ3USUI : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYLNKKPRVRWIV)) :=
  propLogicFFEJ52WUFNNL _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factTS634CBUQCXM Shared01.factXMTYVT6CG4BP Shared01.factSH6ETXVLWJPG Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factH4T7MVROWDXK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYLNKKPRVRWIV)) :=
  propLogicHSOW4744KAQM _ _ fact76J3CHAQCCOD (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYLNKKPRVRWIV)))
private theorem factYEBBIANYWVA5 : ¬(TopologyByExample.RigidSpace (spYLNKKPRVRWIV)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4LOAZ7XPHCP5 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZQ4TUZRJAK4Y : SecondCountableTopology (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP Shared01.factSVYKKFHJEZ5S («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7QXRTLED7JAU : ¬(TopologyByExample.EmbeddableInRealLine (spYLNKKPRVRWIV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHFHVZA6LAXLO : ¬(∃ o : LinearOrder (spYLNKKPRVRWIV), @OrderTopology (spYLNKKPRVRWIV) _ o.toPreorder) := by
  have h1200 : (SecondCountableTopology (spYLNKKPRVRWIV)) → (∃ o : LinearOrder (spYLNKKPRVRWIV), @OrderTopology (spYLNKKPRVRWIV) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spYLNKKPRVRWIV)) := by
    clear * -
    let X : Type _ := spYLNKKPRVRWIV
    intro h1 h2
    let : SecondCountableTopology (spYLNKKPRVRWIV) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spYLNKKPRVRWIV))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spYLNKKPRVRWIV))
  have h1195 : ¬(∃ o : LinearOrder (spYLNKKPRVRWIV), @OrderTopology (spYLNKKPRVRWIV) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spYLNKKPRVRWIV)) (∃ o : LinearOrder (spYLNKKPRVRWIV), @OrderTopology (spYLNKKPRVRWIV) _ o.toPreorder) (SecondCountableTopology (spYLNKKPRVRWIV)) factZQ4TUZRJAK4Y fact7QXRTLED7JAU h1200
  exact h1195
private theorem factFQQ2BAWEI6IW : ¬(TopologyByExample.DimAtMostOneSpace (spYLNKKPRVRWIV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact2PGUDH5H4CGN : ¬(TopologyByExample.FiniteDimensionalSpace (spYLNKKPRVRWIV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDHNC7YTS7NUM : TopologyByExample.CountableDimensionalSpace (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factBKFH3FUBJNF5 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factSL35T6DAHHEB : TopologyByExample.WeaklyInfiniteDimensionalSpace (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factKQMSWSQCXCP2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4XPJ3KYKAAYY : TopologicalSpace.IsCompletelyMetrizableSpace (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factPKNNCNXOI3V3 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZLUNZDO5WSHM : TopologicalSpace.SeparableSpace (spYLNKKPRVRWIV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factTS634CBUQCXM («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYO4W6OLHZPDY : Nonempty (OnePoint ℕ) := by
  have h1217 : Nonempty (OnePoint ℕ) := inferInstance
  exact h1217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35K5G4BI2PVC : Nonempty (ℕ × OnePoint ℕ) := by
  have h1216 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h1216
  have h1218 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  let : Nonempty (OnePoint ℕ) := h1218
  have h1215 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h1215
private theorem factPAUVDA7YZ57K : ¬(PreconnectedSpace (spF5HYR24GHICP)) :=
  have _h1214 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1219 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factSZJWFLIVNIAH : ¬(TopologyByExample.PathPreconnectedSpace (spF5HYR24GHICP)) :=
  have _h1222 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1223 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factLH42C4P7A5S7 : ¬(LocallyConnectedSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factEOMSV3AUYZQW : ¬(TopologyByExample.BiconnectedSpace (spF5HYR24GHICP)) :=
  propLogicHSOW4744KAQM _ _ factPAUVDA7YZ57K (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spF5HYR24GHICP)))
private theorem factZPI3HSKJFA3O : ¬(TopologyByExample.HasDispersionPoint (spF5HYR24GHICP)) :=
  propLogicBTI3WTX5LYSO _ _ factEOMSV3AUYZQW (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spF5HYR24GHICP)))
private theorem factZJG32KXNAER6 : TopologyByExample.TotallyPathDisconnectedSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEGENOL3BGMX2 Shared01.factKD2KDXNWNKB5 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factJ53DW6Q74X62 : ¬(TotallyDisconnectedSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factPIDUXCZ77MDC : ¬(TotallySeparatedSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factFBJMAW4UGDGB : ¬(ZeroDimensionalSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact34BOUUDJVMMO : ¬(TopologyByExample.ScatteredSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZIXXVMONW3NC («conditional_rule.sum-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factKMBFKAVG62AJ : ¬(DiscreteTopology (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factETSVVFYVPUT3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact4T3GOU5LFYHX : TopologyByExample.PunctiformSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOUTMDIGHU36T Shared01.factPGKGM6BUP4AX («conditional_rule.sum-punctiform» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact6WFJ4FRVISHG : TopologyByExample.HasCountableDispersionSet (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factI2ICZRIEUI2S Shared01.factFGDDT4ZYAZ7O («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factENKXYTMMF4MK : ¬(ContractibleSpace (spF5HYR24GHICP)) :=
  propLogicHSOW4744KAQM _ _ factSZJWFLIVNIAH (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spF5HYR24GHICP)))
private theorem fact746JA7O6H3KK : ¬(TopologyByExample.FixedPointProperty (spF5HYR24GHICP)) :=
  propLogicBTI3WTX5LYSO _ _ factPAUVDA7YZ57K (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spF5HYR24GHICP)))
private theorem factXQHJNW3WZOPJ : ¬(CompactSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact74KCKTKSSJQS : ¬(LocallyCompactSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factWHOKCFHZHN5S : ¬(SigmaCompactSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factBAFTUTJYGLYO : ¬(TopologyByExample.NowhereLocallyCompactSpace (spF5HYR24GHICP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHA2UNB5UQKVP («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factOZSSUCOMMWNY : TopologyByExample.HasIsolatedPoint (spF5HYR24GHICP) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.fact6BHCMRQNJLOF («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factIKP4PDW3DWNL : ¬(TopologyByExample.HomogeneousSpace (spF5HYR24GHICP)) :=
  have _h1262 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1263 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared01.factK4CARY73YC2L Shared01.factIBDRQIKXXKRL («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factEN4WBWY3MS3J : ¬(TopologyByExample.BihomogeneousSpace (spF5HYR24GHICP)) :=
  propLogicHSOW4744KAQM _ _ factIKP4PDW3DWNL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spF5HYR24GHICP)))
private theorem fact3CJ3XJM734IH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spF5HYR24GHICP)) :=
  propLogicHI6W2S3HT4NO _ _ _ _ _ _ _ Shared01.factSVYKKFHJEZ5S Shared01.factIUSZZPVZLBLT Shared01.factEC7ISC5LBEZI Shared01.factGCM5ISQDUGI5 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factJG4QEN3IPHIW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spF5HYR24GHICP)) :=
  propLogicHSOW4744KAQM _ _ factEN4WBWY3MS3J (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spF5HYR24GHICP)))
private theorem factTCUTBYDYLOCC : ¬(TopologyByExample.RigidSpace (spF5HYR24GHICP)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4LOAZ7XPHCP5 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factAFUCAZ45H676 : SecondCountableTopology (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSVYKKFHJEZ5S Shared01.factIUSZZPVZLBLT («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factB5QXGJVQLSE4 : ¬(TopologyByExample.EmbeddableInRealLine (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6MYZIHHCTWOV : ¬(∃ o : LinearOrder (spF5HYR24GHICP), @OrderTopology (spF5HYR24GHICP) _ o.toPreorder) := by
  have h1278 : (SecondCountableTopology (spF5HYR24GHICP)) → (∃ o : LinearOrder (spF5HYR24GHICP), @OrderTopology (spF5HYR24GHICP) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spF5HYR24GHICP)) := by
    clear * -
    let X : Type _ := spF5HYR24GHICP
    intro h1 h2
    let : SecondCountableTopology (spF5HYR24GHICP) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spF5HYR24GHICP))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spF5HYR24GHICP))
  have h1273 : ¬(∃ o : LinearOrder (spF5HYR24GHICP), @OrderTopology (spF5HYR24GHICP) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spF5HYR24GHICP)) (∃ o : LinearOrder (spF5HYR24GHICP), @OrderTopology (spF5HYR24GHICP) _ o.toPreorder) (SecondCountableTopology (spF5HYR24GHICP)) factAFUCAZ45H676 factB5QXGJVQLSE4 h1278
  exact h1273
private theorem fact5BF6BTMIDZPM : ¬(TopologyByExample.DimAtMostOneSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factPIPARELUU2EJ : ¬(TopologyByExample.FiniteDimensionalSpace (spF5HYR24GHICP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factOFNU6NWSVEUT : TopologyByExample.CountableDimensionalSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBKFH3FUBJNF5 Shared01.factQPSU7SUMK5LZ («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factOR42MQCIGAA6 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKQMSWSQCXCP2 Shared01.factN77ET5ENW62D («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factDTXBUEAVJH4G : TopologicalSpace.IsCompletelyMetrizableSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPKNNCNXOI3V3 Shared01.factAZSG2AKP6HRF («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factN6BLQBOYSBMU : TopologicalSpace.SeparableSpace (spF5HYR24GHICP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTS634CBUQCXM Shared01.fact7UGBBLVBYPAB («conditional_rule.sum-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factZB3CNZBP7A7U : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1293 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1294 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicLPSBYM6D73SM _ _ _ Shared01.factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factMGSJA4ISTGSV : ¬(PreconnectedSpace (spU4HVT2L2OTCD)) :=
  have _h1296 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1297 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFV2LFWBCLOWO _ _ _ factZB3CNZBP7A7U («conditional_rule.product-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factGEZHHQG6QNGU : ¬(TopologyByExample.PathPreconnectedSpace (spU4HVT2L2OTCD)) :=
  have _h1300 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1301 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSIWANHW3R2PM («conditional_rule.product-path-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factLDJ5ZUIVGQMO : ¬(LocallyConnectedSpace (spU4HVT2L2OTCD)) :=
  have _h1304 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1305 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.product-locally-connected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factWWRZYPB7CWLB : ¬(TopologyByExample.BiconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h1309 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h1310 : Nonempty (OnePoint ℕ) := conditionYO4W6OLHZPDY
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.fact46ZZDQRL7VW3 («conditional_rule.product-biconnected-factors» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factUYXEVF556LCS : ¬(TopologyByExample.BiconnectedSpace (spU4HVT2L2OTCD)) :=
  have _h1312 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1313 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicJTINVRQPEKBV _ _ _ factWWRZYPB7CWLB («conditional_rule.product-biconnected-factors» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factH3JAO2Q7MQJX : ¬(TopologyByExample.HasDispersionPoint (ℕ × OnePoint ℕ)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.factVPPZLQ4ICURE («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factFOEJTGYK5I6R : ¬(TopologyByExample.HasDispersionPoint (spU4HVT2L2OTCD)) :=
  propLogicJTINVRQPEKBV _ _ _ factH3JAO2Q7MQJX («conditional_rule.product-has-dispersion-point-factors» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factGNF3KRVJCQJ4 : TopologyByExample.TotallyPathDisconnectedSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factEGENOL3BGMX2 Shared01.factKD2KDXNWNKB5 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact3EE5UPYZIFWX : ¬(TotallyDisconnectedSpace (spU4HVT2L2OTCD)) :=
  have _h1322 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1323 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factSYMRYGX2DNWB : ¬(TotallySeparatedSpace (spU4HVT2L2OTCD)) :=
  have _h1326 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1327 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.product-totally-separated» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factQG6V2VAKNTZU : ¬(ZeroDimensionalSpace (spU4HVT2L2OTCD)) :=
  have _h1330 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1331 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factDPAQU3SOTICZ : ¬(TopologyByExample.ScatteredSpace (spU4HVT2L2OTCD)) :=
  have _h1334 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1335 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZIXXVMONW3NC («conditional_rule.product-scattered» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factX4S2I7ZUVUON : ¬(DiscreteTopology (spU4HVT2L2OTCD)) :=
  have _h1338 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicFMFBO3QBI4TO _ _ Shared01.factETSVVFYVPUT3 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact2ZUVXJT4EILP : TopologyByExample.PunctiformSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factOUTMDIGHU36T Shared01.factPGKGM6BUP4AX (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factRTTNVUDONCGZ : Countable (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factHOXYCXMPGV2K Shared01.factLN4ZG2CI54LS (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factWHGQT4ICDZR7 : TopologyByExample.HasCountableDispersionSet (spU4HVT2L2OTCD) :=
  have _h1345 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1346 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicQS2ZUSL6F4H4 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factI2ICZRIEUI2S factRTTNVUDONCGZ Shared01.factIBDRQIKXXKRL («conditional_rule.product-cds-polish-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factKZXYWSPBFWQ4 : ¬(ContractibleSpace (spU4HVT2L2OTCD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKFZ5YE2BU3V7 («conditional_rule.product-contractible» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact4XUE4IRHSWRR : ¬(TopologyByExample.FixedPointProperty (ℕ × OnePoint ℕ)) :=
  propLogicCWHGSQWQXRQ7 _ _ _ Shared01.fact5MDG3442QGXJ («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factQMX7OUQI33US : ¬(TopologyByExample.FixedPointProperty (spU4HVT2L2OTCD)) :=
  propLogicJTINVRQPEKBV _ _ _ fact4XUE4IRHSWRR («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factHDLCYYPTA276 : ¬(CompactSpace (spU4HVT2L2OTCD)) :=
  have _h1355 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1356 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.product-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factIKUBLBZ422PW : ¬(LocallyCompactSpace (spU4HVT2L2OTCD)) :=
  have _h1359 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1360 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factJGI2DEWRL4RY : ¬(SigmaCompactSpace (spU4HVT2L2OTCD)) :=
  have _h1363 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1364 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.product-sigma-compact» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factECGUYCK4NY6A : TopologyByExample.NowhereLocallyCompactSpace (spU4HVT2L2OTCD) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factSH6ETXVLWJPG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact4474RWIFTFJ7 : ¬(TopologyByExample.HasIsolatedPoint (spU4HVT2L2OTCD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXOTS7HPI7XVM («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factMTGXKWZQBMTR : ¬(TopologyByExample.HomogeneousSpace (spU4HVT2L2OTCD)) :=
  have _h1371 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1372 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicGS3PWUSXZLL6 _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factS4A2KAWRQVP5 Shared01.factXL7AENA73XYE Shared01.factIBDRQIKXXKRL («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factEMAIQ2UD6JMP : ¬(TopologyByExample.BihomogeneousSpace (spU4HVT2L2OTCD)) :=
  propLogicHSOW4744KAQM _ _ factMTGXKWZQBMTR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spU4HVT2L2OTCD)))
private theorem factKRUDITZFCVXY : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spU4HVT2L2OTCD)) :=
  have _h1377 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1378 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicO6OISYRUEDUH _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factS4A2KAWRQVP5 Shared01.factSVYKKFHJEZ5S Shared01.factXL7AENA73XYE Shared01.factIBDRQIKXXKRL Shared01.fact7UGBBLVBYPAB («conditional_rule.product-td-connected-symmetry» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact3UJJH5ORMWES : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spU4HVT2L2OTCD)) :=
  propLogicHSOW4744KAQM _ _ factEMAIQ2UD6JMP (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spU4HVT2L2OTCD)))
private theorem factUF77ISPN4GM7 : ¬(TopologyByExample.RigidSpace (spU4HVT2L2OTCD)) :=
  have _h1383 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1384 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact4LOAZ7XPHCP5 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factA2HACNYKLOEZ : SecondCountableTopology (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSVYKKFHJEZ5S Shared01.factIUSZZPVZLBLT (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factG4PQYVYIPX3B : ¬(TopologyByExample.EmbeddableInRealLine (spU4HVT2L2OTCD)) :=
  have _h1390 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1391 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.product-embeddable-in-real-line-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPRBEXEWPVHUP : ¬(∃ o : LinearOrder (spU4HVT2L2OTCD), @OrderTopology (spU4HVT2L2OTCD) _ o.toPreorder) := by
  have h1393 : (SecondCountableTopology (spU4HVT2L2OTCD)) → (∃ o : LinearOrder (spU4HVT2L2OTCD), @OrderTopology (spU4HVT2L2OTCD) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spU4HVT2L2OTCD)) := by
    clear * -
    let X : Type _ := spU4HVT2L2OTCD
    intro h1 h2
    let : SecondCountableTopology (spU4HVT2L2OTCD) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spU4HVT2L2OTCD))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spU4HVT2L2OTCD))
  have h1386 : ¬(∃ o : LinearOrder (spU4HVT2L2OTCD), @OrderTopology (spU4HVT2L2OTCD) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spU4HVT2L2OTCD)) (∃ o : LinearOrder (spU4HVT2L2OTCD), @OrderTopology (spU4HVT2L2OTCD) _ o.toPreorder) (SecondCountableTopology (spU4HVT2L2OTCD)) factA2HACNYKLOEZ factG4PQYVYIPX3B h1393
  exact h1386
private theorem factTW5Q6TFNBQA4 : ¬(TopologyByExample.DimAtMostOneSpace (spU4HVT2L2OTCD)) :=
  have _h1395 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1396 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factPRBLKC43B2VX : ¬(TopologyByExample.FiniteDimensionalSpace (spU4HVT2L2OTCD)) :=
  have _h1399 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  have _h1400 : Nonempty (ℕ × OnePoint ℕ) := condition35K5G4BI2PVC
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.product-finite-dimensional-reflects» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact4CPG2ZDLWVMG : TopologyByExample.CountableDimensionalSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factBKFH3FUBJNF5 Shared01.factQPSU7SUMK5LZ (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factLYHO6WW66X5W : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact3PQJRGBLGRZY Shared01.factZGA4XCTFDWJT (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem factLXUWW3CCVJQI : TopologicalSpace.MetrizableSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact6ZWK5OJLEPOJ factLYHO6WW66X5W (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factPMIHXCD7BEPX : PerfectlyNormalSpace (spU4HVT2L2OTCD) :=
  propLogic2ONNXVYZFURY _ _ factLXUWW3CCVJQI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spU4HVT2L2OTCD)))
private theorem factSX6LQQZJBY63 : CompletelyNormalSpace (spU4HVT2L2OTCD) :=
  propLogicOVQ5B3QYRHE2 _ _ factPMIHXCD7BEPX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (spU4HVT2L2OTCD)))
private theorem factINFOK2AH4LTB : TopologyByExample.WeaklyInfiniteDimensionalSpace (spU4HVT2L2OTCD) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factA2HACNYKLOEZ factSX6LQQZJBY63 fact4CPG2ZDLWVMG (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (spU4HVT2L2OTCD)))
private theorem factXSXHCTU6UXBB : TopologicalSpace.IsCompletelyMetrizableSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factPKNNCNXOI3V3 Shared01.factAZSG2AKP6HRF (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem factQYTZVJFHVKP4 : TopologicalSpace.SeparableSpace (spU4HVT2L2OTCD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factTS634CBUQCXM Shared01.fact7UGBBLVBYPAB (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.CountableErdosStar.Space)) (Y := (ℕ × OnePoint ℕ)))
-- 1000000000000000010000000000000: product(product(hilbert-cube, rational-tangent-disc), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)))) := ⟨factNYZON3D6CZEG, factOZ6ZI2T3B26X, factXG7YHY5J2R7G, factMFOZ6L523HOX, factKMBARKTRPREI, factJSGNCWRINZK5, factTIMOTDA2O3NB, factE7UQ45TFLYY3, factK75JCOAIGONK, factA3M3VKMECQ5I, factDPBY5C4E6UAN, factSBGKJEBWAWEO, fact6V5I6SPMYNQC, factH4JABOVAOKKW, factLYGMK3PWYWWF, factST65VGJ6G4TV, factJ4ISEB54P2HI, factQ4VSFVUYOORG, factOSS3ZZEIAANL, factBSUI4PAUQOS3, factYEMSLY5HRB7W, fact7NGI7OYTBQK5, factBLQCPHZRR2FA, factSU75WSX3V523, factPM65MIFF2G3W, fact4ZSDCJVLELA4, factTRPAPDWXV3BW, factVAY6FUERIDTN, factSIONNS3ZPZS5, fact5RGZ3RLXIUXU, factOELMKQ7Y42HC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (131073 : Nat).testBit i.val) :=
  Core.mk_realises 131073 (dec_true factNYZON3D6CZEG) (dec_false factOZ6ZI2T3B26X) (dec_false factXG7YHY5J2R7G) (dec_false factMFOZ6L523HOX) (dec_false factKMBARKTRPREI) (dec_false factJSGNCWRINZK5) (dec_false factTIMOTDA2O3NB) (dec_false factE7UQ45TFLYY3) (dec_false factK75JCOAIGONK) (dec_false factA3M3VKMECQ5I) (dec_false factDPBY5C4E6UAN) (dec_false factSBGKJEBWAWEO) (dec_false fact6V5I6SPMYNQC) (dec_false factH4JABOVAOKKW) (dec_false factLYGMK3PWYWWF) (dec_false factST65VGJ6G4TV) (dec_false factJ4ISEB54P2HI) (dec_true factQ4VSFVUYOORG) (dec_false factOSS3ZZEIAANL) (dec_false factBSUI4PAUQOS3) (dec_false factYEMSLY5HRB7W) (dec_false fact7NGI7OYTBQK5) (dec_false factBLQCPHZRR2FA) (dec_false factSU75WSX3V523) (dec_false factPM65MIFF2G3W) (dec_false fact4ZSDCJVLELA4) (dec_false factTRPAPDWXV3BW) (dec_false factVAY6FUERIDTN) (dec_false factSIONNS3ZPZS5) (dec_false fact5RGZ3RLXIUXU) (dec_false factOELMKQ7Y42HC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131073 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨fact37TFLK6JE7GW, factZUHVCFD5VWH2⟩, realises10⟩
-- 0010000000000000110100100000000: sum(discrete-naturals, hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyConnectedSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → unitInterval)), @OrderTopology ((ℕ) ⊕ (ℕ → unitInterval)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → unitInterval)))) := ⟨factNJKODUCXNX2A, fact4XUVXKUIWUQ6, factGZZGFEH5BXU3, factURAUQAARSXN4, factRHKR6CZ53ANR, factE5KYSXMEREKY, factIL7SNSO6LIRN, fact3XQP7UZCAJAZ, fact7JVTKRJPOBPN, factN3RC3EZVQYHZ, factROPGULY3KLCC, factPN25G62SL2C2, factQUKCKKKPTWPY, factXKVVQ6GS2I7A, factWGK333D4NFQW, factT2H5OOOC4LFS, factYENYZ4MUCE4Q, fact3LEXTWEDVGFK, fact5VPCFPGIMHFS, factBGXXPKPF7747, factZT4X3XJ4U45N, factKWSATIZ4FUQE, factE46KLFGADAB5, factNJPNAP7AZPPM, factXUVN376PKKBM, factDFS5QPIGL4NE, fact4GDJ4UFMG24V, fact7PULGFGGOGHY, factZOJFW7VQ6LOI, factPGP23C3SMHSE, factDOT4DXWB2LVA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow ((ℕ) ⊕ (ℕ → unitInterval)) = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  Core.mk_realises 4915204 (dec_false factNJKODUCXNX2A) (dec_false fact4XUVXKUIWUQ6) (dec_true factGZZGFEH5BXU3) (dec_false factURAUQAARSXN4) (dec_false factRHKR6CZ53ANR) (dec_false factE5KYSXMEREKY) (dec_false factIL7SNSO6LIRN) (dec_false fact3XQP7UZCAJAZ) (dec_false fact7JVTKRJPOBPN) (dec_false factN3RC3EZVQYHZ) (dec_false factROPGULY3KLCC) (dec_false factPN25G62SL2C2) (dec_false factQUKCKKKPTWPY) (dec_false factXKVVQ6GS2I7A) (dec_false factWGK333D4NFQW) (dec_false factT2H5OOOC4LFS) (dec_true factYENYZ4MUCE4Q) (dec_true fact3LEXTWEDVGFK) (dec_false fact5VPCFPGIMHFS) (dec_true factBGXXPKPF7747) (dec_false factZT4X3XJ4U45N) (dec_false factKWSATIZ4FUQE) (dec_true factE46KLFGADAB5) (dec_false factNJPNAP7AZPPM) (dec_false factXUVN376PKKBM) (dec_false factDFS5QPIGL4NE) (dec_false fact4GDJ4UFMG24V) (dec_false fact7PULGFGGOGHY) (dec_false factZOJFW7VQ6LOI) (dec_false factPGP23C3SMHSE) (dec_false factDOT4DXWB2LVA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4915204 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → unitInterval)), inferInstance, ⟨factMRTDWZORKK4S, factRCNLRYHAVML3⟩, realises43⟩
-- 0000000000000000110100000000011: sum(compact-cubes, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(PreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactCubes) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CompactCubes) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CompactCubes) ⊕ (ℕ))) := ⟨factTGR34K6URFSU, factS2PQBRVNZQ3N, factZ7VZOMGFV3XE, factNDNCJTDMC55L, factAKX24RFG422J, fact4EUBF7RS32RW, fact5KQBA4CF5BYJ, factYUETFQZYR7TW, factDFUQJD7EXMBG, factJK5SWCSWNQXX, factFZKAGNFXUXJS, fact4V56BRHPBRWC, fact4EPUFGX3QVRR, factY5FP3XXDCRG3, factH4Q6V3ZIIBT6, fact6O57ZHGMOH65, factSH7BSIT2VUHV, fact6BOZQMV6UMZK, factKI5XHT5XESAD, factRYZ3F76QJY3B, fact755C3NLONOID, fact4OF7WVN2JJR7, factPPWECLQIIDUV, factLX4GKDENT5UW, fact4FRG4DBIKHK4, factP3IYPPH3H4O5, factSYZJMWZ4IR3O, fact7IYXCFNKGQGA, factEKF5XN5NGT4D, fact5VXMU6CYUHUC, factJKOCW5TJQAC3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.CompactCubes) ⊕ (ℕ)) = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  Core.mk_realises 1611333632 (dec_false factTGR34K6URFSU) (dec_false factS2PQBRVNZQ3N) (dec_false factZ7VZOMGFV3XE) (dec_false factNDNCJTDMC55L) (dec_false factAKX24RFG422J) (dec_false fact4EUBF7RS32RW) (dec_false fact5KQBA4CF5BYJ) (dec_false factYUETFQZYR7TW) (dec_false factDFUQJD7EXMBG) (dec_false factJK5SWCSWNQXX) (dec_false factFZKAGNFXUXJS) (dec_false fact4V56BRHPBRWC) (dec_false fact4EPUFGX3QVRR) (dec_false factY5FP3XXDCRG3) (dec_false factH4Q6V3ZIIBT6) (dec_false fact6O57ZHGMOH65) (dec_true factSH7BSIT2VUHV) (dec_true fact6BOZQMV6UMZK) (dec_false factKI5XHT5XESAD) (dec_true factRYZ3F76QJY3B) (dec_false fact755C3NLONOID) (dec_false fact4OF7WVN2JJR7) (dec_false factPPWECLQIIDUV) (dec_false factLX4GKDENT5UW) (dec_false fact4FRG4DBIKHK4) (dec_false factP3IYPPH3H4O5) (dec_false factSYZJMWZ4IR3O) (dec_false fact7IYXCFNKGQGA) (dec_false factEKF5XN5NGT4D) (dec_true fact5VXMU6CYUHUC) (dec_true factJKOCW5TJQAC3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactCubes) ⊕ (ℕ)), inferInstance, ⟨factKGFS3KEBWZXW, factXOHR25S4MAA7⟩, realises67⟩
-- 0010000000000000010000000000111: product(discrete-naturals, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(PreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((ℕ) × (TopologyByExample.RationalTangentDisc)), @OrderTopology ((ℕ) × (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) × (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) × (TopologyByExample.RationalTangentDisc))) := ⟨factJED5EZTUQUIC, fact6IOQE63HCVW2, factDDYFS2XN7NDM, fact7MK4YISR2PKB, factFFO2PXOCOWVR, fact2RANAUP4PP3K, fact3TMIYYKUJ7RM, factE3NAF4QF2HOT, factGN2B4RXJXZUN, factBLFB3XH73MYO, fact2R72DXUVRXHM, factACGLR5FGI5UM, factPOEEKF25XIMX, factG2OCFORHKI3N, factOK3AD5FHGRUG, fact2MZFPP5R2CP4, factJBGKRUFLDLMF, factB55JSEUNCBQ4, factYHNFPHAYY2FO, factTLCV6X4VGXGQ, factHBFICYZEN6TA, fact37U46HS5RMSE, factC276AYX7HAGH, factTWYYIT5BJPGU, factUYNHH6KNDD4U, factLMOU76QSLTTU, factAYPD5JJXYGY4, factK4SDZLQ4IXEJ, factDL5222B5EHVJ, factGGCKIEE45AZC, factHMIUVW6RTL56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((ℕ) × (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  Core.mk_realises 1879179268 (dec_false factJED5EZTUQUIC) (dec_false fact6IOQE63HCVW2) (dec_true factDDYFS2XN7NDM) (dec_false fact7MK4YISR2PKB) (dec_false factFFO2PXOCOWVR) (dec_false fact2RANAUP4PP3K) (dec_false fact3TMIYYKUJ7RM) (dec_false factE3NAF4QF2HOT) (dec_false factGN2B4RXJXZUN) (dec_false factBLFB3XH73MYO) (dec_false fact2R72DXUVRXHM) (dec_false factACGLR5FGI5UM) (dec_false factPOEEKF25XIMX) (dec_false factG2OCFORHKI3N) (dec_false factOK3AD5FHGRUG) (dec_false fact2MZFPP5R2CP4) (dec_false factJBGKRUFLDLMF) (dec_true factB55JSEUNCBQ4) (dec_false factYHNFPHAYY2FO) (dec_false factTLCV6X4VGXGQ) (dec_false factHBFICYZEN6TA) (dec_false fact37U46HS5RMSE) (dec_false factC276AYX7HAGH) (dec_false factTWYYIT5BJPGU) (dec_false factUYNHH6KNDD4U) (dec_false factLMOU76QSLTTU) (dec_false factAYPD5JJXYGY4) (dec_false factK4SDZLQ4IXEJ) (dec_true factDL5222B5EHVJ) (dec_true factGGCKIEE45AZC) (dec_true factHMIUVW6RTL56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879179268 : Nat).testBit i.val) :=
  ⟨((ℕ) × (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨factF3FXSBXOBLMC, factXO6MLRXK5JIX⟩, realises72⟩
-- 0010000000000000110100000000111: sum(closed-half-plane, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ))) := ⟨factS22E3NVUN4IH, factFA6PYV7PUMO6, factXI2HWIGZN7TN, factREEQHVQHBYCD, factJ3RVX6ISYG4J, factXWWJO7ZUKHKB, factZNYOUU4Q3WV5, factXFZSGBZ4CPFW, factYUMBYRGD4MV5, factYL5KMJQ2THTE, factHWKIWIQMGTWX, factKCRYANELGOIY, factWOZWE6FS5GJD, factHBQ7ZZLBLPD4, factXXJMTJH7W2ER, factIGVPEESDBHMZ, factXUJ4L2JDB4ZD, fact245O3CZOUZPQ, factRKBVDBDEGRBM, factXZPIHG5M3MLT, factD2CVAAUHFENA, fact2ZA6M3VB35TW, factBV7MGZSRKJ63, factB3U6F7NSSRKD, factBPHX3E4IFK7K, factLKLBMRU6FD6V, factCW7YDQT5KZ5C, factBWP6HA7BYNSE, fact4DFPRDZ4SV44, factMVPDF6TWWW3M, fact52CL4L6KW3L3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)) = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  Core.mk_realises 1879769092 (dec_false factS22E3NVUN4IH) (dec_false factFA6PYV7PUMO6) (dec_true factXI2HWIGZN7TN) (dec_false factREEQHVQHBYCD) (dec_false factJ3RVX6ISYG4J) (dec_false factXWWJO7ZUKHKB) (dec_false factZNYOUU4Q3WV5) (dec_false factXFZSGBZ4CPFW) (dec_false factYUMBYRGD4MV5) (dec_false factYL5KMJQ2THTE) (dec_false factHWKIWIQMGTWX) (dec_false factKCRYANELGOIY) (dec_false factWOZWE6FS5GJD) (dec_false factHBQ7ZZLBLPD4) (dec_false factXXJMTJH7W2ER) (dec_false factIGVPEESDBHMZ) (dec_true factXUJ4L2JDB4ZD) (dec_true fact245O3CZOUZPQ) (dec_false factRKBVDBDEGRBM) (dec_true factXZPIHG5M3MLT) (dec_false factD2CVAAUHFENA) (dec_false fact2ZA6M3VB35TW) (dec_false factBV7MGZSRKJ63) (dec_false factB3U6F7NSSRKD) (dec_false factBPHX3E4IFK7K) (dec_false factLKLBMRU6FD6V) (dec_false factCW7YDQT5KZ5C) (dec_false factBWP6HA7BYNSE) (dec_true fact4DFPRDZ4SV44) (dec_true factMVPDF6TWWW3M) (dec_true fact52CL4L6KW3L3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879769092 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) ⊕ (ℕ)), inferInstance, ⟨factBYABB2OGSV6B, factHVSTZ4QLDLAL⟩, realises83⟩
-- 0000010000000000110000000001111: sum(product(cantor-set, discrete-naturals), pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(PreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factPANAY3LQ3GJB, fact5JNQOGFXSGML, factUF3XWRS2YNVZ, factJDAYQ3HPU6GI, factVEJA4HG7REIJ, factMT4XGA6QPSNA, factVWEAIEY64FKL, factPXOFC74X4GXU, factJCG2YW3FUNAA, factEBXTULIY2L56, factBJYVKNP3LR4F, factLKWNMNMPAFKK, factVY7JQBY6Q4FY, factYKY7H36RPJHG, factDL77WKPYGPD5, factKDCFVVORH54M, factHTAYXDFLMP7I, factEJHTFYQNUF32, factWAZLN2RTRE5M, fact7E642GCKBAR3, factPYHPZGKLIH6L, factP5M6XFHDDRQ5, factM5R4CRJIRXBW, factANHXCP7YSAJI, factQDZFCH66HEVA, factW5MRHVKC3KZW, factRCOP62PDIRH4, factJZHDOMK3KQW5, factPLPK56MAT467, fact7TOHXY4MHJXA, factRPHZOIPYJKM7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  Core.mk_realises 2013462560 (dec_false factPANAY3LQ3GJB) (dec_false fact5JNQOGFXSGML) (dec_false factUF3XWRS2YNVZ) (dec_false factJDAYQ3HPU6GI) (dec_false factVEJA4HG7REIJ) (dec_true factMT4XGA6QPSNA) (dec_false factVWEAIEY64FKL) (dec_false factPXOFC74X4GXU) (dec_false factJCG2YW3FUNAA) (dec_false factEBXTULIY2L56) (dec_false factBJYVKNP3LR4F) (dec_false factLKWNMNMPAFKK) (dec_false factVY7JQBY6Q4FY) (dec_false factYKY7H36RPJHG) (dec_false factDL77WKPYGPD5) (dec_false factKDCFVVORH54M) (dec_true factHTAYXDFLMP7I) (dec_true factEJHTFYQNUF32) (dec_false factWAZLN2RTRE5M) (dec_false fact7E642GCKBAR3) (dec_false factPYHPZGKLIH6L) (dec_false factP5M6XFHDDRQ5) (dec_false factM5R4CRJIRXBW) (dec_false factANHXCP7YSAJI) (dec_false factQDZFCH66HEVA) (dec_false factW5MRHVKC3KZW) (dec_false factRCOP62PDIRH4) (dec_true factJZHDOMK3KQW5) (dec_true factPLPK56MAT467) (dec_true fact7TOHXY4MHJXA) (dec_true factRPHZOIPYJKM7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013462560 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factVOC44YQUFGRO, factMKIJ3B7GPZQF⟩, realises112⟩
-- 0000000000001000110000000001111: sum(cantor-set, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨factQNAIJZZLIJY6, factXE43MPX5AIYR, fact6HKJLG66RDWJ, factF7WN3NL2VYTK, factIMSMQFH7Q6KE, factV4OTU6PK6WCA, factMZSVE3WL2GRP, fact5BYUCBXZBWGS, factYS3H5AS67NON, factPID7LYNDTVTL, fact2VY52GM7QBVC, factZFRPUWNJKY3D, factK6IWXVRMFBXL, factDL7B63ILXW32, factYWZOWDREFOWB, factG2UJHPVH45VR, factEJR6EOO3BTCA, factVEIHR5JA4Q3K, factDBV3MHONLAWM, factKFL74I557URU, factNJJIXXIDIVAV, fact3EHGQRDU5SRD, factWYJC6RTPHNCG, factGNWK4RGMSNK5, fact3S5KBBEM77KA, fact2DAZRJW5V3OK, factV2DLHHG7WKMA, factGKLGPNKGWW7G, factJHJPYATMIXR3, fact4EFY35GRTUUJ, factVYJJVK25T5NS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  Core.mk_realises 2013466624 (dec_false factQNAIJZZLIJY6) (dec_false factXE43MPX5AIYR) (dec_false fact6HKJLG66RDWJ) (dec_false factF7WN3NL2VYTK) (dec_false factIMSMQFH7Q6KE) (dec_false factV4OTU6PK6WCA) (dec_false factMZSVE3WL2GRP) (dec_false fact5BYUCBXZBWGS) (dec_false factYS3H5AS67NON) (dec_false factPID7LYNDTVTL) (dec_false fact2VY52GM7QBVC) (dec_false factZFRPUWNJKY3D) (dec_true factK6IWXVRMFBXL) (dec_false factDL7B63ILXW32) (dec_false factYWZOWDREFOWB) (dec_false factG2UJHPVH45VR) (dec_true factEJR6EOO3BTCA) (dec_true factVEIHR5JA4Q3K) (dec_false factDBV3MHONLAWM) (dec_false factKFL74I557URU) (dec_false factNJJIXXIDIVAV) (dec_false fact3EHGQRDU5SRD) (dec_false factWYJC6RTPHNCG) (dec_false factGNWK4RGMSNK5) (dec_false fact3S5KBBEM77KA) (dec_false fact2DAZRJW5V3OK) (dec_false factV2DLHHG7WKMA) (dec_true factGKLGPNKGWW7G) (dec_true factJHJPYATMIXR3) (dec_true fact4EFY35GRTUUJ) (dec_true factVYJJVK25T5NS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013466624 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨factSRPBFZOOUW47, fact2PO26TEWJXZJ⟩, realises113⟩
-- 0000010000000001110000000001111: sum(cantor-set, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨fact5LRBUO2LCP6Q, factGI7YP5PBQ2SM, fact4MFVAQXVHWQ6, factKENNKVD3BVZY, factCXBXVRMD6RJ5, factDDE5UJMVKVFT, fact66CWDZCJANZ7, fact2CJS2U4WZEC2, factM7X6K6HOR2QX, factLAFD6H5U4EPH, factL4Y3W6HWRAZA, factT5VC3LL7YLJ7, factGXJVOVCUPX4U, factJCLNE5GUYH4O, factXB4CLPVG3QY5, factDBYQ66S3TL7F, factBVNOCQV66DIX, factFIUNJPIS26BM, factS3ZIJXZPGTOA, fact5VCSJTI4YIGZ, factRQFJSLPQYCIN, factEJAQKYX247IE, factTTNAMTNURTYX, factAQOOSXYA5KZI, fact3V4XFFYZZGLJ, factMVG2FOEZMJBO, factMWDCYEGMXOLM, factO24TI3ESRLWH, factYN2ZQOPZVEZ4, factJOF46CYETDKA, factOQDBLSUCOCCC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  Core.mk_realises 2013495328 (dec_false fact5LRBUO2LCP6Q) (dec_false factGI7YP5PBQ2SM) (dec_false fact4MFVAQXVHWQ6) (dec_false factKENNKVD3BVZY) (dec_false factCXBXVRMD6RJ5) (dec_true factDDE5UJMVKVFT) (dec_false fact66CWDZCJANZ7) (dec_false fact2CJS2U4WZEC2) (dec_false factM7X6K6HOR2QX) (dec_false factLAFD6H5U4EPH) (dec_false factL4Y3W6HWRAZA) (dec_false factT5VC3LL7YLJ7) (dec_false factGXJVOVCUPX4U) (dec_false factJCLNE5GUYH4O) (dec_false factXB4CLPVG3QY5) (dec_true factDBYQ66S3TL7F) (dec_true factBVNOCQV66DIX) (dec_true factFIUNJPIS26BM) (dec_false factS3ZIJXZPGTOA) (dec_false fact5VCSJTI4YIGZ) (dec_false factRQFJSLPQYCIN) (dec_false factEJAQKYX247IE) (dec_false factTTNAMTNURTYX) (dec_false factAQOOSXYA5KZI) (dec_false fact3V4XFFYZZGLJ) (dec_false factMVG2FOEZMJBO) (dec_false factMWDCYEGMXOLM) (dec_true factO24TI3ESRLWH) (dec_true factYN2ZQOPZVEZ4) (dec_true factJOF46CYETDKA) (dec_true factOQDBLSUCOCCC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495328 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factBAZVLNZB3ERV, factDFHZAG4ZDOK5⟩, realises116⟩
-- 0010000000001000110100000001111: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) := ⟨fact27OEVUT4K334, factO634CUQTNX4W, factNYOMLXJJQE5U, factJQVITTTST3BI, fact5Q2SOBHCTQTK, factM4X4FSFQ3WHB, fact53AH3NSSRR5Z, factNMBLQ2GYVHP5, fact7OOYE6ESSEVY, factKD5YBUMAJFYV, factSHOD5GNJDRI7, fact3W7LUGX2Z23J, fact5RFOH7CNR7TH, factQUQD3QRETI2T, factQXXM2HZLYHCI, factGM2SUR5TCZ4G, factQLR2QJIJ3ZR6, factHUPU7ZLWPM6I, factTDM5NVMO2KYT, fact37NY32RGFBC6, factGHFYLGAEHIHA, factNE7PUE5PAYOX, factLVGQBSJXU7K4, factUWCTUBNE2TDN, factGOYCARJO7WQC, factRI3KAL6VDAVQ, factPIBE5ZY7L5Z7, fact7WSDXNX2D2N6, factKSOMF57GEJOX, factD7EEFI2V5YOU, factVMHFV2RJFQ3O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  Core.mk_realises 2013990916 (dec_false fact27OEVUT4K334) (dec_false factO634CUQTNX4W) (dec_true factNYOMLXJJQE5U) (dec_false factJQVITTTST3BI) (dec_false fact5Q2SOBHCTQTK) (dec_false factM4X4FSFQ3WHB) (dec_false fact53AH3NSSRR5Z) (dec_false factNMBLQ2GYVHP5) (dec_false fact7OOYE6ESSEVY) (dec_false factKD5YBUMAJFYV) (dec_false factSHOD5GNJDRI7) (dec_false fact3W7LUGX2Z23J) (dec_true fact5RFOH7CNR7TH) (dec_false factQUQD3QRETI2T) (dec_false factQXXM2HZLYHCI) (dec_false factGM2SUR5TCZ4G) (dec_true factQLR2QJIJ3ZR6) (dec_true factHUPU7ZLWPM6I) (dec_false factTDM5NVMO2KYT) (dec_true fact37NY32RGFBC6) (dec_false factGHFYLGAEHIHA) (dec_false factNE7PUE5PAYOX) (dec_false factLVGQBSJXU7K4) (dec_false factUWCTUBNE2TDN) (dec_false factGOYCARJO7WQC) (dec_false factRI3KAL6VDAVQ) (dec_false factPIBE5ZY7L5Z7) (dec_true fact7WSDXNX2D2N6) (dec_true factKSOMF57GEJOX) (dec_true factD7EEFI2V5YOU) (dec_true factVMHFV2RJFQ3O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990916 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, ⟨factJDUUZ4KG36QI, factEEU3577PD4G3⟩, realises137⟩
-- 1110000000001100110000001001111: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (LocallyConnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite) ∧ (ContractibleSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (LocallyCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (SigmaCompactSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite) := ⟨Shared01.factOWQD2UW4V7ER, Shared01.factDE4FV4DAZ443, Shared01.factP4GEKBKPIQH4, factEPCZPYRZABEX, factLQWOXMNMINK5, Shared01.factDHMRKGDYTXMA, Shared01.factU3RVIWOTOW3R, Shared01.factY42TUINYXXL3, Shared01.factJEBD6GUYW6AQ, Shared01.factUFX554VZWR46, Shared01.factKQ7V5K6DEPVM, Shared01.factMD4H4PJVTGBX, Shared01.factTRULF2ZH6VJU, Shared01.factOPB4EI3TOZ66, Shared01.factUOF42N37FY5Z, Shared01.factBOUAPUXFDJCB, Shared01.factVYSCROMUNY7X, Shared01.factE6FUZGPZFESN, fact6FT3H7S7TATE, fact6ZK5UQVYNU3M, factSWLZUM3YVLJA, factIJHJPDBAICYW, Shared01.factIOEO3TVNVT5J, factSPRIZRZZBXM5, Shared01.fact4WSYKLXBZIHL, Shared01.factLTJYJWAOQKXH, Shared01.factJUEEDXPLXSWP, Shared01.fact44LDGT4JP3X7, Shared01.factM27MUY4A7XQX, Shared01.factBVOGPWDKN62W, Shared01.factVUJMG3N4YNPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  Core.mk_realises 2030252039 (dec_true Shared01.factOWQD2UW4V7ER) (dec_true Shared01.factDE4FV4DAZ443) (dec_true Shared01.factP4GEKBKPIQH4) (dec_false factEPCZPYRZABEX) (dec_false factLQWOXMNMINK5) (dec_false Shared01.factDHMRKGDYTXMA) (dec_false Shared01.factU3RVIWOTOW3R) (dec_false Shared01.factY42TUINYXXL3) (dec_false Shared01.factJEBD6GUYW6AQ) (dec_false Shared01.factUFX554VZWR46) (dec_false Shared01.factKQ7V5K6DEPVM) (dec_false Shared01.factMD4H4PJVTGBX) (dec_true Shared01.factTRULF2ZH6VJU) (dec_true Shared01.factOPB4EI3TOZ66) (dec_false Shared01.factUOF42N37FY5Z) (dec_false Shared01.factBOUAPUXFDJCB) (dec_true Shared01.factVYSCROMUNY7X) (dec_true Shared01.factE6FUZGPZFESN) (dec_false fact6FT3H7S7TATE) (dec_false fact6ZK5UQVYNU3M) (dec_false factSWLZUM3YVLJA) (dec_false factIJHJPDBAICYW) (dec_false Shared01.factIOEO3TVNVT5J) (dec_false factSPRIZRZZBXM5) (dec_true Shared01.fact4WSYKLXBZIHL) (dec_false Shared01.factLTJYJWAOQKXH) (dec_false Shared01.factJUEEDXPLXSWP) (dec_true Shared01.fact44LDGT4JP3X7) (dec_true Shared01.factM27MUY4A7XQX) (dec_true Shared01.factBVOGPWDKN62W) (dec_true Shared01.factVUJMG3N4YNPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030252039 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, ⟨Shared01.factPVIOK2PCUB2S, Shared01.fact3NJMOD33LRSJ⟩, realises154⟩
-- 0000011110011001110100000111111: sum(cantor-set, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TotallySeparatedSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (SigmaCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ))))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (ℕ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (ℕ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (ℕ)))) := ⟨factCPNT2WSQPOUS, factVYCDK65BNAYH, factMFWZ3AJKP46K, factZBUPEZTH5UXO, factNOTC6UIVMWTN, factT2477BE3YBSK, factMCAM5MGA7LSX, factBLECKR2UKABF, factZ2MZSE47LT57, factRXYS5MHL2DGX, fact53ZRZNFOGX2B, fact3HE7PEZK4ZLO, factLBXKHPODXNG5, fact6SSETSFPEU7H, factPKBPXIZD6LKW, fact56CCUAYNCDK2, fact5OCF6NKDT7VO, factUT7LTCQH54BY, factRPMCZGSRWCLZ, factJ7J36473BJKL, factPUASFBIWEVI3, factCKTW33UDFMYQ, factAC2R5TC3VBY7, factRU2NCNL6XCMJ, factHNK3XCFW2WZA, factTWJWGJTKZTAR, factNFBY36JUL227, fact3NB4ZZMS4GPC, factHAJ2PQQ762G2, factXC4XRJNLPDAK, factW66HCUYP2JLB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (ℕ))) = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  Core.mk_realises 2114689504 (dec_false factCPNT2WSQPOUS) (dec_false factVYCDK65BNAYH) (dec_false factMFWZ3AJKP46K) (dec_false factZBUPEZTH5UXO) (dec_false factNOTC6UIVMWTN) (dec_true factT2477BE3YBSK) (dec_true factMCAM5MGA7LSX) (dec_true factBLECKR2UKABF) (dec_true factZ2MZSE47LT57) (dec_false factRXYS5MHL2DGX) (dec_false fact53ZRZNFOGX2B) (dec_true fact3HE7PEZK4ZLO) (dec_true factLBXKHPODXNG5) (dec_false fact6SSETSFPEU7H) (dec_false factPKBPXIZD6LKW) (dec_true fact56CCUAYNCDK2) (dec_true fact5OCF6NKDT7VO) (dec_true factUT7LTCQH54BY) (dec_false factRPMCZGSRWCLZ) (dec_true factJ7J36473BJKL) (dec_false factPUASFBIWEVI3) (dec_false factCKTW33UDFMYQ) (dec_false factAC2R5TC3VBY7) (dec_false factRU2NCNL6XCMJ) (dec_false factHNK3XCFW2WZA) (dec_true factTWJWGJTKZTAR) (dec_true factNFBY36JUL227) (dec_true fact3NB4ZZMS4GPC) (dec_true factHAJ2PQQ762G2) (dec_true factXC4XRJNLPDAK) (dec_true factW66HCUYP2JLB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114689504 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (ℕ))), inferInstance, ⟨factTS236FUZSHCQ, factFF3GQYIHTCED⟩, realises174⟩
-- 0000011110011000110011110111111: product(cantor-set, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (¬(PreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallyDisconnectedSpace ((ℕ → Bool) × (ℕ))) ∧ (TotallySeparatedSpace ((ℕ → Bool) × (ℕ))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (ℕ))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (ℕ)))) ∧ (¬(CompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (ℕ))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (ℕ)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) × (ℕ)), @OrderTopology ((ℕ → Bool) × (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (ℕ))) := ⟨factWGFAE7IXBCC5, factND46NQQEWJRY, Shared01.factNBY4KUKO3JP4, factYOLCSJP3U5XN, fact2IA5SU6P2JRR, factK4UQ2FXOK6PP, Shared01.factYMNPQ3AVDKK4, factJIFUU25U4HM7, Shared01.factDWESPWWKZHSU, Shared01.factQ7TDSWSLYPSY, Shared01.factCEGEIJM4KEDV, factYBYOHM4BTZUW, factEQOJJX7AEJCB, factKDQEWQANQMMF, factXL3CLMXCO6NL, Shared01.fact3G5X7SHKJ2SD, Shared01.factE3LP2B6PM57H, Shared01.factRLTR7JEXYFPC, Shared01.factMAALP3RX3G2Q, Shared01.factX7RQICGJANWX, factSRTGJUMSXJ5I, factUMHTRVKCBNJD, Shared01.factKQUKIKJXHUD7, factRYSVYNJXQE77, Shared01.factP2I7J455T5AA, factOJFNUMPB23DV, factXMNFJXYFVZZM, Shared01.fact2DBZUBWZTTWJ, Shared01.factOLUPXXK5LMIY, Shared01.factKWLNQWTXZMUU, Shared01.factDOMPOONA24JR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((ℕ → Bool) × (ℕ)) = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  Core.mk_realises 2129861088 (dec_false factWGFAE7IXBCC5) (dec_false factND46NQQEWJRY) (dec_false Shared01.factNBY4KUKO3JP4) (dec_false factYOLCSJP3U5XN) (dec_false fact2IA5SU6P2JRR) (dec_true factK4UQ2FXOK6PP) (dec_true Shared01.factYMNPQ3AVDKK4) (dec_true factJIFUU25U4HM7) (dec_true Shared01.factDWESPWWKZHSU) (dec_false Shared01.factQ7TDSWSLYPSY) (dec_false Shared01.factCEGEIJM4KEDV) (dec_true factYBYOHM4BTZUW) (dec_true factEQOJJX7AEJCB) (dec_false factKDQEWQANQMMF) (dec_false factXL3CLMXCO6NL) (dec_false Shared01.fact3G5X7SHKJ2SD) (dec_true Shared01.factE3LP2B6PM57H) (dec_true Shared01.factRLTR7JEXYFPC) (dec_false Shared01.factMAALP3RX3G2Q) (dec_false Shared01.factX7RQICGJANWX) (dec_true factSRTGJUMSXJ5I) (dec_true factUMHTRVKCBNJD) (dec_true Shared01.factKQUKIKJXHUD7) (dec_true factRYSVYNJXQE77) (dec_false Shared01.factP2I7J455T5AA) (dec_true factOJFNUMPB23DV) (dec_true factXMNFJXYFVZZM) (dec_true Shared01.fact2DBZUBWZTTWJ) (dec_true Shared01.factOLUPXXK5LMIY) (dec_true Shared01.factKWLNQWTXZMUU) (dec_true Shared01.factDOMPOONA24JR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129861088 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (ℕ)), inferInstance, ⟨Shared01.factDHIEE6Z24UTN, Shared01.factCXCBKLNCSJU5⟩, realises183⟩
-- 0000010000000000110100000000000: sum(discrete-naturals, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness205 : (¬(PreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (LocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨factSUT6BKIGZQHE, factJ2TO2ZKJNJA6, factYPUDVVSHCPS2, fact24LDHXA55FSN, factOCULEQIPVZNS, factJ2SFC4XZPV4N, factUMLFV4MA5WSZ, fact3LLFJWHVKGYM, factGO3Y6YPUF3CD, fact6L4TWN3EYQNI, factP5WZU5OQBZZL, factYQUIIO65LSKM, factKN2C6Q6EJZRQ, factQDVYAP6O7BU4, factGHIRS74UIHML, fact4N7NUTBRQ3GJ, fact5RF2ML546KN3, fact7A7M2OR3NBR2, factFWD5FFOMXRDV, factSQTJ3VT6GRIC, fact3XVI47OQNOO5, factJG4TPF4QXACG, factM5SE47VSMR3E, factXCBVT4V5QCJK, factKVUY4Y4YI7WA, factKQRVLTDM4QQX, factLYAPW3726AN4, factR4ASAGGKEF2X, factWGMXAOHFZTXD, factSM7MSCHK572N, factFZUNABH2EAAB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises205 : Core.studyRow ((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (720928 : Nat).testBit i.val) :=
  Core.mk_realises 720928 (dec_false factSUT6BKIGZQHE) (dec_false factJ2TO2ZKJNJA6) (dec_false factYPUDVVSHCPS2) (dec_false fact24LDHXA55FSN) (dec_false factOCULEQIPVZNS) (dec_true factJ2SFC4XZPV4N) (dec_false factUMLFV4MA5WSZ) (dec_false fact3LLFJWHVKGYM) (dec_false factGO3Y6YPUF3CD) (dec_false fact6L4TWN3EYQNI) (dec_false factP5WZU5OQBZZL) (dec_false factYQUIIO65LSKM) (dec_false factKN2C6Q6EJZRQ) (dec_false factQDVYAP6O7BU4) (dec_false factGHIRS74UIHML) (dec_false fact4N7NUTBRQ3GJ) (dec_true fact5RF2ML546KN3) (dec_true fact7A7M2OR3NBR2) (dec_false factFWD5FFOMXRDV) (dec_true factSQTJ3VT6GRIC) (dec_false fact3XVI47OQNOO5) (dec_false factJG4TPF4QXACG) (dec_false factM5SE47VSMR3E) (dec_false factXCBVT4V5QCJK) (dec_false factKVUY4Y4YI7WA) (dec_false factKQRVLTDM4QQX) (dec_false factLYAPW3726AN4) (dec_false factR4ASAGGKEF2X) (dec_false factWGMXAOHFZTXD) (dec_false factSM7MSCHK572N) (dec_false factFZUNABH2EAAB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (720928 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factO3BETJMEB4IZ, factCCQ3THV63US2⟩, realises205⟩
-- 0000010000000000110000000000000: sum(sum(product(cantor-set, discrete-naturals), pseudo-arc), sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness209 : (¬(PreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (LocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (SigmaCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), @OrderTopology ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))))) := ⟨factVCD3HD2Z7IIP, factZ4SUTPTMAI3E, factPN47HHTCEIAI, fact7NSUIQJ73ND7, factHRJ2IYCTKGQ3, factM4JNY5MAWE4G, factEPR7LI42QGRD, factWIS5X3CCKZBB, factW4NUZ6VTLK6Y, factXCE7I3ZYKPBN, factMXP5LNIWTNMF, factLHKXERLOMHFS, factDEUDDTIIQNHW, factPN7EWSDDFVDH, factZWC3ZB5BIJIX, factHRW33VHOJUOH, factEVCLDOCEWGA3, factGPY7IUKHQVRU, factAZ3LPFG37BHI, fact7OFC45CWGNJY, factAB3O5IR6TTUR, factZG6WPLD5QR2I, factO53OOLLU37M3, fact7A76M7WHB3TK, factYS4RMAYAFU6X, fact5B4XKVT26F4U, fact3SSM4YYP5ADN, factICVFSGMPPBOA, factEB4L73256NDN, factIZHJ76A32O54, factQBOJCNO4EUQY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises209 : Core.studyRow ((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) = (fun i ↦ (196640 : Nat).testBit i.val) :=
  Core.mk_realises 196640 (dec_false factVCD3HD2Z7IIP) (dec_false factZ4SUTPTMAI3E) (dec_false factPN47HHTCEIAI) (dec_false fact7NSUIQJ73ND7) (dec_false factHRJ2IYCTKGQ3) (dec_true factM4JNY5MAWE4G) (dec_false factEPR7LI42QGRD) (dec_false factWIS5X3CCKZBB) (dec_false factW4NUZ6VTLK6Y) (dec_false factXCE7I3ZYKPBN) (dec_false factMXP5LNIWTNMF) (dec_false factLHKXERLOMHFS) (dec_false factDEUDDTIIQNHW) (dec_false factPN7EWSDDFVDH) (dec_false factZWC3ZB5BIJIX) (dec_false factHRW33VHOJUOH) (dec_true factEVCLDOCEWGA3) (dec_true factGPY7IUKHQVRU) (dec_false factAZ3LPFG37BHI) (dec_false fact7OFC45CWGNJY) (dec_false factAB3O5IR6TTUR) (dec_false factZG6WPLD5QR2I) (dec_false factO53OOLLU37M3) (dec_false fact7A76M7WHB3TK) (dec_false factYS4RMAYAFU6X) (dec_false fact5B4XKVT26F4U) (dec_false fact3SSM4YYP5ADN) (dec_false factICVFSGMPPBOA) (dec_false factEB4L73256NDN) (dec_false factIZHJ76A32O54) (dec_false factQBOJCNO4EUQY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (196640 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) ⊕ ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))), inferInstance, ⟨factAGPXUTOX6DYR, factDGF72IMTX4WA⟩, realises209⟩
-- 0000010000000000000000000000011: sum(countable-dimensional-erdos-star, pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) := ⟨factQPTVBECRVUZR, factTOUKSN7F5ZRI, fact7D6EOUXCEXW7, factVDHLRGFJZESH, factB3EWP7ND3C5N, factDRXPW2IHBVJU, factMXJLVUZI7TBW, factHIBB6BS57Z4N, factBDDJYGILUXUC, factL2IT7RVZUM2O, fact67E47PEVLYJ5, factGJGU2TV4ERIC, factSHH7LMFBDW3U, factGN73MEG4CYWX, factUOWRZANYTC6P, factNLD2DXCFCZMU, factX2R4TDPKP7XT, fact3YFPOCBDRA3I, factGQC4BDE2IQ2Z, factNKDPS4ADOF32, factTQ2SD52P2GRE, factZZSDIAD5J42M, factNKR2QWO7PU67, factBMCYH4FXN6QF, factLUO2ADQZMMPT, factUTZT2QBECDDS, factF6NLJABF274N, factAS3EG6GVCBGR, factQTSVG6RB62WK, factLIUZZ3ENZ5PP, fact6WTI76EQIJ4J⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (1610612768 : Nat).testBit i.val) :=
  Core.mk_realises 1610612768 (dec_false factQPTVBECRVUZR) (dec_false factTOUKSN7F5ZRI) (dec_false fact7D6EOUXCEXW7) (dec_false factVDHLRGFJZESH) (dec_false factB3EWP7ND3C5N) (dec_true factDRXPW2IHBVJU) (dec_false factMXJLVUZI7TBW) (dec_false factHIBB6BS57Z4N) (dec_false factBDDJYGILUXUC) (dec_false factL2IT7RVZUM2O) (dec_false fact67E47PEVLYJ5) (dec_false factGJGU2TV4ERIC) (dec_false factSHH7LMFBDW3U) (dec_false factGN73MEG4CYWX) (dec_false factUOWRZANYTC6P) (dec_false factNLD2DXCFCZMU) (dec_false factX2R4TDPKP7XT) (dec_false fact3YFPOCBDRA3I) (dec_false factGQC4BDE2IQ2Z) (dec_false factNKDPS4ADOF32) (dec_false factTQ2SD52P2GRE) (dec_false factZZSDIAD5J42M) (dec_false factNKR2QWO7PU67) (dec_false factBMCYH4FXN6QF) (dec_false factLUO2ADQZMMPT) (dec_false factUTZT2QBECDDS) (dec_false factF6NLJABF274N) (dec_false factAS3EG6GVCBGR) (dec_false factQTSVG6RB62WK) (dec_true factLIUZZ3ENZ5PP) (dec_true fact6WTI76EQIJ4J)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨factVHAAYCORNTBK, factGLKTRZNC2VCF⟩, realises246⟩
-- 0000010000001000000000000000011: sum(arcless-hereditarily-decomposable-continuum, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨factNYFVOWPOG7NA, factGE6T5HAPS6Q6, fact5UH57KF2KYPC, factIIVTCTR6EHW3, fact4VWTDCP2XV6D, factH7USMQLGPU2A, factUZ43NFXT2SWC, factCF37SAH6IES2, fact7ZUVCB5FI6RH, factDP6XBLJJXL6X, fact7QKKBFIWVEAH, factYJWYBQO4BTBJ, factI7DMV4DFS2Z7, factGQXHIXUQPEFG, factEPVABOKUJPVY, factC2ATZMR2NKKL, factDXS2JUKLLFD3, factFRPKGPPGWFPL, factFSCGVGFRNPKP, factOBYNFV2KNV2W, factQXSUHU3XP5L7, fact76J3CHAQCCOD, factFZL7BPJ3USUI, factH4T7MVROWDXK, factYEBBIANYWVA5, factHFHVZA6LAXLO, fact7QXRTLED7JAU, factFQQ2BAWEI6IW, fact2PGUDH5H4CGN, factDHNC7YTS7NUM, factSL35T6DAHHEB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610616864 : Nat).testBit i.val) :=
  Core.mk_realises 1610616864 (dec_false factNYFVOWPOG7NA) (dec_false factGE6T5HAPS6Q6) (dec_false fact5UH57KF2KYPC) (dec_false factIIVTCTR6EHW3) (dec_false fact4VWTDCP2XV6D) (dec_true factH7USMQLGPU2A) (dec_false factUZ43NFXT2SWC) (dec_false factCF37SAH6IES2) (dec_false fact7ZUVCB5FI6RH) (dec_false factDP6XBLJJXL6X) (dec_false fact7QKKBFIWVEAH) (dec_false factYJWYBQO4BTBJ) (dec_true factI7DMV4DFS2Z7) (dec_false factGQXHIXUQPEFG) (dec_false factEPVABOKUJPVY) (dec_false factC2ATZMR2NKKL) (dec_false factDXS2JUKLLFD3) (dec_false factFRPKGPPGWFPL) (dec_false factFSCGVGFRNPKP) (dec_false factOBYNFV2KNV2W) (dec_false factQXSUHU3XP5L7) (dec_false fact76J3CHAQCCOD) (dec_false factFZL7BPJ3USUI) (dec_false factH4T7MVROWDXK) (dec_false factYEBBIANYWVA5) (dec_false factHFHVZA6LAXLO) (dec_false fact7QXRTLED7JAU) (dec_false factFQQ2BAWEI6IW) (dec_false fact2PGUDH5H4CGN) (dec_true factDHNC7YTS7NUM) (dec_true factSL35T6DAHHEB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610616864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨fact4XPJ3KYKAAYY, factZLUNZDO5WSHM⟩, realises249⟩
-- 0000010000011000000100000000011: sum(countable-dimensional-erdos-star, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ))) := ⟨factPAUVDA7YZ57K, factSZJWFLIVNIAH, factLH42C4P7A5S7, factEOMSV3AUYZQW, factZPI3HSKJFA3O, factZJG32KXNAER6, factJ53DW6Q74X62, factPIDUXCZ77MDC, factFBJMAW4UGDGB, fact34BOUUDJVMMO, factKMBFKAVG62AJ, fact4T3GOU5LFYHX, fact6WFJ4FRVISHG, factENKXYTMMF4MK, fact746JA7O6H3KK, factXQHJNW3WZOPJ, fact74KCKTKSSJQS, factWHOKCFHZHN5S, factBAFTUTJYGLYO, factOZSSUCOMMWNY, factIKP4PDW3DWNL, factEN4WBWY3MS3J, fact3CJ3XJM734IH, factJG4QEN3IPHIW, factTCUTBYDYLOCC, fact6MYZIHHCTWOV, factB5QXGJVQLSE4, fact5BF6BTMIDZPM, factPIPARELUU2EJ, factOFNU6NWSVEUT, factOR42MQCIGAA6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)) = (fun i ↦ (1611143200 : Nat).testBit i.val) :=
  Core.mk_realises 1611143200 (dec_false factPAUVDA7YZ57K) (dec_false factSZJWFLIVNIAH) (dec_false factLH42C4P7A5S7) (dec_false factEOMSV3AUYZQW) (dec_false factZPI3HSKJFA3O) (dec_true factZJG32KXNAER6) (dec_false factJ53DW6Q74X62) (dec_false factPIDUXCZ77MDC) (dec_false factFBJMAW4UGDGB) (dec_false fact34BOUUDJVMMO) (dec_false factKMBFKAVG62AJ) (dec_true fact4T3GOU5LFYHX) (dec_true fact6WFJ4FRVISHG) (dec_false factENKXYTMMF4MK) (dec_false fact746JA7O6H3KK) (dec_false factXQHJNW3WZOPJ) (dec_false fact74KCKTKSSJQS) (dec_false factWHOKCFHZHN5S) (dec_false factBAFTUTJYGLYO) (dec_true factOZSSUCOMMWNY) (dec_false factIKP4PDW3DWNL) (dec_false factEN4WBWY3MS3J) (dec_false fact3CJ3XJM734IH) (dec_false factJG4QEN3IPHIW) (dec_false factTCUTBYDYLOCC) (dec_false fact6MYZIHHCTWOV) (dec_false factB5QXGJVQLSE4) (dec_false fact5BF6BTMIDZPM) (dec_false factPIPARELUU2EJ) (dec_true factOFNU6NWSVEUT) (dec_true factOR42MQCIGAA6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611143200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) ⊕ (ℕ × OnePoint ℕ)), inferInstance, ⟨factDTXBUEAVJH4G, factN6BLQBOYSBMU⟩, realises254⟩
-- 0000010000011000001000000000011: product(countable-dimensional-erdos-star, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (¬(PreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)), @OrderTopology ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ))) := ⟨factMGSJA4ISTGSV, factGEZHHQG6QNGU, factLDJ5ZUIVGQMO, factUYXEVF556LCS, factFOEJTGYK5I6R, factGNF3KRVJCQJ4, fact3EE5UPYZIFWX, factSYMRYGX2DNWB, factQG6V2VAKNTZU, factDPAQU3SOTICZ, factX4S2I7ZUVUON, fact2ZUVXJT4EILP, factWHGQT4ICDZR7, factKZXYWSPBFWQ4, factQMX7OUQI33US, factHDLCYYPTA276, factIKUBLBZ422PW, factJGI2DEWRL4RY, factECGUYCK4NY6A, fact4474RWIFTFJ7, factMTGXKWZQBMTR, factEMAIQ2UD6JMP, factKRUDITZFCVXY, fact3UJJH5ORMWES, factUF77ISPN4GM7, factPRBEXEWPVHUP, factG4PQYVYIPX3B, factTW5Q6TFNBQA4, factPRBLKC43B2VX, fact4CPG2ZDLWVMG, factINFOK2AH4LTB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (1610881056 : Nat).testBit i.val) :=
  Core.mk_realises 1610881056 (dec_false factMGSJA4ISTGSV) (dec_false factGEZHHQG6QNGU) (dec_false factLDJ5ZUIVGQMO) (dec_false factUYXEVF556LCS) (dec_false factFOEJTGYK5I6R) (dec_true factGNF3KRVJCQJ4) (dec_false fact3EE5UPYZIFWX) (dec_false factSYMRYGX2DNWB) (dec_false factQG6V2VAKNTZU) (dec_false factDPAQU3SOTICZ) (dec_false factX4S2I7ZUVUON) (dec_true fact2ZUVXJT4EILP) (dec_true factWHGQT4ICDZR7) (dec_false factKZXYWSPBFWQ4) (dec_false factQMX7OUQI33US) (dec_false factHDLCYYPTA276) (dec_false factIKUBLBZ422PW) (dec_false factJGI2DEWRL4RY) (dec_true factECGUYCK4NY6A) (dec_false fact4474RWIFTFJ7) (dec_false factMTGXKWZQBMTR) (dec_false factEMAIQ2UD6JMP) (dec_false factKRUDITZFCVXY) (dec_false fact3UJJH5ORMWES) (dec_false factUF77ISPN4GM7) (dec_false factPRBEXEWPVHUP) (dec_false factG4PQYVYIPX3B) (dec_false factTW5Q6TFNBQA4) (dec_false factPRBLKC43B2VX) (dec_true fact4CPG2ZDLWVMG) (dec_true factINFOK2AH4LTB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610881056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableErdosStar.Space) × (ℕ × OnePoint ℕ)), inferInstance, ⟨factXSXHCTU6UXBB, factQYTZVJFHVKP4⟩, realises256⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
