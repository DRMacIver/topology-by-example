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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.Door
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
import TopologyByExample.Theorems.HasClosedPoint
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
import TopologyByExample.Theorems.PolishSpacesCDHAndTail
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev spRCUFBDLGABJF := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)
private noncomputable abbrev spFZSCB23AADEY := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev spXJIQILWQLSK4 := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev spH3IOECHIQIVS := (TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev sp6LVW4SRPVIBW := (ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)
private noncomputable abbrev spGHOTY2UD77UT := (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)
private noncomputable abbrev spVQVF6J2MA7AZ := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)
private noncomputable abbrev spDGTJXK5NLB7I := (ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)
private noncomputable abbrev spEPNF57LBY2F2 := ((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)
private noncomputable abbrev sp3EF6XIRYSNFB := TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)
private noncomputable abbrev spX7QYXON5XBNY := (ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)
private noncomputable abbrev spHLNBRKYTO67O := (ℕ → Bool) × (TopologyByExample.CombSpace)
private noncomputable abbrev sp5XDMYOCEPCII := ((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)
private noncomputable abbrev spURA2S3KY74CI := (Circle × Circle) ⊕ (ℕ → Bool)
private noncomputable abbrev spRRY54SPZOSLT := (Bool) × (Circle × Circle)
private noncomputable abbrev spFJJID3M3W2AN := (Circle × Circle) ⊕ (Bool)
private theorem factSXVVP5JOFPOX : PreconnectedSpace (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factBYRSJ6YBSB6D Shared01.fact2B2YZ4FBU24H (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact4BQS47RXYXVK : TopologyByExample.PathPreconnectedSpace (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQOM5D3VHHOEO Shared01.factZBN6AVXZRLEP (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h8 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h10 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBAT5KXUJWGJF : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h9 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h9
  have h11 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  let : Nonempty TopologyByExample.RationalTangentDisc := h11
  have h7 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h14 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h15 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h15
  have h16 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h16
  have h13 : Nonempty (Circle × Circle) := inferInstance
  exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2FG7ZIPRDOYV : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := by
  have h12 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  let : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := h12
  have h17 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  let : Nonempty (Circle × Circle) := h17
  have h6 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h19 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h19
private theorem factQLNRDZU7CLEW : ¬(LocallyConnectedSpace (spRCUFBDLGABJF)) :=
  have _h18 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h20 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDZ6VV4LZVOMY («conditional_rule.product-locally-connected» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact7DQO27ZTOHHL : ¬(TopologyByExample.BiconnectedSpace (spRCUFBDLGABJF)) :=
  have _h23 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h24 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.factBWUKENG2DZLC («conditional_rule.product-biconnected-factors» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factL3UFQ23QFURJ : ¬(TopologyByExample.HasDispersionPoint (spRCUFBDLGABJF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factT5W5P7WMRTIE («conditional_rule.product-has-dispersion-point-factors» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact2SXNOSXEZ6KA : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spRCUFBDLGABJF)) :=
  have _h29 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h30 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4DEJJBYF3GYA («conditional_rule.product-totally-path-disconnected» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factOZSEMNWZGNDB : ¬(TotallyDisconnectedSpace (spRCUFBDLGABJF)) :=
  have _h33 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h34 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ5UWYR3SIGEA («conditional_rule.product-totally-disconnected» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factL5C726KDRFTB : ¬(TotallySeparatedSpace (spRCUFBDLGABJF)) :=
  have _h37 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h38 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4UW7C6AQJIKL («conditional_rule.product-totally-separated» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factAJH7VGRPTMBB : ¬(ZeroDimensionalSpace (spRCUFBDLGABJF)) :=
  have _h41 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h42 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQS6AUBSVE5MO («conditional_rule.product-zero-dimensional» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factIJK4NPCRNO5U : ¬(TopologyByExample.ScatteredSpace (spRCUFBDLGABJF)) :=
  have _h45 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h46 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUXBKG6CXA2ZR («conditional_rule.product-scattered» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factGAMJ76VA62MV : ¬(DiscreteTopology (spRCUFBDLGABJF)) :=
  have _h49 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFMFBO3QBI4TO _ _ Shared01.factZER6KSD3R7NU («conditional_rule.product-discrete-first-factor» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact36Y2JDUWQJH6 : ¬(TopologyByExample.PunctiformSpace (spRCUFBDLGABJF)) :=
  have _h52 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h53 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.factEZSX6IJH7QXB («conditional_rule.product-punctiform-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factY4EUEGLENQOB : ¬(TopologyByExample.HasCountableDispersionSet (spRCUFBDLGABJF)) :=
  have _h56 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h57 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact27W5PXMBIZSC («conditional_rule.product-has-countable-dispersion-set-factors» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factQQDQH2B7UJPY : ¬(ContractibleSpace (spRCUFBDLGABJF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSZAPN3MSKSXZ («conditional_rule.product-contractible» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factLJFMP7PAQYQ6 : ¬(TopologyByExample.FixedPointProperty (spRCUFBDLGABJF)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2GPUMCAZFHUL («conditional_rule.product-not-fixed-point-property-clauses» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factHZO2AMLN6I6K : ¬(CompactSpace (spRCUFBDLGABJF)) :=
  have _h64 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h65 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOIBIUUVWZ372 («conditional_rule.product-compact» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factL2MR623WDIPU : ¬(LocallyCompactSpace (spRCUFBDLGABJF)) :=
  have _h68 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h69 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factC6KVY2SGA352 («conditional_rule.product-locally-compact-factors» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact23CQO5TGK46L : SigmaCompactSpace (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVGWCSCZ5QLU2 Shared01.factLKYMJGTJ3BH2 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factQ24S4XCGWCBB : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRCUFBDLGABJF)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factVHFW3EPDSOZI Shared01.factK2UO2IWZZCW6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factBYGROS6BTMGN : ¬(TopologyByExample.HasIsolatedPoint (spRCUFBDLGABJF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAASJN4OWOGP5 («conditional_rule.product-has-isolated-point» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact6HCWMIJCT4WS : ¬(WeaklyLocallyCompactSpace (spRCUFBDLGABJF)) :=
  have _h79 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h80 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTZYV23PJA2CW («conditional_rule.product-weakly-locally-compact» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factVD2B3ZVGEFJI : ¬(TopologyByExample.HomogeneousSpace (spRCUFBDLGABJF)) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact6HCWMIJCT4WS factQ24S4XCGWCBB (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spRCUFBDLGABJF)) (h2 := h2))
private theorem factEHXJHHRSUJNA : ¬(TopologyByExample.BihomogeneousSpace (spRCUFBDLGABJF)) :=
  propLogicHSOW4744KAQM _ _ factVD2B3ZVGEFJI (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spRCUFBDLGABJF)))
private theorem fact22LIEYPSLV6N : SecondCountableTopology (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factDF7VX7ZUBG7D Shared01.fact6NLSTDJXRVRT (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factIVQOSFD5UMVK : T2Space (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7F547BFODQ3M Shared01.factJODATFTY4GTQ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factYHNHVFXO2VKJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spRCUFBDLGABJF)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ fact23CQO5TGK46L fact22LIEYPSLV6N factIVQOSFD5UMVK factL2MR623WDIPU (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spRCUFBDLGABJF)))
private theorem factWXYN6E7IWJVF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spRCUFBDLGABJF)) :=
  propLogicHSOW4744KAQM _ _ factEHXJHHRSUJNA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spRCUFBDLGABJF)))
private theorem factDM5E2N2Z3C7X : ¬(TopologyByExample.RigidSpace (spRCUFBDLGABJF)) :=
  have _h94 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h95 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact2Z52AN6GOSPH («conditional_rule.product-rigid-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factVUDQW527YAD4 : ¬(∃ o : LinearOrder (spRCUFBDLGABJF), @OrderTopology (spRCUFBDLGABJF) _ o.toPreorder) :=
  have _h98 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h99 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factQYXZBQYYA5PO Shared01.factJHDUQGS74DS6 («conditional_rule.product-linearly-orderable-compact-factors» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factDL3KKFO2ZDYB : ¬(TopologyByExample.EmbeddableInRealLine (spRCUFBDLGABJF)) :=
  have _h102 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h103 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factUYYZHXSH64VT Shared01.fact4DEJJBYF3GYA («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact2EFXQWLZYHYM : ¬(TopologyByExample.DimAtMostOneSpace (spRCUFBDLGABJF)) :=
  have _h106 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h107 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5BHZT4ZCCLQR («conditional_rule.product-dim-at-most-one-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factIJFRUSPEVORN : ¬(TopologyByExample.FiniteDimensionalSpace (spRCUFBDLGABJF)) :=
  have _h110 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h111 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact227TS2RO7D2Q («conditional_rule.product-finite-dimensional-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factZEPESISDO3OV : ¬(TopologyByExample.CountableDimensionalSpace (spRCUFBDLGABJF)) :=
  have _h114 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h115 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factPPEJT6E4V2HC («conditional_rule.product-countable-dimensional-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem fact7B3Q5FNGJCPX : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spRCUFBDLGABJF)) :=
  have _h118 : Nonempty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) := condition2FG7ZIPRDOYV
  have _h119 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIEWBLJ5LCXNK («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factOPG7CFIX5P62 : TopologicalSpace.IsCompletelyMetrizableSpace (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIMU35B2X7ZYL Shared01.fact2TC6EJBQUBTF (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factRWHONXHBIKBH : TopologicalSpace.SeparableSpace (spRCUFBDLGABJF) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factH7W2I2XDG5SL Shared01.factRAFJHQKEUDSR (fun _ _ ↦ «conditional_rule.product-separable» (X := (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle))) (Y := (TopologyByExample.CombSpace)))
private theorem factYG5MUEHRF6XU : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factQU5ZUGJNG37S Shared01.factSYKP65UA33FC (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
private theorem factCAJQPXMBK2IT : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factMVTGDX4P5YN5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
private theorem factGKH7QB4H2FT2 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ Shared01.factPW6IGKTGWC7X (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
private theorem factOCZHIIBVEYOP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc) :=
  propLogicHSOW4744KAQM _ _ factGKH7QB4H2FT2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factECKF2NZMSUHE : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := by
  have h134 : (SecondCountableTopology TopologyByExample.RationalTangentDisc) → (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := by
    clear * -
    let X : Type _ := TopologyByExample.RationalTangentDisc
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RationalTangentDisc := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)
  have h133 : ¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) (∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder) (SecondCountableTopology TopologyByExample.RationalTangentDisc) Shared01.factBO3QIG6P7HFA Shared01.factKCFVGGSSRM6R h134
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h137 : Nonempty unitInterval := inferInstance
  exact h137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionC6R66Q46G4QH : Nonempty TopologyByExample.IntervalTwoPoints.Space := by
  have h138 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h138
  have h136 : Nonempty TopologyByExample.IntervalTwoPoints.Space := inferInstance
  exact h136
private theorem factA6ZRK5PGCPF4 : ¬(PreconnectedSpace (spH3IOECHIQIVS)) :=
  have _h139 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h140 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factBV3GHBXDLRNM : ¬(TopologyByExample.PathPreconnectedSpace (spH3IOECHIQIVS)) :=
  have _h143 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h144 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factKC7RCIAAHQDG : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factMXZWGAOPM7Z6 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem factWYQGTQAP7KQH : LocallyConnectedSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKC7RCIAAHQDG Shared01.factFNHJBOSI7ZSB («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factF24346567QWV : ¬(TopologyByExample.BiconnectedSpace (spH3IOECHIQIVS)) :=
  propLogicHSOW4744KAQM _ _ factA6ZRK5PGCPF4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spH3IOECHIQIVS)))
private theorem factXYORSXGHPF6D : ¬(TopologyByExample.HasCountableDispersionSet (spH3IOECHIQIVS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMVTGDX4P5YN5 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factARB2HMYEFWPL : ¬(TopologyByExample.HasDispersionPoint (spH3IOECHIQIVS)) :=
  propLogicBTI3WTX5LYSO _ _ factXYORSXGHPF6D (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spH3IOECHIQIVS)))
private theorem factQTLOJS32QTQB : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact7IVDMND56V3Z («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem factW2BV5TQHRLIZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQTLOJS32QTQB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factCE2DJK43Y5G7 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factV37E7SMVNWYK («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
private theorem factLMGXDEOOIUOB : ¬(TotallyDisconnectedSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCE2DJK43Y5G7 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7UHLUFCWDEVV : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
private theorem factDRFOEAQS3H26 : ¬(TotallySeparatedSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7UHLUFCWDEVV («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3YIEK4B5BVS3 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact3AUQULQKFYKB : ¬(ZeroDimensionalSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3YIEK4B5BVS3 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factLZJEORGIEESC : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ Shared01.factDNN4XBDOGLKJ Shared01.fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem factPUU37MOWQJSG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (Bool)))
private theorem factDY4DTY2ZM2RO : ¬(TopologyByExample.ScatteredSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPUU37MOWQJSG («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factT7P57JJHLDM4 : ¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (unitInterval)) (Y := (Bool)))
private theorem factX54SLPGGOEGA : ¬(DiscreteTopology (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factT7P57JJHLDM4 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factGY3WPIIZTCF3 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact525DNL55A5AQ («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (Bool)))
private theorem factMXRMIXRO6PFN : ¬(TopologyByExample.PunctiformSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGY3WPIIZTCF3 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factIAD5IVST4N7A : ¬(ContractibleSpace (spH3IOECHIQIVS)) :=
  propLogicHSOW4744KAQM _ _ factBV3GHBXDLRNM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spH3IOECHIQIVS)))
private theorem factJDB5OTXFGCWJ : ¬(TopologyByExample.FixedPointProperty (spH3IOECHIQIVS)) :=
  propLogicBTI3WTX5LYSO _ _ factA6ZRK5PGCPF4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spH3IOECHIQIVS)))
private theorem factMJ33YAX2ARVS : ¬(CompactSpace (spH3IOECHIQIVS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRJVTSSNZHFCN («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factDMHIL4CYDMSR : ¬(LocallyCompactSpace (spH3IOECHIQIVS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXWCMX45EQ724 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factC36UFTQHDI3D Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factDXWF56PPLZQT : SigmaCompactSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXWCMX45EQ724 Shared01.factHNUYFAOXK2NX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factD7OC2FB3Q2M7 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factYZ52UN2323XE : ¬(TopologyByExample.NowhereLocallyCompactSpace (spH3IOECHIQIVS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factD7OC2FB3Q2M7 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factIZVC6H3K6MDB : TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogicJ4VH2HYOUXGF _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem factIHMM6VOUUFZ2 : TopologyByExample.HasIsolatedPoint (spH3IOECHIQIVS) :=
  propLogicVQRFM6QVM4GF _ _ _ factIZVC6H3K6MDB («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2NYEJAZHZWNX : LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact2EQETW5VIBJO Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factGMMPTKJSFXHP : ¬(TopologyByExample.HomogeneousSpace (spH3IOECHIQIVS)) :=
  have _h209 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h210 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicVSCBQ75JP7AR _ _ _ _ _ fact2NYEJAZHZWNX Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7AXZEF5OMFI2 : ¬(TopologyByExample.BihomogeneousSpace (spH3IOECHIQIVS)) :=
  propLogicHSOW4744KAQM _ _ factGMMPTKJSFXHP (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spH3IOECHIQIVS)))
private theorem factPM3KFXSC43GZ : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factMKMWRJW6O4OG Shared01.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
private theorem factNBCD5OY2CTJH : SecondCountableTopology (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPM3KFXSC43GZ Shared01.factBO3QIG6P7HFA («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factOSFAUE7ULFL2 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSS6P6ERTSIAR Shared01.factLKYBW25C66W2 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
private theorem factEF4YLRLTEDWP : T2Space (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factOSFAUE7ULFL2 Shared01.fact3AYRRJ7BMCJE («conditional_rule.sum-t2» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPL4TAKWSDBNX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spH3IOECHIQIVS)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factDXWF56PPLZQT factNBCD5OY2CTJH factEF4YLRLTEDWP factDMHIL4CYDMSR (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spH3IOECHIQIVS)))
private theorem factIBX2SKZ6AS4U : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spH3IOECHIQIVS)) :=
  propLogicHSOW4744KAQM _ _ fact7AXZEF5OMFI2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spH3IOECHIQIVS)))
private theorem fact7XZMN7RIHKMS : ¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicJMRY2EAP4NAE _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (unitInterval)) (Y := (Bool)))
private theorem factOXNQCHJ2OPA2 : ¬(TopologyByExample.RigidSpace (spH3IOECHIQIVS)) :=
  propLogicNACS6WE5I6RT _ _ _ fact7XZMN7RIHKMS («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37MOMULVIFQZ : ¬(TopologyByExample.EmbeddableInRealLine (spH3IOECHIQIVS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKCFVGGSSRM6R («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJGLXNFV46ZAT : ¬(∃ o : LinearOrder (spH3IOECHIQIVS), @OrderTopology (spH3IOECHIQIVS) _ o.toPreorder) := by
  have h233 : (SecondCountableTopology (spH3IOECHIQIVS)) → (∃ o : LinearOrder (spH3IOECHIQIVS), @OrderTopology (spH3IOECHIQIVS) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spH3IOECHIQIVS)) := by
    clear * -
    let X : Type _ := spH3IOECHIQIVS
    intro h1 h2
    let : SecondCountableTopology (spH3IOECHIQIVS) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spH3IOECHIQIVS))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spH3IOECHIQIVS))
  have h230 : ¬(∃ o : LinearOrder (spH3IOECHIQIVS), @OrderTopology (spH3IOECHIQIVS) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spH3IOECHIQIVS)) (∃ o : LinearOrder (spH3IOECHIQIVS), @OrderTopology (spH3IOECHIQIVS) _ o.toPreorder) (SecondCountableTopology (spH3IOECHIQIVS)) factNBCD5OY2CTJH fact37MOMULVIFQZ h233
  exact h230
private theorem fact72B2A4HHTS3A : ¬(TopologyByExample.DimAtMostOneSpace (spH3IOECHIQIVS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPSJR4VSVAZUK («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factFVVXXCUMQPAF : TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factA3VAMV4VKWC2 Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact2DJORKGGNQ3A : TopologyByExample.FiniteDimensionalSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFVVXXCUMQPAF Shared01.factKBQPFHEY4ND3 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factVFFOH4WQ7XS2 : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factNRKZDHSKALHY Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact3J76W6CXDXG3 : TopologyByExample.CountableDimensionalSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVFFOH4WQ7XS2 Shared01.factDZPNGJMGLCH4 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factNWK2EU5O3XBA : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factQERQMLTT6EXC Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (Bool)))
private theorem fact32TIEYP3SWOH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNWK2EU5O3XBA Shared01.fact7FAW6DORYLAG («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXGNI5HC5ND6P : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factDRIPGJVWVZKG Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact5WM4GR4GG3WJ : TopologicalSpace.IsCompletelyMetrizableSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXGNI5HC5ND6P Shared01.factZMDOVVQSZ3CC («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact37YMHX2WAWDG : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factT7JRU7IEPCOS Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
private theorem fact3XT6EE4YURMA : TopologicalSpace.SeparableSpace (spH3IOECHIQIVS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact37YMHX2WAWDG Shared01.factRTCWSLZF2LIL («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h258 : Nonempty (ℕ → Bool) := inferInstance
  exact h258
private theorem factSGJL4CLCG2CN : ¬(PreconnectedSpace (spURA2S3KY74CI)) :=
  have _h257 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h259 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factPPSJEO5ALQ6X : ¬(TopologyByExample.PathPreconnectedSpace (spURA2S3KY74CI)) :=
  have _h262 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h263 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact7HEYVBIQPD4P : ¬(LocallyConnectedSpace (spURA2S3KY74CI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factHAM473DXT7IT : ¬(TopologyByExample.BiconnectedSpace (spURA2S3KY74CI)) :=
  propLogicHSOW4744KAQM _ _ factSGJL4CLCG2CN (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spURA2S3KY74CI)))
private theorem factGIQIX7TZ4TYY : ¬(TopologyByExample.HasCountableDispersionSet (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRY5MNT7XXX4Q («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact32O6JUC7XRW4 : ¬(TopologyByExample.HasDispersionPoint (spURA2S3KY74CI)) :=
  propLogicBTI3WTX5LYSO _ _ factGIQIX7TZ4TYY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spURA2S3KY74CI)))
private theorem factMCGKXHOMAUNH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2B5YBP4HB263 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factQBBEMYTK5B27 : ¬(TotallyDisconnectedSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDRA4ZUJUUJSX («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factF5HE7EJI7DSR : ¬(TotallySeparatedSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5VRGFYSYLL3K («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factYWGHRU4RVCEX : ¬(ZeroDimensionalSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factJFOJVTQSFM3W : ¬(TopologyByExample.ScatteredSpace (spURA2S3KY74CI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factCWD34KB2CM4I : ¬(DiscreteTopology (spURA2S3KY74CI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factADQIXT2LZL3X : ¬(TopologyByExample.PunctiformSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFIKKTKG2NOAO («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factVAJ2YJJD6MF3 : ¬(ContractibleSpace (spURA2S3KY74CI)) :=
  propLogicHSOW4744KAQM _ _ factPPSJEO5ALQ6X (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spURA2S3KY74CI)))
private theorem factH6WL473EGAZ7 : ¬(TopologyByExample.FixedPointProperty (spURA2S3KY74CI)) :=
  propLogicBTI3WTX5LYSO _ _ factSGJL4CLCG2CN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spURA2S3KY74CI)))
private theorem factULD2WHYNM7CL : CompactSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV64C2AT5MJKR Shared01.factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factU4NCPA22URI6 : LocallyCompactSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7QQ5HK5UAZSX Shared01.factTTOL2UZI6OBG («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact25BDIQUQRU2R : SigmaCompactSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factENI5RDGW3OUF Shared01.factH2QKYGLQH4PR («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factMESB4C7JI5FF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spURA2S3KY74CI)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3AJ6HM64QSIP («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factQXQQ6ON5IGN4 : ¬(TopologyByExample.HasIsolatedPoint (spURA2S3KY74CI)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factMC3XO6JGCX2M Shared01.fact3U4CR55TYHCD («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factDFH32GMJOD23 : ¬(TopologyByExample.HomogeneousSpace (spURA2S3KY74CI)) :=
  have _h302 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h303 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicWRSDH7H7KJWP _ _ _ Shared01.factT6GWAKBWCPS2 Shared01.factZ66TQWN3CUB6 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factPFVOMBE6GXTL : ¬(TopologyByExample.BihomogeneousSpace (spURA2S3KY74CI)) :=
  propLogicHSOW4744KAQM _ _ factDFH32GMJOD23 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spURA2S3KY74CI)))
private theorem fact5AP6M52RJZA3 : TopologyByExample.CountableDenseHomogeneousSpace (spURA2S3KY74CI) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQCDL7PMWCALG Shared01.factVDT2UMRDJT5N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factOIUHMBV2YP3L : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spURA2S3KY74CI)) :=
  propLogicHSOW4744KAQM _ _ factPFVOMBE6GXTL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spURA2S3KY74CI)))
private theorem factKA3JXSQTK4PT : ¬(TopologyByExample.RigidSpace (spURA2S3KY74CI)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factG2QL75MDPNYM : ¬(∃ o : LinearOrder (spURA2S3KY74CI), @OrderTopology (spURA2S3KY74CI) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factV64C2AT5MJKR Shared01.factD66FVHDWD7OV Shared01.factW23UWWG2WPIO («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factV37EWCMH7RHM : ¬(TopologyByExample.EmbeddableInRealLine (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMUSILDZ3FJW3 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem fact4YVA3P4HWEO4 : ¬(TopologyByExample.DimAtMostOneSpace (spURA2S3KY74CI)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factU3BKNHRGSD2Z («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factX3AMYVTOKLRZ : TopologyByExample.FiniteDimensionalSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVY23KZ7DLLLP Shared01.fact5SAU2OFNOG4O («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factZ4KCYYAPW54G : TopologyByExample.CountableDimensionalSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact77LN7WUJLJ3E Shared01.factZDS34OKY6BV2 («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factAVMSJ5ERTKKV : TopologyByExample.WeaklyInfiniteDimensionalSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLKSMM53G3724 Shared01.factHCNIYY7Z4PX2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factVUUO4JW7U3YM : TopologicalSpace.IsCompletelyMetrizableSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMKHSQ2OZ3IVM Shared01.factF3TXXHE7LFMZ («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
private theorem factI2REL2YVSN2M : TopologicalSpace.SeparableSpace (spURA2S3KY74CI) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJD2OTRVZU7KU Shared01.factK6ZP6FDQYJS2 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJI6B4DRWUHKS : Nonempty (spURA2S3KY74CI) := by
  have h331 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  let : Nonempty (Circle × Circle) := h331
  have h330 : Nonempty (spURA2S3KY74CI) := inferInstance
  exact h330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h334 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h334
  have h333 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h334
    exact (inferInstance))
  exact h333
private theorem factOOB6JTVLDGBL : ¬(PreconnectedSpace (sp5XDMYOCEPCII)) :=
  have _h332 : Nonempty (spURA2S3KY74CI) := conditionJI6B4DRWUHKS
  have _h335 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factL5DYPIHMXPYZ : ¬(TopologyByExample.PathPreconnectedSpace (sp5XDMYOCEPCII)) :=
  have _h338 : Nonempty (spURA2S3KY74CI) := conditionJI6B4DRWUHKS
  have _h339 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factPEYGE65XHH57 : ¬(LocallyConnectedSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7HEYVBIQPD4P («conditional_rule.sum-locally-connected» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factR2PGQF5HBQUB : ¬(TopologyByExample.BiconnectedSpace (sp5XDMYOCEPCII)) :=
  propLogicHSOW4744KAQM _ _ factOOB6JTVLDGBL (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp5XDMYOCEPCII)))
private theorem factFO77BC3XNPP4 : ¬(TopologyByExample.HasCountableDispersionSet (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGIQIX7TZ4TYY («conditional_rule.sum-has-countable-dispersion-set» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factMRKWGPH45NK6 : ¬(TopologyByExample.HasDispersionPoint (sp5XDMYOCEPCII)) :=
  propLogicBTI3WTX5LYSO _ _ factFO77BC3XNPP4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp5XDMYOCEPCII)))
private theorem factQQ425SKUIYUD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMCGKXHOMAUNH («conditional_rule.sum-totally-path-disconnected» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factNSNQ265QBBAW : ¬(TotallyDisconnectedSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQBBEMYTK5B27 («conditional_rule.sum-totally-disconnected» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factNI252OM43KYT : ¬(TotallySeparatedSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factF5HE7EJI7DSR («conditional_rule.sum-totally-separated» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem fact6LTD3LI6HI5Z : ¬(ZeroDimensionalSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYWGHRU4RVCEX («conditional_rule.sum-zero-dimensional» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factYO465TLIOHUI : ¬(TopologyByExample.ScatteredSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJFOJVTQSFM3W («conditional_rule.sum-scattered» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factKSRRKDAQGC6X : ¬(DiscreteTopology (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCWD34KB2CM4I («conditional_rule.sum-discrete» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factFAXI3XVXYH5O : ¬(TopologyByExample.PunctiformSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factADQIXT2LZL3X («conditional_rule.sum-punctiform» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factOSTSJZO3CPIG : ¬(ContractibleSpace (sp5XDMYOCEPCII)) :=
  propLogicHSOW4744KAQM _ _ factL5DYPIHMXPYZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp5XDMYOCEPCII)))
private theorem factR7FJC5Z7LJMM : ¬(TopologyByExample.FixedPointProperty (sp5XDMYOCEPCII)) :=
  propLogicBTI3WTX5LYSO _ _ factOOB6JTVLDGBL (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp5XDMYOCEPCII)))
private theorem factXKKVJNHK5G67 : CompactSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factULD2WHYNM7CL Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem fact7EG4PBQX4LNO : LocallyCompactSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factU4NCPA22URI6 Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factV56OXEICTCWN : SigmaCompactSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact25BDIQUQRU2R Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factSRHR6LSWTCED : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp5XDMYOCEPCII)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem fact3BXHSVZDCGU5 : TopologyByExample.HasIsolatedPoint (sp5XDMYOCEPCII) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factQD4VYBVD5OIJ : ¬(TopologyByExample.HomogeneousSpace (sp5XDMYOCEPCII)) :=
  have _h378 : Nonempty (spURA2S3KY74CI) := conditionJI6B4DRWUHKS
  have _h379 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ fact7HEYVBIQPD4P Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem fact73K3U3FMIOKD : ¬(TopologyByExample.BihomogeneousSpace (sp5XDMYOCEPCII)) :=
  propLogicHSOW4744KAQM _ _ factQD4VYBVD5OIJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5XDMYOCEPCII)))
private theorem factF5ZBOINS65SB : TopologyByExample.CountableDenseHomogeneousSpace (sp5XDMYOCEPCII) :=
  propLogicNA4FZDH3CX7X _ _ _ fact5AP6M52RJZA3 Shared01.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factIHA2CCFAPKBE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5XDMYOCEPCII)) :=
  propLogicHSOW4744KAQM _ _ fact73K3U3FMIOKD (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5XDMYOCEPCII)))
private theorem fact26I6BD5CKSXU : ¬(TopologyByExample.RigidSpace (sp5XDMYOCEPCII)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factZXYSXGHX5VGF : ¬(∃ o : LinearOrder (sp5XDMYOCEPCII), @OrderTopology (sp5XDMYOCEPCII) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factULD2WHYNM7CL Shared01.factDQORMFDCDOSA factG2QL75MDPNYM («conditional_rule.sum-linearly-orderable-compact» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factI6JTRZPCZKR6 : ¬(TopologyByExample.EmbeddableInRealLine (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factV37EWCMH7RHM («conditional_rule.sum-embeddable-in-real-line» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factQPGI3YANZ6TO : ¬(TopologyByExample.DimAtMostOneSpace (sp5XDMYOCEPCII)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4YVA3P4HWEO4 («conditional_rule.sum-dim-at-most-one» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factJMFC3BX6MRB3 : TopologyByExample.FiniteDimensionalSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factX3AMYVTOKLRZ Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factG22H34RI7TLE : TopologyByExample.CountableDimensionalSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZ4KCYYAPW54G Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factP4UDH6TM5UVY : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAVMSJ5ERTKKV Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factJJ5OOM37Z2E5 : TopologicalSpace.IsCompletelyMetrizableSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVUUO4JW7U3YM Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem factTPXXZLD2JDXO : TopologicalSpace.SeparableSpace (sp5XDMYOCEPCII) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factI2REL2YVSN2M Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (spURA2S3KY74CI)) (Y := (Bool)))
private theorem fact7PU27TL7TXZK : ¬(PreconnectedSpace (spFJJID3M3W2AN)) :=
  have _h406 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h407 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact6QIFFQW7VPXM : ¬(TopologyByExample.PathPreconnectedSpace (spFJJID3M3W2AN)) :=
  have _h410 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h411 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factVPJOWICCHKB5 : LocallyConnectedSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factT6GWAKBWCPS2 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factHFBU4KRLP7T4 : ¬(TopologyByExample.BiconnectedSpace (spFJJID3M3W2AN)) :=
  propLogicHSOW4744KAQM _ _ fact7PU27TL7TXZK (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spFJJID3M3W2AN)))
private theorem factORFI3RNPRCYX : ¬(TopologyByExample.HasCountableDispersionSet (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRY5MNT7XXX4Q («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factC5SH3ZUPZDT3 : ¬(TopologyByExample.HasDispersionPoint (spFJJID3M3W2AN)) :=
  propLogicBTI3WTX5LYSO _ _ factORFI3RNPRCYX (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spFJJID3M3W2AN)))
private theorem fact3O5D273UWSGH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2B5YBP4HB263 («conditional_rule.sum-totally-path-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factOVAS4IUTLMKM : ¬(TotallyDisconnectedSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDRA4ZUJUUJSX («conditional_rule.sum-totally-disconnected» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact3NIHEKVKISWG : ¬(TotallySeparatedSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5VRGFYSYLL3K («conditional_rule.sum-totally-separated» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factOG3UHMORO3F6 : ¬(ZeroDimensionalSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factL6JNA6VN7TBI : ¬(TopologyByExample.ScatteredSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAZD7WI6TNZ34 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact4JAUEWMNOBH3 : ¬(DiscreteTopology (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTKO6SGY7NYV3 («conditional_rule.sum-discrete» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factE4RSHRY55WOW : ¬(TopologyByExample.PunctiformSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFIKKTKG2NOAO («conditional_rule.sum-punctiform» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factRUN7PA7J3JSO : ¬(ContractibleSpace (spFJJID3M3W2AN)) :=
  propLogicHSOW4744KAQM _ _ fact6QIFFQW7VPXM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spFJJID3M3W2AN)))
private theorem fact6EHVTNLTYSJL : ¬(TopologyByExample.FixedPointProperty (spFJJID3M3W2AN)) :=
  propLogicBTI3WTX5LYSO _ _ fact7PU27TL7TXZK (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spFJJID3M3W2AN)))
private theorem factROCXSL3LXQGS : CompactSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV64C2AT5MJKR Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact75KTL3ZGM2TS : LocallyCompactSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7QQ5HK5UAZSX Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact2QIIDRTPIL52 : SigmaCompactSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factENI5RDGW3OUF Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factPIDG5DWSROB6 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spFJJID3M3W2AN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factUQDSDVTLBFYM : TopologyByExample.HasIsolatedPoint (spFJJID3M3W2AN) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factWSCXOIFHVS24 : ¬(TopologyByExample.HomogeneousSpace (spFJJID3M3W2AN)) :=
  have _h450 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  have _h451 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared01.factDRA4ZUJUUJSX Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-mismatch-not-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factIHGOSXWOOMPS : ¬(TopologyByExample.BihomogeneousSpace (spFJJID3M3W2AN)) :=
  propLogicHSOW4744KAQM _ _ factWSCXOIFHVS24 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spFJJID3M3W2AN)))
private theorem factNVFHTE5D7JG2 : TopologyByExample.CountableDenseHomogeneousSpace (spFJJID3M3W2AN) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factQCDL7PMWCALG Shared01.fact5HGB5JK5XPOU (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factBYQOUABKRCTE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFJJID3M3W2AN)) :=
  propLogicHSOW4744KAQM _ _ factIHGOSXWOOMPS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spFJJID3M3W2AN)))
private theorem factUI7RLN73RPN3 : ¬(TopologyByExample.RigidSpace (spFJJID3M3W2AN)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factBSM3H4A7DNSU : ¬(∃ o : LinearOrder (spFJJID3M3W2AN), @OrderTopology (spFJJID3M3W2AN) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factV64C2AT5MJKR Shared01.factDQORMFDCDOSA Shared01.factW23UWWG2WPIO («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factKZGDRKMQZC7R : ¬(TopologyByExample.EmbeddableInRealLine (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMUSILDZ3FJW3 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factZVYWEMSQ6VKV : ¬(TopologyByExample.DimAtMostOneSpace (spFJJID3M3W2AN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU3BKNHRGSD2Z («conditional_rule.sum-dim-at-most-one» (X := (Circle × Circle)) (Y := (Bool)))
private theorem fact3UGXOKSPZO6Z : TopologyByExample.FiniteDimensionalSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVY23KZ7DLLLP Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factR6X42QUNNT3L : TopologyByExample.CountableDimensionalSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact77LN7WUJLJ3E Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factSEXV6KGYL7Q3 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLKSMM53G3724 Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factDNAOZTMXSOVL : TopologicalSpace.IsCompletelyMetrizableSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMKHSQ2OZ3IVM Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factWJ2N2T3B27KT : TopologicalSpace.SeparableSpace (spFJJID3M3W2AN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJD2OTRVZU7KU Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Bool)))
private theorem factRAQ3XXP7NYET : ¬(PreconnectedSpace (spRRY54SPZOSLT)) :=
  have _h478 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h479 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factDHO5W567LDGM : ¬(TopologyByExample.PathPreconnectedSpace (spRRY54SPZOSLT)) :=
  have _h482 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h483 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7SIMYLZ75VH3 («conditional_rule.product-path-connected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factVALIVTMZ6TLQ : LocallyConnectedSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJIKAH2LTSILV Shared01.factT6GWAKBWCPS2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact64BDN2X3MLV4 : ¬(TopologyByExample.BiconnectedSpace (spRRY54SPZOSLT)) :=
  have _h488 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h489 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7UXGMLMFPG3S («conditional_rule.product-biconnected-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factIQGQYEF5HPU6 : ¬(TopologyByExample.HasDispersionPoint (spRRY54SPZOSLT)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLEUEWRP47GMS («conditional_rule.product-has-dispersion-point-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factGG7B2P6ZLA4G : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spRRY54SPZOSLT)) :=
  have _h494 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h495 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2B5YBP4HB263 («conditional_rule.product-totally-path-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact52A5PFALHHKA : ¬(TotallyDisconnectedSpace (spRRY54SPZOSLT)) :=
  have _h498 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h499 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDRA4ZUJUUJSX («conditional_rule.product-totally-disconnected» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factLPGT4HZKIGT6 : ¬(TotallySeparatedSpace (spRRY54SPZOSLT)) :=
  have _h502 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h503 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5VRGFYSYLL3K («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factW32KVRTHK6R4 : ¬(ZeroDimensionalSpace (spRRY54SPZOSLT)) :=
  have _h506 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h507 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.product-zero-dimensional» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact7HCXF5OKC3HG : ¬(TopologyByExample.ScatteredSpace (spRRY54SPZOSLT)) :=
  have _h510 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h511 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAZD7WI6TNZ34 («conditional_rule.product-scattered» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factFSWCTUGKDU24 : ¬(DiscreteTopology (spRRY54SPZOSLT)) :=
  have _h514 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared01.factTKO6SGY7NYV3 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factRIXPBE2V33JF : ¬(TopologyByExample.PunctiformSpace (spRRY54SPZOSLT)) :=
  have _h517 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h518 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicJTINVRQPEKBV _ _ _ Shared01.factFIKKTKG2NOAO («conditional_rule.product-punctiform-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact5SY3XHZ56NQ3 : ¬(TopologyByExample.HasCountableDispersionSet (spRRY54SPZOSLT)) :=
  have _h521 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h522 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRY5MNT7XXX4Q («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factM2A5VUHSUUES : ¬(ContractibleSpace (spRRY54SPZOSLT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQVOHYBF2FZE6 («conditional_rule.product-contractible» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact3QCAM4SSE5LU : ¬(TopologyByExample.FixedPointProperty (spRRY54SPZOSLT)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6UGMLAWJWQMX («conditional_rule.product-not-fixed-point-property-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factNVOGDZOZTJAO : CompactSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factDQORMFDCDOSA Shared01.factV64C2AT5MJKR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factKG3GE5Q7LYSR : LocallyCompactSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVMBVCLNHS643 Shared01.fact7QQ5HK5UAZSX (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factBIIKQEZQC3VE : SigmaCompactSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7IHJAARVWI4J Shared01.factENI5RDGW3OUF (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factQWTQU4QCPOWN : ¬(TopologyByExample.NowhereLocallyCompactSpace (spRRY54SPZOSLT)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factW2WRIPCSCDLL Shared01.factGHHY6IK7K7G6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact3FPN7REMA3BZ : ¬(TopologyByExample.HasIsolatedPoint (spRRY54SPZOSLT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMC3XO6JGCX2M («conditional_rule.product-has-isolated-point» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factSVXH75GAZA7I : TopologyByExample.HomogeneousSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factZ7X4W6W3XNOM Shared01.fact7DRDWZHCZW4H (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factPEOCCND4G5H7 : TopologyByExample.BihomogeneousSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQ4F3KMPHVJKR Shared01.fact6MMBREQDE76P (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact6RYHO3DS5SHG : TopologyByExample.CountableDenseHomogeneousSpace (spRRY54SPZOSLT) :=
  propLogicCW224JL2XRFV _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factQCDL7PMWCALG («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factQ472HITNW57W : TopologyByExample.AdmitsTopologicalGroupStructure (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMCX7EKVT3VTI Shared01.factAZ4INYVWLGIL (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factMIA7BQIJZQ2Q : ¬(TopologyByExample.RigidSpace (spRRY54SPZOSLT)) :=
  have _h547 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h548 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factRCIYJGSCHX6S : ¬(∃ o : LinearOrder (spRRY54SPZOSLT), @OrderTopology (spRRY54SPZOSLT) _ o.toPreorder) :=
  have _h551 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h552 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factV64C2AT5MJKR Shared01.factW23UWWG2WPIO («conditional_rule.product-linearly-orderable-compact-factors» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factEEUTXGF26AJP : ¬(TopologyByExample.EmbeddableInRealLine (spRRY54SPZOSLT)) :=
  have _h555 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h556 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicJTINVRQPEKBV _ _ _ Shared01.factMUSILDZ3FJW3 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factLGXQSHQMVQ6B : ¬(TopologyByExample.DimAtMostOneSpace (spRRY54SPZOSLT)) :=
  have _h559 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h560 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicJTINVRQPEKBV _ _ _ Shared01.factU3BKNHRGSD2Z («conditional_rule.product-dim-at-most-one-reflects» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factIHQLDXJ76P67 : TopologyByExample.FiniteDimensionalSpace (spRRY54SPZOSLT) :=
  propLogicOEBMWQOFVK6O _ _ _ _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factVY23KZ7DLLLP («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact2KFXXRJ7AOMG : TopologyByExample.CountableDimensionalSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factXX2IP5AIBPUC Shared01.fact77LN7WUJLJ3E (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factPMXCIQYDRW3U : NormalSpace (spRRY54SPZOSLT) :=
  have _h568 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic4OFN7ABRPNTA _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factC6FJWP5GHAP6 («conditional_rule.product-with-discrete-first-factor-normal» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact5Q7VSIBPY62H : TopologyByExample.WeaklyInfiniteDimensionalSpace (spRRY54SPZOSLT) :=
  propLogicIRMZMUXRMMDI _ _ _ factPMXCIQYDRW3U factIHQLDXJ76P67 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (spRRY54SPZOSLT)))
private theorem factFVQPP72EJTNY : TopologicalSpace.IsCompletelyMetrizableSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact4NCCQX6AJKOT Shared01.factMKHSQ2OZ3IVM (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Bool)) (Y := (Circle × Circle)))
private theorem factMHZ4BZJMYUKQ : TopologicalSpace.SeparableSpace (spRRY54SPZOSLT) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factHBQD4VHIGSBB Shared01.factJD2OTRVZU7KU (fun _ _ ↦ «conditional_rule.product-separable» (X := (Bool)) (Y := (Circle × Circle)))
private theorem fact2INSRGSOLZOX : ¬(PreconnectedSpace (spHLNBRKYTO67O)) :=
  have _h576 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h577 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factCSVRGHKQ4EJC : ¬(TopologyByExample.PathPreconnectedSpace (spHLNBRKYTO67O)) :=
  have _h580 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h581 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factQ4AYNVVTPGOW : ¬(LocallyConnectedSpace (spHLNBRKYTO67O)) :=
  have _h584 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h585 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factGWFNILMQDQ7H : ¬(TopologyByExample.BiconnectedSpace (spHLNBRKYTO67O)) :=
  have _h588 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h589 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicAQEP42RROULG _ _ _ Shared01.factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factF7DYWOUVDFRF : ¬(TopologyByExample.HasDispersionPoint (spHLNBRKYTO67O)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact3KRUHEFSTKZ2 : ¬(DiscreteTopology (spHLNBRKYTO67O)) :=
  have _h594 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFMFBO3QBI4TO _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factK6NQ4IYYUYZJ : ¬(ContractibleSpace (spHLNBRKYTO67O)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factMR47PN6NN7VJ : ¬(TopologyByExample.FixedPointProperty (spHLNBRKYTO67O)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factFGYCVQ3YRKDG : CompactSpace (spHLNBRKYTO67O) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV Shared01.factQYXZBQYYA5PO (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem fact4SBQH62YBBPQ : LocallyCompactSpace (spHLNBRKYTO67O) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factTTOL2UZI6OBG Shared01.factAHCI5FDWO6DS (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factQMFUFPARWZ6B : ¬(TopologyByExample.NowhereLocallyCompactSpace (spHLNBRKYTO67O)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3AJ6HM64QSIP Shared01.factK2UO2IWZZCW6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factW2PVDG2UCGSL : ¬(TopologyByExample.HasIsolatedPoint (spHLNBRKYTO67O)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factT4CHKT7X2TB3 : ¬(TopologyByExample.HomogeneousSpace (spHLNBRKYTO67O)) :=
  have _h609 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h610 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.fact2B2YZ4FBU24H Shared01.factJU6ORPKVGYHM («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factDH4HOII5CUON : ¬(TopologyByExample.BihomogeneousSpace (spHLNBRKYTO67O)) :=
  propLogicHSOW4744KAQM _ _ factT4CHKT7X2TB3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spHLNBRKYTO67O)))
private theorem fact4S6DWTFOIMW3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spHLNBRKYTO67O)) :=
  have _h615 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h616 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factY4JKAKQJQ4AV Shared01.factK6ZP6FDQYJS2 Shared01.fact2B2YZ4FBU24H Shared01.fact6NLSTDJXRVRT Shared01.factJU6ORPKVGYHM («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factTQR4ECGJRVBU : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHLNBRKYTO67O)) :=
  propLogicHSOW4744KAQM _ _ factDH4HOII5CUON (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spHLNBRKYTO67O)))
private theorem fact72M7OUWJIF6E : ¬(TopologyByExample.RigidSpace (spHLNBRKYTO67O)) :=
  have _h621 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h622 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
private theorem factHRUUBRN4Z235 : ¬(∃ o : LinearOrder (spHLNBRKYTO67O), @OrderTopology (spHLNBRKYTO67O) _ o.toPreorder) :=
  have _h625 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h626 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared01.factQYXZBQYYA5PO Shared01.factJHDUQGS74DS6 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFJ6NAZEWNRW6 : Nonempty (spHLNBRKYTO67O) := by
  have h631 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h631
  have h632 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  let : Nonempty TopologyByExample.CombSpace := h632
  have h630 : Nonempty (spHLNBRKYTO67O) := inferInstance
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYEE65S4QJCCC : Nonempty ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) := by
  have h633 : Nonempty (spHLNBRKYTO67O) := conditionFJ6NAZEWNRW6
  let : Nonempty (spHLNBRKYTO67O) := h633
  have h629 : Nonempty ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) := inferInstance
  exact h629
private theorem factKLMBJI4J63KT : ¬(PreconnectedSpace (spGHOTY2UD77UT)) :=
  have _h634 : Nonempty ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) := conditionYEE65S4QJCCC
  have _h635 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factFBLRHHVH3WST : ¬(TopologyByExample.PathPreconnectedSpace (spGHOTY2UD77UT)) :=
  have _h638 : Nonempty ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) := conditionYEE65S4QJCCC
  have _h639 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact6XQJZOPXHTY7 : ¬(LocallyConnectedSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factMDBHCTJM5VB2 : ¬(LocallyConnectedSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact6XQJZOPXHTY7 («conditional_rule.sum-locally-connected» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factHCH2RNAMJO3Y : ¬(TopologyByExample.BiconnectedSpace (spGHOTY2UD77UT)) :=
  propLogicHSOW4744KAQM _ _ factKLMBJI4J63KT (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spGHOTY2UD77UT)))
private theorem factOUSGS5KR54M3 : ¬(TopologyByExample.HasCountableDispersionSet ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factJS3PWAUW7W23 : ¬(TopologyByExample.HasCountableDispersionSet (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOUSGS5KR54M3 («conditional_rule.sum-has-countable-dispersion-set» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factGTL4PQFQORAI : ¬(TopologyByExample.HasDispersionPoint (spGHOTY2UD77UT)) :=
  propLogicBTI3WTX5LYSO _ _ factJS3PWAUW7W23 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spGHOTY2UD77UT)))
private theorem factPW6FDMHNYQRE : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPDWEVWCFDQNH («conditional_rule.sum-totally-path-disconnected» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem fact2C2O57X7MBSP : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPW6FDMHNYQRE («conditional_rule.sum-totally-path-disconnected» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factCJW7O54TVZPB : ¬(TotallyDisconnectedSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5V67AURSBOQR («conditional_rule.sum-totally-disconnected» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factBI5432R25HVP : ¬(TotallyDisconnectedSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCJW7O54TVZPB («conditional_rule.sum-totally-disconnected» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factRBZC2PTOFFFD : ¬(TotallySeparatedSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSK7DPXAE2V2H («conditional_rule.sum-totally-separated» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factZSW3VKBFTGAY : ¬(TotallySeparatedSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRBZC2PTOFFFD («conditional_rule.sum-totally-separated» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factOWUSLJEDIWZ4 : ¬(ZeroDimensionalSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM7L2FK22O2MD («conditional_rule.sum-zero-dimensional» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem fact5TIJKMUAALYG : ¬(ZeroDimensionalSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOWUSLJEDIWZ4 («conditional_rule.sum-zero-dimensional» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact6EXO5IJNTUZ2 : ¬(TopologyByExample.ScatteredSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factIR3U7ZT4227F : ¬(TopologyByExample.ScatteredSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact6EXO5IJNTUZ2 («conditional_rule.sum-scattered» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact6YRIUATJVQ27 : ¬(DiscreteTopology ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factWVCKAZBYTN6J : ¬(DiscreteTopology (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact6YRIUATJVQ27 («conditional_rule.sum-discrete» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factASYTMHZIC34K : ¬(TopologyByExample.PunctiformSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTQBRA5475KYZ («conditional_rule.sum-punctiform» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factYSTFESJB34US : ¬(TopologyByExample.PunctiformSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factASYTMHZIC34K («conditional_rule.sum-punctiform» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact2CY5B53HZPOO : ¬(ContractibleSpace (spGHOTY2UD77UT)) :=
  propLogicHSOW4744KAQM _ _ factFBLRHHVH3WST (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spGHOTY2UD77UT)))
private theorem factYXL2BDL7F2ZL : ¬(TopologyByExample.FixedPointProperty (spGHOTY2UD77UT)) :=
  propLogicBTI3WTX5LYSO _ _ factKLMBJI4J63KT (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spGHOTY2UD77UT)))
private theorem factD3WNDUD6POX6 : ¬(CompactSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factQPWK5Y3DN6UL : ¬(CompactSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factD3WNDUD6POX6 («conditional_rule.sum-compact» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factB3YRTDCLLQTL : ¬(LocallyCompactSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem fact5ORXP3KSOD3Z : ¬(LocallyCompactSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factB3YRTDCLLQTL («conditional_rule.sum-locally-compact» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factIUGAROX6QLH3 : ¬(SigmaCompactSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factWUEJSMRRWCQ7 : ¬(SigmaCompactSpace (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIUGAROX6QLH3 («conditional_rule.sum-sigma-compact» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factQZ75MGQRLY5H : ¬(TopologyByExample.NowhereLocallyCompactSpace (spGHOTY2UD77UT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAJR5NRAWK52N : TopologyByExample.HasIsolatedPoint (spGHOTY2UD77UT) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factTAKT53EXAXDO : ¬(TopologyByExample.HomogeneousSpace (spGHOTY2UD77UT)) :=
  have _h702 : Nonempty ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) := conditionYEE65S4QJCCC
  have _h703 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ fact6XQJZOPXHTY7 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAFDWABBCCR2N : ¬(TopologyByExample.BihomogeneousSpace (spGHOTY2UD77UT)) :=
  propLogicHSOW4744KAQM _ _ factTAKT53EXAXDO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spGHOTY2UD77UT)))
private theorem factLU6QPBVOLHJL : TopologicalSpace.SeparableSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6KLGKMT6W7RE Shared01.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factGIK472YS23R2 : ¬(TopologyByExample.HasIsolatedPoint ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicJZ4QQWTL2QRT _ _ _ factW2PVDG2UCGSL Shared01.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factU6R3YYWN3R7Z : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ Shared01.fact6KLGKMT6W7RE Shared01.factS3AVZIU5ZFIB fact4SBQH62YBBPQ Shared01.factGDJQ7ZHE2WSR fact4S6DWTFOIMW3 («conditional_rule.sum-lc-nlc-symmetry» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factEQMPSZ3I5ZTU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGHOTY2UD77UT)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ factLU6QPBVOLHJL Shared01.factHBQD4VHIGSBB factGIK472YS23R2 Shared01.fact7MBE5QM3AHDX factU6R3YYWN3R7Z («conditional_rule.sum-crowded-discrete-symmetry» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factMQUQI6HIJLCQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGHOTY2UD77UT)) :=
  propLogicHSOW4744KAQM _ _ factAFDWABBCCR2N (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spGHOTY2UD77UT)))
private theorem factSTJJDH7IW37U : ¬(TopologyByExample.RigidSpace (spGHOTY2UD77UT)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAJ5GNZQPAHGE : SecondCountableTopology ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWHGOCHSCTOPR Shared01.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factHO7XP2QBNF76 : SecondCountableTopology (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAJ5GNZQPAHGE Shared01.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact3S2RHDTGTOLV : ¬(TopologyByExample.EmbeddableInRealLine ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLCWV7TFFJW4C («conditional_rule.sum-embeddable-in-real-line» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem fact3PM6MJ25EBVH : ¬(TopologyByExample.EmbeddableInRealLine (spGHOTY2UD77UT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3S2RHDTGTOLV («conditional_rule.sum-embeddable-in-real-line» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3MCO7ROS74YD : ¬(∃ o : LinearOrder (spGHOTY2UD77UT), @OrderTopology (spGHOTY2UD77UT) _ o.toPreorder) := by
  have h728 : (SecondCountableTopology (spGHOTY2UD77UT)) → (∃ o : LinearOrder (spGHOTY2UD77UT), @OrderTopology (spGHOTY2UD77UT) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spGHOTY2UD77UT)) := by
    clear * -
    let X : Type _ := spGHOTY2UD77UT
    intro h1 h2
    let : SecondCountableTopology (spGHOTY2UD77UT) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spGHOTY2UD77UT))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spGHOTY2UD77UT))
  have h719 : ¬(∃ o : LinearOrder (spGHOTY2UD77UT), @OrderTopology (spGHOTY2UD77UT) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spGHOTY2UD77UT)) (∃ o : LinearOrder (spGHOTY2UD77UT), @OrderTopology (spGHOTY2UD77UT) _ o.toPreorder) (SecondCountableTopology (spGHOTY2UD77UT)) factHO7XP2QBNF76 fact3PM6MJ25EBVH h728
  exact h719
private theorem factSTSH2DHKLYRB : TopologyByExample.DimAtMostOneSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMXSPFSYQVGWX Shared01.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factFBK5DAL6NXLK : TopologyByExample.DimAtMostOneSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSTSH2DHKLYRB Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem fact7MZNHOFYOB2K : TopologyByExample.FiniteDimensionalSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBXRNJ6674D2X Shared01.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factKUB25LULNGIO : TopologyByExample.FiniteDimensionalSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7MZNHOFYOB2K Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factD5UVE24DTW66 : TopologyByExample.CountableDimensionalSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUASZ7O7II5JX Shared01.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factXFOD52GEJAGF : TopologyByExample.CountableDimensionalSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factD5UVE24DTW66 Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factH6RMNUVUTX2O : TopologyByExample.WeaklyInfiniteDimensionalSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSHKVWXFFGCNI Shared01.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factYRNABTDSIHOV : TopologyByExample.WeaklyInfiniteDimensionalSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factH6RMNUVUTX2O Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAV7QY3FGJXHV : TopologicalSpace.IsCompletelyMetrizableSpace ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSJIAR5TQODOH Shared01.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (spHLNBRKYTO67O)) (Y := (ℕ → ℕ)))
private theorem factL5KSZYP75FRG : TopologicalSpace.IsCompletelyMetrizableSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAV7QY3FGJXHV Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factKRPEMW6E7BPE : TopologicalSpace.SeparableSpace (spGHOTY2UD77UT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factLU6QPBVOLHJL Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := ((spHLNBRKYTO67O) ⊕ (ℕ → ℕ))) (Y := (Bool)))
private theorem factAQQ7HFI6AODB : ¬(PreconnectedSpace (spEPNF57LBY2F2)) :=
  have _h752 : Nonempty (spHLNBRKYTO67O) := conditionFJ6NAZEWNRW6
  have _h753 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact2SP36R7ZFQID : ¬(TopologyByExample.PathPreconnectedSpace (spEPNF57LBY2F2)) :=
  have _h756 : Nonempty (spHLNBRKYTO67O) := conditionFJ6NAZEWNRW6
  have _h757 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factIVVRDT4ZRITZ : ¬(LocallyConnectedSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQ4AYNVVTPGOW («conditional_rule.sum-locally-connected» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact4M3LJA2SERMC : ¬(TopologyByExample.BiconnectedSpace (spEPNF57LBY2F2)) :=
  propLogicHSOW4744KAQM _ _ factAQQ7HFI6AODB (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spEPNF57LBY2F2)))
private theorem factBQULXR4QR7E6 : ¬(TopologyByExample.HasCountableDispersionSet (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBCNCWBXL2ZEJ («conditional_rule.sum-has-countable-dispersion-set» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factX5KY5VCCH7MK : ¬(TopologyByExample.HasDispersionPoint (spEPNF57LBY2F2)) :=
  propLogicBTI3WTX5LYSO _ _ factBQULXR4QR7E6 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spEPNF57LBY2F2)))
private theorem fact44YBYI262DEV : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPDWEVWCFDQNH («conditional_rule.sum-totally-path-disconnected» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact73JDXMWEKUGB : ¬(TotallyDisconnectedSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5V67AURSBOQR («conditional_rule.sum-totally-disconnected» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factGTN4CYK3WTDY : ¬(TotallySeparatedSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSK7DPXAE2V2H («conditional_rule.sum-totally-separated» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact7KHMCCGO6WGF : ¬(ZeroDimensionalSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM7L2FK22O2MD («conditional_rule.sum-zero-dimensional» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact7BKBZ7CQ77IA : ¬(TopologyByExample.ScatteredSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPKAMQTGO2AYN («conditional_rule.sum-scattered» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factWTDBYULTAONT : ¬(DiscreteTopology (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact3KRUHEFSTKZ2 («conditional_rule.sum-discrete» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact3BIF45NCL4MU : ¬(TopologyByExample.PunctiformSpace (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTQBRA5475KYZ («conditional_rule.sum-punctiform» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factJJG3E7OQDUBY : ¬(ContractibleSpace (spEPNF57LBY2F2)) :=
  propLogicHSOW4744KAQM _ _ fact2SP36R7ZFQID (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spEPNF57LBY2F2)))
private theorem factQ5JITAE3YI7F : ¬(TopologyByExample.FixedPointProperty (spEPNF57LBY2F2)) :=
  propLogicBTI3WTX5LYSO _ _ factAQQ7HFI6AODB (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spEPNF57LBY2F2)))
private theorem factTIXMKELZU7XB : CompactSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFGYCVQ3YRKDG Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factJMSYSB4VMCLC : LocallyCompactSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact4SBQH62YBBPQ Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factNFDRAFD3KKZS : SigmaCompactSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7H4LJURTY7OG Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factPSOHNE2EHED3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spEPNF57LBY2F2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW2WRIPCSCDLL («conditional_rule.sum-nowhere-locally-compact» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factBLDUBJGCAPT3 : TopologyByExample.HasIsolatedPoint (spEPNF57LBY2F2) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact3YXVFVDUT6LT : ¬(TopologyByExample.HomogeneousSpace (spEPNF57LBY2F2)) :=
  have _h796 : Nonempty (spHLNBRKYTO67O) := conditionFJ6NAZEWNRW6
  have _h797 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicTFPEMK7M3Q2Y _ _ _ factQ4AYNVVTPGOW Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factEW24OZDTQIU7 : ¬(TopologyByExample.BihomogeneousSpace (spEPNF57LBY2F2)) :=
  propLogicHSOW4744KAQM _ _ fact3YXVFVDUT6LT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEPNF57LBY2F2)))
private theorem factDUXWAQXI6RAQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spEPNF57LBY2F2)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared01.fact6KLGKMT6W7RE Shared01.factHBQD4VHIGSBB factW2PVDG2UCGSL Shared01.fact7MBE5QM3AHDX fact4S6DWTFOIMW3 («conditional_rule.sum-crowded-discrete-symmetry» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factGK4RP3B32S6X : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEPNF57LBY2F2)) :=
  propLogicHSOW4744KAQM _ _ factEW24OZDTQIU7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spEPNF57LBY2F2)))
private theorem factGUCELO7WCLCA : ¬(TopologyByExample.RigidSpace (spEPNF57LBY2F2)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact7L7OVZFEWGX2 : ¬(∃ o : LinearOrder (spEPNF57LBY2F2), @OrderTopology (spEPNF57LBY2F2) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factFGYCVQ3YRKDG Shared01.factDQORMFDCDOSA factHRUUBRN4Z235 («conditional_rule.sum-linearly-orderable-compact» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factK7VABG5WJP5B : ¬(TopologyByExample.EmbeddableInRealLine (spEPNF57LBY2F2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLCWV7TFFJW4C («conditional_rule.sum-embeddable-in-real-line» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact7Z6GPIQLICWX : TopologyByExample.DimAtMostOneSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMXSPFSYQVGWX Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact3EVWWLHUKCOA : TopologyByExample.FiniteDimensionalSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBXRNJ6674D2X Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factCIRBQZB5KRH7 : TopologyByExample.CountableDimensionalSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUASZ7O7II5JX Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact47HPAQZESR5G : TopologyByExample.WeaklyInfiniteDimensionalSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSHKVWXFFGCNI Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factY53QCUG3Z3ZV : TopologicalSpace.IsCompletelyMetrizableSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSJIAR5TQODOH Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem factX2IWV2IVBNPK : TopologicalSpace.SeparableSpace (spEPNF57LBY2F2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6KLGKMT6W7RE Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (spHLNBRKYTO67O)) (Y := (Bool)))
private theorem fact7HBBQ7VOZAEG : TopologyByExample.DoorSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h829 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h829
  have h828 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h829
    exact (inferInstance))
  exact h828
private theorem factGVLYW6TCTDSW : TopologyByExample.HasClosedPoint ℕ :=
  have _h830 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2ONNXVYZFURY _ _ fact7HBBQ7VOZAEG (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
private theorem fact6K36AVJNGGRM : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ factGVLYW6TCTDSW («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
private theorem factQHDAQV6U3JYG : ¬(PreconnectedSpace (sp3EF6XIRYSNFB)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factCSCEZPFMP6G3 («conditional_rule.wedge-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factX34GOFO5E4U5 : ¬(TopologyByExample.PathPreconnectedSpace (sp3EF6XIRYSNFB)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factOTZK2M43WBOQ («conditional_rule.wedge-path-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factNSWOUV7TBXD3 : ¬(LocallyConnectedSpace (sp3EF6XIRYSNFB)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factVKESGRVJNIVL («conditional_rule.wedge-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factGCLY5WWCVRXM : ¬(TopologyByExample.BiconnectedSpace (sp3EF6XIRYSNFB)) :=
  propLogicHSOW4744KAQM _ _ factQHDAQV6U3JYG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp3EF6XIRYSNFB)))
private theorem fact2DXSL6EILBXB : ¬(TopologyByExample.HasDispersionPoint (sp3EF6XIRYSNFB)) :=
  propLogicBTI3WTX5LYSO _ _ factGCLY5WWCVRXM (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (sp3EF6XIRYSNFB)))
private theorem factKKW5K2PWFEWX : TopologyByExample.TotallyPathDisconnectedSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factJENTAEOU43NR Shared01.factNP27VFGVYMOH («conditional_rule.wedge-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact4AHWW2AU6DV6 : TotallyDisconnectedSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factY4JKAKQJQ4AV Shared01.factV7XBV4C2KWCK («conditional_rule.wedge-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factNW2ZTR24MDW4 : TotallySeparatedSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factXVIM4DI57N57 Shared01.factJBM57BVFZCP3 («conditional_rule.wedge-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factR3QAAUNR4IW7 : ZeroDimensionalSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factGEQMZFXENIYF Shared01.factTIHFQXKXT73R («conditional_rule.wedge-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factCFOVITGHRNY6 : ¬(TopologyByExample.ScatteredSpace (sp3EF6XIRYSNFB)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.fact2ONFMS7XFVY7 («conditional_rule.wedge-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factBTRMR577LKF2 : ¬(DiscreteTopology (sp3EF6XIRYSNFB)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factGSPCVKOYXBRA («conditional_rule.wedge-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factL7OQQMPAPF3A : TopologyByExample.PunctiformSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factY2RQGTUFGCS6 Shared01.factEMKLXKW74JXR («conditional_rule.wedge-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factUVRTRAVB5UA3 : TopologyByExample.HasCountableDispersionSet (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factOILS73XWGSG5 Shared01.factRX3P67KREOVR («conditional_rule.wedge-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factTXU4XEHH6YTR : ¬(ContractibleSpace (sp3EF6XIRYSNFB)) :=
  propLogicTRH5IU64QYWH _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factDUINIUEK3D2S («conditional_rule.wedge-contractible-reflects» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factPWRHFCAX46DL : ¬(TopologyByExample.FixedPointProperty (sp3EF6XIRYSNFB)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factOSOOI27CLHLC («conditional_rule.wedge-fixed-point-property» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact4KPPQL6SYEMB : ¬(CompactSpace (sp3EF6XIRYSNFB)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factBA33FGCTH5EN («conditional_rule.wedge-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factMDHHI7H5FRBC : ¬(LocallyCompactSpace (sp3EF6XIRYSNFB)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factHT7FBYJWUBAC («conditional_rule.wedge-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factQ6NFVN5B4XYA : ¬(SigmaCompactSpace (sp3EF6XIRYSNFB)) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factBM7UF4J5AFFP («conditional_rule.wedge-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factSK2SPO45GMKY : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp3EF6XIRYSNFB)) :=
  propLogicXHR6A53Y56XK _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factE6LKLEVN3DST Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD («conditional_rule.wedge-not-nlc-lc-crowded» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factHHDK53KTD3BH : ¬(TopologyByExample.HasIsolatedPoint (sp3EF6XIRYSNFB)) :=
  propLogicIF3NYGUHYQCB _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.fact3U4CR55TYHCD Shared01.factA4WH2RFKMWJX («conditional_rule.wedge-no-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem fact2WQRQE375IMC : ¬(TopologyByExample.HomogeneousSpace (sp3EF6XIRYSNFB)) :=
  propLogicEH4NZPCSFMYF _ _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factE6LKLEVN3DST Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD Shared01.factGDJQ7ZHE2WSR («conditional_rule.wedge-not-homogeneous-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factP3KR2VGCSAS3 : ¬(TopologyByExample.BihomogeneousSpace (sp3EF6XIRYSNFB)) :=
  propLogicHSOW4744KAQM _ _ fact2WQRQE375IMC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3EF6XIRYSNFB)))
private theorem factKL3KFNP7JJJJ : SecondCountableTopology (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factBT7MKTLRPNFQ Shared01.factKH3PD26I725J («conditional_rule.wedge-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factDQ7GQYWRNGIQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3EF6XIRYSNFB)) :=
  propLogicCJGLSFPCILK6 _ _ _ _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factE6LKLEVN3DST factKL3KFNP7JJJJ Shared01.factTTOL2UZI6OBG Shared01.fact3U4CR55TYHCD Shared01.factGDJQ7ZHE2WSR («conditional_rule.wedge-not-cdh-lc-crowded-nlc» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factMLLXNT43CTGT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3EF6XIRYSNFB)) :=
  propLogicHSOW4744KAQM _ _ factP3KR2VGCSAS3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3EF6XIRYSNFB)))
private theorem fact43YIGMOAE6SG : TopologicalSpace.IsCompletelyMetrizableSpace (sp3EF6XIRYSNFB) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factF3TXXHE7LFMZ Shared01.factBBYOC3E5WOK3 («conditional_rule.wedge-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factESMZWOBTKKPD : ¬(TopologyByExample.RigidSpace (sp3EF6XIRYSNFB)) :=
  propLogicWBBTYHPJ47UW _ _ _ _ _ factR3QAAUNR4IW7 fact43YIGMOAE6SG factKL3KFNP7JJJJ factBTRMR577LKF2 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (sp3EF6XIRYSNFB)))
private theorem factOJVY23OBBOCR : T1Space (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.fact5GLI347YJ3VN Shared01.fact2BL7I3WPHVZ6 («conditional_rule.wedge-t1» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQCX4AJVPZ5RO : ∃ o : LinearOrder (sp3EF6XIRYSNFB), @OrderTopology (sp3EF6XIRYSNFB) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h889 : (ZeroDimensionalSpace (sp3EF6XIRYSNFB)) → (SecondCountableTopology (sp3EF6XIRYSNFB)) → (T1Space (sp3EF6XIRYSNFB)) → (∃ o : LinearOrder (sp3EF6XIRYSNFB), @OrderTopology (sp3EF6XIRYSNFB) _ o.toPreorder) := by
      clear * -
      let X : Type _ := sp3EF6XIRYSNFB
      intro h1 h2 h3
      let : ZeroDimensionalSpace (sp3EF6XIRYSNFB) := h1
      let : SecondCountableTopology (sp3EF6XIRYSNFB) := h2
      let : T1Space (sp3EF6XIRYSNFB) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (sp3EF6XIRYSNFB), @OrderTopology (sp3EF6XIRYSNFB) _ o.toPreorder)
    have h886 : ∃ o : LinearOrder (sp3EF6XIRYSNFB), @OrderTopology (sp3EF6XIRYSNFB) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (sp3EF6XIRYSNFB), @OrderTopology (sp3EF6XIRYSNFB) _ o.toPreorder) (SecondCountableTopology (sp3EF6XIRYSNFB)) (T1Space (sp3EF6XIRYSNFB)) (ZeroDimensionalSpace (sp3EF6XIRYSNFB)) factR3QAAUNR4IW7 factKL3KFNP7JJJJ factOJVY23OBBOCR h889
    exact h886
private theorem factW5LKHSIVQA6E : TopologyByExample.EmbeddableInRealLine (sp3EF6XIRYSNFB) :=
  propLogic2LR5MIIPGYPF _ _ _ _ factR3QAAUNR4IW7 factKL3KFNP7JJJJ factOJVY23OBBOCR (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (sp3EF6XIRYSNFB)))
private theorem factCAL2QXQN2RH4 : TopologyByExample.DimAtMostOneSpace (sp3EF6XIRYSNFB) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.fact5VIXBCMLH6JQ Shared01.fact37ECF7CLB6QH («conditional_rule.wedge-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factZQ5G463JGRYE : TopologyByExample.FiniteDimensionalSpace (sp3EF6XIRYSNFB) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.fact5SAU2OFNOG4O Shared01.factFQWOGDOBUFFM («conditional_rule.wedge-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factIU2BSC5C2HEI : TopologyByExample.CountableDimensionalSpace (sp3EF6XIRYSNFB) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factZDS34OKY6BV2 Shared01.factIVZVLOMIR6MT («conditional_rule.wedge-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factX2KHH2BGV3RX : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factHCNIYY7Z4PX2 Shared01.factODQBWEYKKRH5 («conditional_rule.wedge-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factAE3ZTMNVYVA3 : TopologicalSpace.SeparableSpace (sp3EF6XIRYSNFB) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ Shared01.factZK7LVUQ5S7B4 fact6K36AVJNGGRM Shared01.factK6ZP6FDQYJS2 Shared01.factS3AVZIU5ZFIB («conditional_rule.wedge-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℕ)))
private theorem factHZWDEQJB3JQ6 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h903 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h904 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem factTOTLM5XESGQ2 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h907 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h908 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
private theorem factKWDCWD4QVTPN : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicHSOW4744KAQM _ _ factHZWDEQJB3JQ6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact2SPZZQ72HXEH : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factG5PJV4MCKXPT Shared01.factIVLTXHFEXM4G («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
private theorem factW62XCFDPF22U : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicNXLAYIACK4BU _ _ _ fact2SPZZQ72HXEH factQTLOJS32QTQB (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factOTPJNRTZAPWN : TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact3KRTAGDIALHW Shared01.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (Bool)))
private theorem factHKUUJEX7IMYY : ¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicHSOW4744KAQM _ _ factTOTLM5XESGQ2 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factGT4LGH5L5WRR : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHZWDEQJB3JQ6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factMFUFKZ3NPAIT : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact4WUNBJAIIFDP Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
private theorem factITI4YDBZKOYO : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h925 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h926 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMZQVVX55HZD _ _ _ _ _ Shared01.factV37E7SMVNWYK Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-mismatch-not-homogeneous» (X := (unitInterval)) (Y := (Bool)))
private theorem factIK3ONDD2NJXQ : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicHSOW4744KAQM _ _ factITI4YDBZKOYO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact3NARSHNHZYCU : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space) := TopologyByExample.PolishSpaces.intervalTwoPoints_not_cdh
private theorem factYQIZWFHYHOVJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicHSOW4744KAQM _ _ factIK3ONDD2NJXQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGMNH2M7AHNME : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h933 : (((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := Bool
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))
    have h932 : ∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder := propLogicWCOUL6QGTS24 (CompactSpace Bool) (CompactSpace unitInterval) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared01.fact4WUNBJAIIFDP Shared01.factDQORMFDCDOSA Shared01.fact3J46DJHMDNEY Shared01.factGYGYREBIPDVU h933
    exact h932
private theorem fact532RS7SSZCVP : TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factCXLT2KSOIZ5H Shared01.factUALHLJXZ5F6V («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (Bool)))
private theorem factMPKYSSJRANOK : TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factDQ6VXZR7LGYD Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h939 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h939
private theorem factFIVIR5L4ZHAU : ¬(PreconnectedSpace (spVQVF6J2MA7AZ)) :=
  have _h940 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h941 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factFJ5UMAJ6BCJG : ¬(TopologyByExample.PathPreconnectedSpace (spVQVF6J2MA7AZ)) :=
  have _h944 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h945 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factW7NMYPIFG5B5 : ¬(LocallyConnectedSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factABQDUDOQLIZB («conditional_rule.sum-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factYD23UGB6GQ2F : ¬(TopologyByExample.BiconnectedSpace (spVQVF6J2MA7AZ)) :=
  propLogicHSOW4744KAQM _ _ factFIVIR5L4ZHAU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spVQVF6J2MA7AZ)))
private theorem factTUMPGB3LDP34 : ¬(TopologyByExample.HasCountableDispersionSet (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factC7CDT57MZ3CY («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factWPWKDX2AVF2G : ¬(TopologyByExample.HasDispersionPoint (spVQVF6J2MA7AZ)) :=
  propLogicBTI3WTX5LYSO _ _ factTUMPGB3LDP34 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spVQVF6J2MA7AZ)))
private theorem factEDIVOZIYR4KI : TopologyByExample.TotallyPathDisconnectedSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOK3WXO3O6VCW Shared01.factV6SRVIS74AII («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factUZNGLQP5H5H2 : ¬(TotallyDisconnectedSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factA7HAZE5C7Y42 («conditional_rule.sum-totally-disconnected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact6243XRBBLN4I : ¬(TotallySeparatedSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBV3JTGQPYEA4 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factMIBDT6I2W7PD : ¬(ZeroDimensionalSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7BZTQGJJIPSU («conditional_rule.sum-zero-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factOGWI77OO6KZ3 : ¬(TopologyByExample.ScatteredSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYAEYNQLWDEMV («conditional_rule.sum-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact524FB6XEJSLC : ¬(DiscreteTopology (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHKCI6A7S3GIU («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact7UPZWYF5Z4RH : ¬(TopologyByExample.PunctiformSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHMVI7QETKC5R («conditional_rule.sum-punctiform» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factN2VUCOI7LAF6 : ¬(ContractibleSpace (spVQVF6J2MA7AZ)) :=
  propLogicHSOW4744KAQM _ _ factFJ5UMAJ6BCJG (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spVQVF6J2MA7AZ)))
private theorem factQHERYZL7FN4J : ¬(TopologyByExample.FixedPointProperty (spVQVF6J2MA7AZ)) :=
  propLogicBTI3WTX5LYSO _ _ factFIVIR5L4ZHAU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spVQVF6J2MA7AZ)))
private theorem factPJHUK3I5I2JN : CompactSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSQYWQ4PUNCGW Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factQHRDEH3QEU3Y : LocallyCompactSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVPBI2YPC3ID6 Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factX4QLCJJMS3J3 : SigmaCompactSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXQ2SNNBXQTEZ Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factGBX42VLRD3FS : ¬(TopologyByExample.NowhereLocallyCompactSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2IBB6KPRKVW4 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factMQZTXS3A6LG7 : TopologyByExample.HasIsolatedPoint (spVQVF6J2MA7AZ) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact3ZW7E5PMPUPN : ¬(TopologyByExample.HomogeneousSpace (spVQVF6J2MA7AZ)) :=
  have _h984 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h985 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factABQDUDOQLIZB Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factB2G2NAHYN6UA : ¬(TopologyByExample.BihomogeneousSpace (spVQVF6J2MA7AZ)) :=
  propLogicHSOW4744KAQM _ _ fact3ZW7E5PMPUPN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVQVF6J2MA7AZ)))
private theorem factT4TRYRT2VIZ4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVQVF6J2MA7AZ)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ Shared01.factHYJZQQW54RY5 Shared01.factHBQD4VHIGSBB Shared01.fact22GOI2P5YV46 Shared01.fact7MBE5QM3AHDX Shared01.factN5REOUAPGHTB («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact34Z53UICNQST : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVQVF6J2MA7AZ)) :=
  propLogicHSOW4744KAQM _ _ factB2G2NAHYN6UA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVQVF6J2MA7AZ)))
private theorem fact3PGEEPVJX72J : ¬(TopologyByExample.RigidSpace (spVQVF6J2MA7AZ)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact6XEB4EV6U4EX («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact5APSNA5XB5QW : ¬(∃ o : LinearOrder (spVQVF6J2MA7AZ), @OrderTopology (spVQVF6J2MA7AZ) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factSQYWQ4PUNCGW Shared01.factDQORMFDCDOSA Shared01.factLIVZ7BLLFNHV («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact5PNHZUHTSELY : ¬(TopologyByExample.EmbeddableInRealLine (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMHO4QJXTO4IQ («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factPRZ2PPL2SSON : ¬(TopologyByExample.DimAtMostOneSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ3JJ5UA7YG3Z («conditional_rule.sum-dim-at-most-one» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact2INZIJ2JHGZX : ¬(TopologyByExample.FiniteDimensionalSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFENGZVUYHRPI («conditional_rule.sum-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem factHDEP5XDISOPG : ¬(TopologyByExample.CountableDimensionalSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHLEGV2KML7JN («conditional_rule.sum-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact564GOBQBNVKF : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spVQVF6J2MA7AZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGZGP7D5YX7FV («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact4VVRJ7IZL6CT : TopologicalSpace.IsCompletelyMetrizableSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMDDC64Z3OPYX Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
private theorem fact7PPDDASNGYPE : TopologicalSpace.SeparableSpace (spVQVF6J2MA7AZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHYJZQQW54RY5 Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h1012 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1012
private theorem factEWROGGE3FH4A : ¬(PreconnectedSpace (spX7QYXON5XBNY)) :=
  have _h1013 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1014 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factOHITEH4MJIUO : ¬(TopologyByExample.PathPreconnectedSpace (spX7QYXON5XBNY)) :=
  have _h1017 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1018 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factYJGZJED5H7G2 : LocallyConnectedSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7DCE5OJAYXNO factKC7RCIAAHQDG («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factOPI6UQAWG47K : ¬(TopologyByExample.BiconnectedSpace (spX7QYXON5XBNY)) :=
  propLogicHSOW4744KAQM _ _ factEWROGGE3FH4A (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spX7QYXON5XBNY)))
private theorem factE2IRURAKHF3O : T1Space (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factX7E4JT5B7UY7 fact2SPZZQ72HXEH («conditional_rule.sum-t1» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factRCK5Z74LBHQA : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factQTLOJS32QTQB («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factNURO3ANLTY6T : ¬(TopologyByExample.HasDispersionPoint (spX7QYXON5XBNY)) :=
  propLogicNXLAYIACK4BU _ _ _ factE2IRURAKHF3O factRCK5Z74LBHQA (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spX7QYXON5XBNY)))
private theorem fact7DVPIDA4VVVZ : ¬(TotallyDisconnectedSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factCE2DJK43Y5G7 («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factKJZYPXPPRIJ4 : ¬(TotallySeparatedSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7UHLUFCWDEVV («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factIT4FXVI6PWMH : ¬(ZeroDimensionalSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ fact3YIEK4B5BVS3 («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factQ2CPNPWC7MNR : ¬(TopologyByExample.ScatteredSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factPUU37MOWQJSG («conditional_rule.sum-scattered» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factI6HJILDZF7UX : ¬(DiscreteTopology (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factT7P57JJHLDM4 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factVE5JTBCPRU6W : ¬(TopologyByExample.PunctiformSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factGY3WPIIZTCF3 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factOIIPBDEVHDZM : TopologyByExample.HasCountableDispersionSet (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factELSCXGGM4ND5 factOTPJNRTZAPWN («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factVCFKWDHUHK2V : ¬(ContractibleSpace (spX7QYXON5XBNY)) :=
  propLogicHSOW4744KAQM _ _ factOHITEH4MJIUO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spX7QYXON5XBNY)))
private theorem factAGVKX5V3XFHA : ¬(TopologyByExample.FixedPointProperty (spX7QYXON5XBNY)) :=
  propLogicBTI3WTX5LYSO _ _ factEWROGGE3FH4A (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spX7QYXON5XBNY)))
private theorem factHQORHHZMYOCZ : ¬(CompactSpace (spX7QYXON5XBNY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact4WVQATHQLW7F : LocallyCompactSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factR2WCL74NM3XT fact2NYEJAZHZWNX («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factKZHPM7Q5YQS2 : SigmaCompactSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEFEUQ6U46UPG factXWCMX45EQ724 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact2RCOGJFHVS63 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factD7OC2FB3Q2M7 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factEI66WVSK6ZAH : TopologyByExample.HasIsolatedPoint (spX7QYXON5XBNY) :=
  propLogic6HVVHUFGWDES _ _ _ factIZVC6H3K6MDB («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factTQLGDFMSWWGN : ¬(TopologyByExample.HomogeneousSpace (spX7QYXON5XBNY)) :=
  propLogicDIZUGZOWZXQJ _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factYQUULD2MIZOO factIZVC6H3K6MDB («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factE44HFHOT2UZ2 : ¬(TopologyByExample.BihomogeneousSpace (spX7QYXON5XBNY)) :=
  propLogicHSOW4744KAQM _ _ factTQLGDFMSWWGN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spX7QYXON5XBNY)))
private theorem factWDHVXPFMJZN5 : SecondCountableTopology (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLYEEXVTCGFNW factPM3KFXSC43GZ («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factOTHZZXPI6Y6D : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (Bool)))
private theorem fact37C7MJO6JAFU : ¬(TopologyByExample.OpenOrbitsSpace (spX7QYXON5XBNY)) :=
  propLogicEORSNBC7IGRK _ _ _ factOTHZZXPI6Y6D («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factAK7PN46G4ZVW : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spX7QYXON5XBNY)) :=
  propLogicNDFIW4KYMVYV _ _ _ factWDHVXPFMJZN5 fact37C7MJO6JAFU (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spX7QYXON5XBNY)))
private theorem factESYQQNKH2GYL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spX7QYXON5XBNY)) :=
  propLogicHSOW4744KAQM _ _ factE44HFHOT2UZ2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spX7QYXON5XBNY)))
private theorem factZVT2WPGLCDYS : ¬(TopologyByExample.RigidSpace (spX7QYXON5XBNY)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact7XZMN7RIHKMS («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact3XA2IXJD3FOW : ¬(∃ o : LinearOrder (spX7QYXON5XBNY), @OrderTopology (spX7QYXON5XBNY) _ o.toPreorder) :=
  have _h1075 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  propLogic24Q66QM3P5G6 _ _ _ _ _ Shared01.factGL3NJRTX2I7V Shared01.fact2DAQQPSB2EQA factMFUFKZ3NPAIT Shared01.factORBRTPO755C3 («conditional_rule.sum-connected-homogeneous-compact-not-linearly-orderable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factXCUP6YRSM56G : TopologyByExample.EmbeddableInRealLine (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3HSLZOPX4KLE fact532RS7SSZCVP («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factUZCTARB4N74C : TopologyByExample.DimAtMostOneSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factOL5GHQGFV5EW factMPKYSSJRANOK («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factU43GETWR2KB3 : TopologyByExample.FiniteDimensionalSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSER6WPROXDCR factFVVXXCUMQPAF («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factUAQMVPYHYQWF : TopologyByExample.CountableDimensionalSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEHKAO3LN3XCQ factVFFOH4WQ7XS2 («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact4V2HHOYPZ3FN : TopologyByExample.WeaklyInfiniteDimensionalSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJ25XQY3ORFHA factNWK2EU5O3XBA («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem factRSNUZLTLJKAJ : TopologicalSpace.IsCompletelyMetrizableSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEBUKQLY4W6LC factXGNI5HC5ND6P («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
private theorem fact47Q7Z5QYMDJR : TopologicalSpace.SeparableSpace (spX7QYXON5XBNY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYCIQSXHZHR55 fact37YMHX2WAWDG («conditional_rule.sum-separable» (X := (ℝ)) (Y := (TopologyByExample.IntervalTwoPoints.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h1095 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h1095
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDAH7UBD5EXZZ : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := by
  have h1094 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h1094
  have h1096 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h1096
  have h1093 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
  exact h1093
private theorem fact245ABXN3AL3R : ¬(PreconnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1092 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1097 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factTV3HJ5QH7L6W : ¬(TopologyByExample.PathPreconnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1100 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1101 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factU43GAX5HT2PZ («conditional_rule.product-path-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact2IMAVS2NFC43 : ¬(LocallyConnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1104 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1105 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factA3KKOVEM3KC2 : ¬(TopologyByExample.BiconnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1108 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1109 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicAQEP42RROULG _ _ _ Shared01.factEEBQX33CKPRJ («conditional_rule.product-biconnected-factors» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factOSYJ74SQ55CB : ¬(TopologyByExample.HasDispersionPoint (sp6LVW4SRPVIBW)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factFLRVMLW33VNH («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factI2MD7WXOM4T5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1115 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1116 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factE5O74DQ6ZXEW («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFNLFP6SURBCP : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1118 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1119 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicEORSNBC7IGRK _ _ _ factI2MD7WXOM4T5 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factSJV4FCJ34C5L : ¬(TotallyDisconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1123 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1124 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factSBM5QDAJRNIY («conditional_rule.product-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGGWLBN2OF4I7 : ¬(TotallyDisconnectedSpace (sp6LVW4SRPVIBW)) :=
  have _h1126 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1127 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicEORSNBC7IGRK _ _ _ factSJV4FCJ34C5L («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact6NG4IRSXIKU5 : ¬(TotallySeparatedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1131 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1132 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factICPSLVHPHUYS : ¬(TotallySeparatedSpace (sp6LVW4SRPVIBW)) :=
  have _h1134 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1135 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicEORSNBC7IGRK _ _ _ fact6NG4IRSXIKU5 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDYQPBF6BVKQM : ¬(ZeroDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1139 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1140 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factVVQ3EROHXX7Z : ¬(ZeroDimensionalSpace (sp6LVW4SRPVIBW)) :=
  have _h1142 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1143 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicEORSNBC7IGRK _ _ _ factDYQPBF6BVKQM («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5LZOCZTLOKOI : ¬(TopologyByExample.ScatteredSpace (sp6LVW4SRPVIBW)) :=
  have _h1146 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1147 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact27HMXNIDRDTV : ¬(DiscreteTopology (sp6LVW4SRPVIBW)) :=
  have _h1150 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicFMFBO3QBI4TO _ _ Shared01.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factBQI5252TML2Z : ¬(TopologyByExample.PunctiformSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1154 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1155 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJQIE7F6F2NCH : ¬(TopologyByExample.PunctiformSpace (sp6LVW4SRPVIBW)) :=
  have _h1157 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1158 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicYVBQRYXDBRBZ _ _ _ factBQI5252TML2Z («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factCMK3MUC3PON2 : CompactSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
private theorem factW7LHOCWV4LYP : SigmaCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factCMK3MUC3PON2 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJQRUY7IQQQHN : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
private theorem fact77KVCTKR6ESF : CompletelyRegularSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5LOTZFMNZGXD : RegularSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ fact77KVCTKR6ESF (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGLAI7NN7NWMU : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
private theorem factDDJU4BIOFPKF : T2Space TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factGLAI7NN7NWMU (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factMNZKHACFIOB2 : T1Space TopologyByExample.RealProjectiveThreeSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factDDJU4BIOFPKF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factLAK6VNNGUWKS : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
private theorem factIB7KWTRLFESM : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicADI6QUMU4O5H _ _ _ _ _ factW7LHOCWV4LYP fact5LOTZFMNZGXD factMNZKHACFIOB2 factLAK6VNNGUWKS (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact6QCOWCGJJRFU : ¬(TopologyByExample.HasCountableDispersionSet (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1174 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1175 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ factIB7KWTRLFESM («conditional_rule.product-has-countable-dispersion-set-factors» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factPX7LWTTZ42CL : ¬(TopologyByExample.HasCountableDispersionSet (sp6LVW4SRPVIBW)) :=
  have _h1177 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1178 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicYVBQRYXDBRBZ _ _ _ fact6QCOWCGJJRFU («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDDS7EU55GC6D : ¬(ContractibleSpace (sp6LVW4SRPVIBW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factF6K452PFFS6X («conditional_rule.product-contractible» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factWLF3OQEY4WMT : ¬(TopologyByExample.FixedPointProperty (sp6LVW4SRPVIBW)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact5ITE72PPFH2G («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFD3N6IJLTPJW : CompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factEUOV4QI6ZDOG : CompactSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV factFD3N6IJLTPJW (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factQ7XVQMLE23S5 : LocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factGLAI7NN7NWMU factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factHTNLPKF6OMY7 : LocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factK6TBV6VPJPSI factQ7XVQMLE23S5 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factMUKKOUJVRWXX : LocallyCompactSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factTTOL2UZI6OBG factHTNLPKF6OMY7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFHR7JELCKCOF : SigmaCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTEVRI4M5X6D6 factW7LHOCWV4LYP (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact2W2W44L7QWEJ : SigmaCompactSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factH2QKYGLQH4PR factFHR7JELCKCOF (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJX4RO5WBGPZH : WeaklyLocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factCMK3MUC3PON2 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGYOWTWKU2ZWG : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace) :=
  have _h1203 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic27A7SAUGIGCQ _ _ factJX4RO5WBGPZH (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factVUKZUM5AQZHQ : ¬(TopologyByExample.NowhereLocallyCompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicRHGOBAVQJMDQ _ _ _ Shared01.factK6VRVHNZ5WVX factGYOWTWKU2ZWG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factHM6FYZYRFJX2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6LVW4SRPVIBW)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact3AJ6HM64QSIP factVUKZUM5AQZHQ («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZ4VGAJLPVJMM : ¬(TopologyByExample.HasIsolatedPoint (sp6LVW4SRPVIBW)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3U4CR55TYHCD («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factMD3BYFAFUGS5 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact3JRCBLNQNCUU : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factMD3BYFAFUGS5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factLYJKL3HH2JZW : TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact3YBNUIIUYUH2 fact3JRCBLNQNCUU (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJ537NJ3RSIEB : TopologyByExample.HomogeneousSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZ4LIDUUYOPXW factLYJKL3HH2JZW (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZWIL3UWSUMHQ : TopologyByExample.BihomogeneousSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factO3ML7JGPAGWD factMD3BYFAFUGS5 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZYXCVQT2RGCV : TopologyByExample.BihomogeneousSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMSWEGO4TOT2V factZWIL3UWSUMHQ (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact2IS5WB6FBBLZ : T2Space (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factWAWTMTDH57HF factDDJU4BIOFPKF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDDJ2IOUVHUCU : T2Space (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST fact2IS5WB6FBBLZ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factUTAO5GFDKGYO : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factGLAI7NN7NWMU factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-metrizable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factABTNTLCT7TFO : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factGLAI7NN7NWMU factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factH5P4VPK44MOI : SecondCountableTopology TopologyByExample.RealProjectiveThreeSpace :=
  propLogicB6XQEAJICZUX _ _ _ factUTAO5GFDKGYO factABTNTLCT7TFO (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factSTOGNAH6K5DY : SecondCountableTopology (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZMIH2WLE7WN7 factH5P4VPK44MOI (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factERDFACTTLVIG : SecondCountableTopology (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factBT7MKTLRPNFQ factSTOGNAH6K5DY (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factYELUXGYJE253 : RegularSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factF4RIIKJRLRUL fact5LOTZFMNZGXD (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factEJRBAYNMRL65 : RegularSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXV67EOTIOSKM factYELUXGYJE253 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDVWX535IMQZN : BaireSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factF3TXXHE7LFMZ (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem factMXVWA6YAETVL : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2ONNXVYZFURY _ _ Shared01.factF4RIIKJRLRUL (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (Circle)))
private theorem factG4PBHWUX7B2P : TopologyByExample.WellFilteredSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ fact5LOTZFMNZGXD (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factRBNGVWWA3DCQ : TopologyByExample.WellFilteredSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ factMXVWA6YAETVL factG4PBHWUX7B2P (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factKRVFNAZFF5KB : BaireSpace (sp6LVW4SRPVIBW) :=
  have _h1249 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1250 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicG2J6RBBCFYJZ _ _ _ _ _ _ _ factDVWX535IMQZN factHTNLPKF6OMY7 factRBNGVWWA3DCQ («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDITKCJXUU6K6 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6LVW4SRPVIBW)) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factDDJ2IOUVHUCU factERDFACTTLVIG factJ537NJ3RSIEB factEJRBAYNMRL65 factKRVFNAZFF5KB factJQIE7F6F2NCH fact2IMAVS2NFC43 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (sp6LVW4SRPVIBW)) (h7 := h7))
private theorem factIDEZMFQ5RRPH : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factUGFSLWTW37TR factJQRUY7IQQQHN (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJJ2PAT437XXV : TopologyByExample.AdmitsTopologicalGroupStructure (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJJDDGIYBJJG7 factIDEZMFQ5RRPH (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factXMWKUKM57DHR : ¬(TopologyByExample.RigidSpace (sp6LVW4SRPVIBW)) :=
  have _h1258 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1259 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicAQEP42RROULG _ _ _ Shared01.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact5FHOLETUOLS2 : ¬(∃ o : LinearOrder (Circle × TopologyByExample.RealProjectiveThreeSpace), @OrderTopology (Circle × TopologyByExample.RealProjectiveThreeSpace) _ o.toPreorder) :=
  have _h1263 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1264 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicRY5FAFROD3XM _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factHX7DJF3KQS3K («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact3JVWZ4N3TKM3 : ¬(∃ o : LinearOrder (sp6LVW4SRPVIBW), @OrderTopology (sp6LVW4SRPVIBW) _ o.toPreorder) :=
  have _h1266 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1267 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicR6F25WCI4NXW _ _ _ _ _ factFD3N6IJLTPJW fact5FHOLETUOLS2 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factOCPARYWET3OJ : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
private theorem factSAXDRCZL5KSC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectiveThreeSpace) :=
  have _h1272 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicMWKKQGY7A2YT _ _ factOCPARYWET3OJ (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factVL5G2WZIYXIA : ¬(TopologyByExample.EmbeddableInRealLine (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1274 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1275 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factE5O74DQ6ZXEW factSAXDRCZL5KSC («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factQMYQMIVG72GH : ¬(TopologyByExample.EmbeddableInRealLine (sp6LVW4SRPVIBW)) :=
  have _h1277 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1278 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicYVBQRYXDBRBZ _ _ _ factVL5G2WZIYXIA («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factET2DINIOVTPZ : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h1282 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1283 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGI7KSWO5UOXK : ¬(TopologyByExample.DimAtMostOneSpace (sp6LVW4SRPVIBW)) :=
  have _h1285 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h1286 : Nonempty (Circle × TopologyByExample.RealProjectiveThreeSpace) := conditionDAH7UBD5EXZZ
  propLogicYVBQRYXDBRBZ _ _ _ factET2DINIOVTPZ («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact6CGHTAIB3EUG : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factBWDBZK2R3JOV factGLAI7NN7NWMU Shared01.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factXJJEQ7C3Q7CY : TopologyByExample.FiniteDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicIRMZMUXRMMDI _ _ _ fact6CGHTAIB3EUG factFD3N6IJLTPJW (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factMQDQVDRJVUEO : TopologyByExample.FiniteDimensionalSpace (sp6LVW4SRPVIBW) :=
  propLogicVK7VGPMDJUC4 _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factGEQMZFXENIYF factFD3N6IJLTPJW factXJJEQ7C3Q7CY («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factX5YETIXAEEHM : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factGLAI7NN7NWMU factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-finite-dimensional» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDOL74B6PDMII : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factX5YETIXAEEHM factH5P4VPK44MOI fact5LOTZFMNZGXD (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZ4STQ6VMA5AH : TopologyByExample.CountableDimensionalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factFSQKY2ONKWHO factDOL74B6PDMII (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4AXSSCTDUBWI : TopologyByExample.CountableDimensionalSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZDS34OKY6BV2 factZ4STQ6VMA5AH (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factSZAFDTWTFVY7 : NormalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicB6XQEAJICZUX _ _ _ factCMK3MUC3PON2 factDDJU4BIOFPKF (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factWE3CLS6B6GOD : PerfectlyNormalSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factGLAI7NN7NWMU (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factO2GGHXLWTVQ7 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factWE3CLS6B6GOD (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact3VAFNV2OI2N2 : NormalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogic3UCKR27HSG4X _ _ _ _ _ _ _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factF4RIIKJRLRUL Shared01.factZMIH2WLE7WN7 factSZAFDTWTFVY7 factO2GGHXLWTVQ7 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDD4LTS2WABO3 : PerfectlyNormalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicNU2ULYMQYNUI _ _ _ _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF Shared01.fact3PQXF2TLSPZ4 factCMK3MUC3PON2 factDDJU4BIOFPKF factWE3CLS6B6GOD Shared01.factZMIH2WLE7WN7 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGC3TFP2O35WP : TopologyByExample.CountablyParacompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicOVQ5B3QYRHE2 _ _ factDD4LTS2WABO3 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZ3PSB3NZ24OO : NormalSpace (sp6LVW4SRPVIBW) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factXV67EOTIOSKM Shared01.factBT7MKTLRPNFQ fact3VAFNV2OI2N2 factGC3TFP2O35WP («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem factOJGDU5AJ772V : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6LVW4SRPVIBW) :=
  propLogicIRMZMUXRMMDI _ _ _ factZ3PSB3NZ24OO factMQDQVDRJVUEO (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (sp6LVW4SRPVIBW)))
private theorem factB7TYLSXZKTCA : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factUTAO5GFDKGYO factJX4RO5WBGPZH (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factYDJJZKUKPPTI : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factKXM4P5V2OUKI factB7TYLSXZKTCA (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDIQTOODMAB5Q : TopologicalSpace.IsCompletelyMetrizableSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factF3TXXHE7LFMZ factYDJJZKUKPPTI (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4VCAXEP6LYMV : TopologicalSpace.SeparableSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTGINRJEPPBZW factABTNTLCT7TFO (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factZKEOQDFFFTU2 : TopologicalSpace.SeparableSpace (sp6LVW4SRPVIBW) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factK6ZP6FDQYJS2 fact4VCAXEP6LYMV (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYTSLPFE4FBPN : Nonempty TopologyByExample.CountableErdosStar.Space := by
  have h1330 : Nonempty TopologyByExample.CountableErdosStar.Space := ⟨TopologyByExample.CountableErdosStar.tip⟩
  exact h1330
private theorem factSU6LK67WPNGR : ¬(PreconnectedSpace (spFZSCB23AADEY)) :=
  have _h1329 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1331 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDNEPHD4UEPHS : ¬(TopologyByExample.PathPreconnectedSpace (spFZSCB23AADEY)) :=
  have _h1334 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1335 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZJE7625QAXBT : ¬(LocallyConnectedSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZTDGGS2HVJ5O : ¬(TopologyByExample.BiconnectedSpace (spFZSCB23AADEY)) :=
  propLogicHSOW4744KAQM _ _ factSU6LK67WPNGR (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spFZSCB23AADEY)))
private theorem fact5F4ZZAYLD7K5 : T1Space (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2SPZZQ72HXEH Shared01.factWUIB2H35SPF6 («conditional_rule.sum-t1» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factY4POSKARRI6F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQTLOJS32QTQB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact2UU3PI7U3OF5 : ¬(TopologyByExample.HasDispersionPoint (spFZSCB23AADEY)) :=
  propLogicNXLAYIACK4BU _ _ _ fact5F4ZZAYLD7K5 factY4POSKARRI6F (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spFZSCB23AADEY)))
private theorem factBNERV3EGI3HC : ¬(TotallyDisconnectedSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCE2DJK43Y5G7 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact5BDQSZLF5HWH : ¬(TotallySeparatedSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7UHLUFCWDEVV («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factST5EVZLU7HQR : ¬(ZeroDimensionalSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3YIEK4B5BVS3 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factJJ6WDUXJMZE4 : ¬(TopologyByExample.ScatteredSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPUU37MOWQJSG («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factVRQ43HYWOG46 : ¬(DiscreteTopology (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factT7P57JJHLDM4 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factSWFMSU55UMQF : ¬(TopologyByExample.PunctiformSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGY3WPIIZTCF3 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZOY2SFOUA2GU : TopologyByExample.HasCountableDispersionSet (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ factOTPJNRTZAPWN Shared01.factI2ICZRIEUI2S («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factS32IO4V657D7 : ¬(ContractibleSpace (spFZSCB23AADEY)) :=
  propLogicHSOW4744KAQM _ _ factDNEPHD4UEPHS (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spFZSCB23AADEY)))
private theorem factJ7O62CMH4UEA : ¬(TopologyByExample.FixedPointProperty (spFZSCB23AADEY)) :=
  propLogicBTI3WTX5LYSO _ _ factSU6LK67WPNGR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spFZSCB23AADEY)))
private theorem factHMK3EGPIMB6K : ¬(CompactSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNZ2WBKO4D665 («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factEPVP5MTJ4LO6 : ¬(LocallyCompactSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWPHSV3WNLLDV («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factYHCKFFP54JGT : ¬(SigmaCompactSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHA7SWGPAOKQX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factNQD7HG5CT7EG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spFZSCB23AADEY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factD7OC2FB3Q2M7 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factGIU3HH3EGNGF : TopologyByExample.HasIsolatedPoint (spFZSCB23AADEY) :=
  propLogic6MSAPPXFRMD7 _ _ _ factIZVC6H3K6MDB («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factIAGRZDHT2WLC : ¬(TopologyByExample.HomogeneousSpace (spFZSCB23AADEY)) :=
  have _h1376 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1377 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic3ER27UTIWHRY _ _ _ factKC7RCIAAHQDG Shared01.factH2JPQK4TX4SS («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact56EVS5KGAJW5 : ¬(TopologyByExample.BihomogeneousSpace (spFZSCB23AADEY)) :=
  propLogicHSOW4744KAQM _ _ factIAGRZDHT2WLC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spFZSCB23AADEY)))
private theorem factYA4IJ3LKUETA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spFZSCB23AADEY)) :=
  propLogicFFEJ52WUFNNL _ _ _ _ _ _ _ _ _ _ fact37YMHX2WAWDG Shared01.factTS634CBUQCXM fact2NYEJAZHZWNX Shared01.factSH6ETXVLWJPG fact3NARSHNHZYCU («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4EU6FJFH2XRS : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFZSCB23AADEY)) :=
  propLogicHSOW4744KAQM _ _ fact56EVS5KGAJW5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spFZSCB23AADEY)))
private theorem fact4K6UWMCSG3RP : ¬(TopologyByExample.RigidSpace (spFZSCB23AADEY)) :=
  propLogicAQEP42RROULG _ _ _ fact7XZMN7RIHKMS («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factT7KLOQ4QVFXC : SecondCountableTopology (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ factPM3KFXSC43GZ Shared01.factSVYKKFHJEZ5S («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOHYGGRHDABYD : ¬(TopologyByExample.EmbeddableInRealLine (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5VMB5VEHMGYQ : ¬(∃ o : LinearOrder (spFZSCB23AADEY), @OrderTopology (spFZSCB23AADEY) _ o.toPreorder) := by
  have h1392 : (SecondCountableTopology (spFZSCB23AADEY)) → (∃ o : LinearOrder (spFZSCB23AADEY), @OrderTopology (spFZSCB23AADEY) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spFZSCB23AADEY)) := by
    clear * -
    let X : Type _ := spFZSCB23AADEY
    intro h1 h2
    let : SecondCountableTopology (spFZSCB23AADEY) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spFZSCB23AADEY))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spFZSCB23AADEY))
  have h1387 : ¬(∃ o : LinearOrder (spFZSCB23AADEY), @OrderTopology (spFZSCB23AADEY) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spFZSCB23AADEY)) (∃ o : LinearOrder (spFZSCB23AADEY), @OrderTopology (spFZSCB23AADEY) _ o.toPreorder) (SecondCountableTopology (spFZSCB23AADEY)) factT7KLOQ4QVFXC factOHYGGRHDABYD h1392
  exact h1387
private theorem factJG7JH4QJ5YST : ¬(TopologyByExample.DimAtMostOneSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7ZVZY6CEIO6Z : ¬(TopologyByExample.FiniteDimensionalSpace (spFZSCB23AADEY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factIIEGC4SZZR6Z : TopologyByExample.CountableDimensionalSpace (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ factVFFOH4WQ7XS2 Shared01.factBKFH3FUBJNF5 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factQQMWLYB4UBXL : TopologyByExample.WeaklyInfiniteDimensionalSpace (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ factNWK2EU5O3XBA Shared01.factKQMSWSQCXCP2 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFKYAHL4DADPE : TopologicalSpace.IsCompletelyMetrizableSpace (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ factXGNI5HC5ND6P Shared01.factPKNNCNXOI3V3 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact7J6OATL5SOSS : TopologicalSpace.SeparableSpace (spFZSCB23AADEY) :=
  propLogicWZFWVUAVDWQS _ _ _ fact37YMHX2WAWDG Shared01.factTS634CBUQCXM («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWXG2Q24YJ7C6 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h1407 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h1407
private theorem factLY73MIAS5KMQ : ¬(PreconnectedSpace (spXJIQILWQLSK4)) :=
  have _h1406 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1408 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factO4GK6BW4GSUA : ¬(TopologyByExample.PathPreconnectedSpace (spXJIQILWQLSK4)) :=
  have _h1411 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1412 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factKG7C7KZT6FRE : ¬(LocallyConnectedSpace (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW42KB4X7ELN7 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factD5AR7HPFYCCY : ¬(TopologyByExample.BiconnectedSpace (spXJIQILWQLSK4)) :=
  propLogicHSOW4744KAQM _ _ factLY73MIAS5KMQ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spXJIQILWQLSK4)))
private theorem factO3H5F7GAJYM5 : T1Space (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ fact2SPZZQ72HXEH Shared01.factMGRHLIELULC5 («conditional_rule.sum-t1» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWHEOK3VA2ZXE : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQTLOJS32QTQB («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWAKRWJAUI6GG : ¬(TopologyByExample.HasDispersionPoint (spXJIQILWQLSK4)) :=
  propLogicNXLAYIACK4BU _ _ _ factO3H5F7GAJYM5 factWHEOK3VA2ZXE (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spXJIQILWQLSK4)))
private theorem factG7J4XS6B2UZJ : ¬(TotallyDisconnectedSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCE2DJK43Y5G7 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact5JGVNLRJ7GCD : ¬(TotallySeparatedSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact7UHLUFCWDEVV («conditional_rule.sum-totally-separated» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factA3OBK27V3BLW : ¬(ZeroDimensionalSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact3YIEK4B5BVS3 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factK5B32YAI7X6H : ¬(TopologyByExample.ScatteredSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPUU37MOWQJSG («conditional_rule.sum-scattered» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDBKXJXSTG5B6 : ¬(DiscreteTopology (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factT7P57JJHLDM4 («conditional_rule.sum-discrete» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDTFII5GRA4LQ : ¬(TopologyByExample.PunctiformSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGY3WPIIZTCF3 («conditional_rule.sum-punctiform» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factDXQC4A3L2FS6 : TopologyByExample.HasCountableDispersionSet (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factOTPJNRTZAPWN Shared01.factHZNGNVDXYXCB («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factHMGP4X34OGC6 : ¬(ContractibleSpace (spXJIQILWQLSK4)) :=
  propLogicHSOW4744KAQM _ _ factO4GK6BW4GSUA (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spXJIQILWQLSK4)))
private theorem fact3K3UMACEADL5 : ¬(TopologyByExample.FixedPointProperty (spXJIQILWQLSK4)) :=
  propLogicBTI3WTX5LYSO _ _ factLY73MIAS5KMQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spXJIQILWQLSK4)))
private theorem factU4LYLN2J2HB6 : ¬(CompactSpace (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MEEPXJ76MXA («conditional_rule.sum-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factB75ZR4LEPXOW : ¬(LocallyCompactSpace (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factYOILG5YP7MIA : ¬(SigmaCompactSpace (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factXEZU5AAIJLPA : ¬(TopologyByExample.NowhereLocallyCompactSpace (spXJIQILWQLSK4)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factD7OC2FB3Q2M7 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact37ZIKC5DM2UZ : TopologyByExample.HasIsolatedPoint (spXJIQILWQLSK4) :=
  propLogic6MSAPPXFRMD7 _ _ _ factIZVC6H3K6MDB («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact3COLWELJ5HHQ : ¬(TopologyByExample.HomogeneousSpace (spXJIQILWQLSK4)) :=
  have _h1453 : Nonempty TopologyByExample.IntervalTwoPoints.Space := conditionC6R66Q46G4QH
  have _h1454 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogic3ER27UTIWHRY _ _ _ factKC7RCIAAHQDG Shared01.factW42KB4X7ELN7 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factN37TDXVUSEWO : ¬(TopologyByExample.BihomogeneousSpace (spXJIQILWQLSK4)) :=
  propLogicHSOW4744KAQM _ _ fact3COLWELJ5HHQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spXJIQILWQLSK4)))
private theorem factEFWO7L62RUCD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spXJIQILWQLSK4)) :=
  propLogicFFEJ52WUFNNL _ _ _ _ _ _ _ _ _ _ fact37YMHX2WAWDG Shared01.factU5X243DMUWUE fact2NYEJAZHZWNX Shared01.factCWRGVNO6YHIO fact3NARSHNHZYCU («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factSBVYWC6UUFSY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spXJIQILWQLSK4)) :=
  propLogicHSOW4744KAQM _ _ factN37TDXVUSEWO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spXJIQILWQLSK4)))
private theorem factLM6SWE3FQEVE : ¬(TopologyByExample.RigidSpace (spXJIQILWQLSK4)) :=
  propLogicAQEP42RROULG _ _ _ fact7XZMN7RIHKMS («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact3GKGYHBKCEKP : SecondCountableTopology (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factPM3KFXSC43GZ Shared01.factPP64US3IJVRF («conditional_rule.sum-second-countable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRHFUXZ4UKM5P : ¬(TopologyByExample.EmbeddableInRealLine (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZW3QYSVWOWAB («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEOX7R7NES3JX : ¬(∃ o : LinearOrder (spXJIQILWQLSK4), @OrderTopology (spXJIQILWQLSK4) _ o.toPreorder) := by
  have h1469 : (SecondCountableTopology (spXJIQILWQLSK4)) → (∃ o : LinearOrder (spXJIQILWQLSK4), @OrderTopology (spXJIQILWQLSK4) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spXJIQILWQLSK4)) := by
    clear * -
    let X : Type _ := spXJIQILWQLSK4
    intro h1 h2
    let : SecondCountableTopology (spXJIQILWQLSK4) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spXJIQILWQLSK4))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spXJIQILWQLSK4))
  have h1464 : ¬(∃ o : LinearOrder (spXJIQILWQLSK4), @OrderTopology (spXJIQILWQLSK4) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spXJIQILWQLSK4)) (∃ o : LinearOrder (spXJIQILWQLSK4), @OrderTopology (spXJIQILWQLSK4) _ o.toPreorder) (SecondCountableTopology (spXJIQILWQLSK4)) fact3GKGYHBKCEKP factRHFUXZ4UKM5P h1469
  exact h1464
private theorem factEPUXIA7S3M6V : ¬(TopologyByExample.DimAtMostOneSpace (spXJIQILWQLSK4)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factM3YDGRCFNFUD : TopologyByExample.FiniteDimensionalSpace (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factFVVXXCUMQPAF Shared01.factYDDB7TX3EMPY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact53TSDZJH52TC : TopologyByExample.CountableDimensionalSpace (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factVFFOH4WQ7XS2 Shared01.factRDNBMO6YDZKK («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factM3U6AL6LH4US : TopologyByExample.WeaklyInfiniteDimensionalSpace (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factNWK2EU5O3XBA Shared01.factF7ZVWSSOD6A3 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact432T2W74HS7L : TopologicalSpace.IsCompletelyMetrizableSpace (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ factXGNI5HC5ND6P Shared01.factNVS6DRUNDKVS («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factLITEVTCLICDE : TopologicalSpace.SeparableSpace (spXJIQILWQLSK4) :=
  propLogicWZFWVUAVDWQS _ _ _ fact37YMHX2WAWDG Shared01.factU5X243DMUWUE («conditional_rule.sum-separable» (X := (TopologyByExample.IntervalTwoPoints.Space)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h1483 : Nonempty (ℕ → ℕ) := inferInstance
  exact h1483
private theorem fact2SIESMLXPMOA : ¬(PreconnectedSpace (spDGTJXK5NLB7I)) :=
  have _h1484 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1485 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCSCEZPFMP6G3 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factRWJKY34LAU57 : ¬(TopologyByExample.PathPreconnectedSpace (spDGTJXK5NLB7I)) :=
  have _h1488 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1489 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOTZK2M43WBOQ («conditional_rule.product-path-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factEM2GBCVP7YBN : ¬(LocallyConnectedSpace (spDGTJXK5NLB7I)) :=
  have _h1492 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1493 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVKESGRVJNIVL («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4Q3UH2JKOF5N : ¬(TopologyByExample.BiconnectedSpace (spDGTJXK5NLB7I)) :=
  have _h1496 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1497 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicAQEP42RROULG _ _ _ Shared01.factZ3XXR5DHP7OX («conditional_rule.product-biconnected-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factSQWGMPYXXFUQ : ¬(TopologyByExample.HasDispersionPoint (spDGTJXK5NLB7I)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factGLFXXHNCGOFN («conditional_rule.product-has-dispersion-point-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factMCSANBNFYV72 : TopologyByExample.TotallyPathDisconnectedSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factNP27VFGVYMOH Shared01.factEGENOL3BGMX2 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factLGU5HJTZOORX : ¬(TotallyDisconnectedSpace (spDGTJXK5NLB7I)) :=
  have _h1504 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1505 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicEORSNBC7IGRK _ _ _ Shared01.factK4CARY73YC2L («conditional_rule.product-totally-disconnected» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factZMDAQB7ND25P : ¬(TotallySeparatedSpace (spDGTJXK5NLB7I)) :=
  have _h1508 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1509 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTCP5GNAMVZVP («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factRXBEEGGYSPFJ : ¬(ZeroDimensionalSpace (spDGTJXK5NLB7I)) :=
  have _h1512 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1513 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMKNDOBB2M5AB («conditional_rule.product-zero-dimensional» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factWML7N2LOGBWM : ¬(TopologyByExample.ScatteredSpace (spDGTJXK5NLB7I)) :=
  have _h1516 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1517 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2ONFMS7XFVY7 («conditional_rule.product-scattered» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factI5NJUK4XAVFK : ¬(DiscreteTopology (spDGTJXK5NLB7I)) :=
  have _h1520 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicFMFBO3QBI4TO _ _ Shared01.factGSPCVKOYXBRA («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFUOIN7PPPX7A : TopologyByExample.PunctiformSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factEMKLXKW74JXR Shared01.factOUTMDIGHU36T (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factVCVFE2XGV4WY : ¬(Countable (ℕ → ℕ)) :=
  propLogicHSOW4744KAQM _ _ Shared01.factBM7UF4J5AFFP (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem factDWHZVV47K6YS : ¬(TopologyByExample.HasCountableDispersionSet (spDGTJXK5NLB7I)) :=
  propLogicHFT7VIK6DIKV _ _ _ factVCVFE2XGV4WY Shared01.factK4CARY73YC2L («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factDZS5TFQABSTR : ¬(ContractibleSpace (spDGTJXK5NLB7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDUINIUEK3D2S («conditional_rule.product-contractible» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factOV4HFKKJJTXV : ¬(TopologyByExample.FixedPointProperty (spDGTJXK5NLB7I)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factOSOOI27CLHLC («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factTNKYU2SXJSPH : ¬(CompactSpace (spDGTJXK5NLB7I)) :=
  have _h1533 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1534 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBA33FGCTH5EN («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factL3DLCKEYZRGA : ¬(LocallyCompactSpace (spDGTJXK5NLB7I)) :=
  have _h1537 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1538 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicAQEP42RROULG _ _ _ Shared01.factHT7FBYJWUBAC («conditional_rule.product-locally-compact-factors» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factKDNZHD5J7LAB : ¬(SigmaCompactSpace (spDGTJXK5NLB7I)) :=
  have _h1541 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1542 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBM7UF4J5AFFP («conditional_rule.product-sigma-compact» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factG6BHBSFJPNFP : TopologyByExample.NowhereLocallyCompactSpace (spDGTJXK5NLB7I) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGDJQ7ZHE2WSR («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFU6ITHV77WXZ : ¬(TopologyByExample.HasIsolatedPoint (spDGTJXK5NLB7I)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factA4WH2RFKMWJX («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factJ3JXBJOIHCLZ : ¬(TopologyByExample.HomogeneousSpace (spDGTJXK5NLB7I)) :=
  have _h1549 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1550 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicS3VQRUU4ERYS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factV7XBV4C2KWCK Shared01.factS4A2KAWRQVP5 Shared01.factXL7AENA73XYE («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factNLVO4MUVY52C : ¬(TopologyByExample.BihomogeneousSpace (spDGTJXK5NLB7I)) :=
  propLogicHSOW4744KAQM _ _ factJ3JXBJOIHCLZ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spDGTJXK5NLB7I)))
private theorem fact7P3JHJB7OTMS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spDGTJXK5NLB7I)) :=
  have _h1555 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1556 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicKNIQEDNPRVKS _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factV7XBV4C2KWCK Shared01.factS3AVZIU5ZFIB Shared01.factS4A2KAWRQVP5 Shared01.factSVYKKFHJEZ5S Shared01.factXL7AENA73XYE («conditional_rule.product-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factFFBBWFO2ETHD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDGTJXK5NLB7I)) :=
  propLogicHSOW4744KAQM _ _ factNLVO4MUVY52C (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spDGTJXK5NLB7I)))
private theorem fact5SOF6DMZKNKJ : ¬(TopologyByExample.RigidSpace (spDGTJXK5NLB7I)) :=
  have _h1561 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1562 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicAQEP42RROULG _ _ _ Shared01.fact7AMDM4YOZFDW («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factIXQLHX4DMZI7 : SecondCountableTopology (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factKH3PD26I725J Shared01.factSVYKKFHJEZ5S (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem fact4D3K22D2WDSJ : ¬(TopologyByExample.EmbeddableInRealLine (spDGTJXK5NLB7I)) :=
  have _h1568 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1569 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact5MZQODFIRSQO («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUINNQYLKHPXE : ¬(∃ o : LinearOrder (spDGTJXK5NLB7I), @OrderTopology (spDGTJXK5NLB7I) _ o.toPreorder) := by
  have h1571 : (SecondCountableTopology (spDGTJXK5NLB7I)) → (∃ o : LinearOrder (spDGTJXK5NLB7I), @OrderTopology (spDGTJXK5NLB7I) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spDGTJXK5NLB7I)) := by
    clear * -
    let X : Type _ := spDGTJXK5NLB7I
    intro h1 h2
    let : SecondCountableTopology (spDGTJXK5NLB7I) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spDGTJXK5NLB7I))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spDGTJXK5NLB7I))
  have h1564 : ¬(∃ o : LinearOrder (spDGTJXK5NLB7I), @OrderTopology (spDGTJXK5NLB7I) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spDGTJXK5NLB7I)) (∃ o : LinearOrder (spDGTJXK5NLB7I), @OrderTopology (spDGTJXK5NLB7I) _ o.toPreorder) (SecondCountableTopology (spDGTJXK5NLB7I)) factIXQLHX4DMZI7 fact4D3K22D2WDSJ h1571
  exact h1564
private theorem factJQUP6VBNYUWJ : ¬(TopologyByExample.DimAtMostOneSpace (spDGTJXK5NLB7I)) :=
  have _h1573 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1574 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factB3HO5UBT6NBJ («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factSLUTEKULACBY : ¬(TopologyByExample.FiniteDimensionalSpace (spDGTJXK5NLB7I)) :=
  have _h1577 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h1578 : Nonempty TopologyByExample.CountableErdosStar.Space := conditionYTSLPFE4FBPN
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6SSVONLYLHAJ («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factMVNP3LXMYCRJ : TopologyByExample.CountableDimensionalSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factIVZVLOMIR6MT Shared01.factBKFH3FUBJNF5 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factQ4W7S2NVTA36 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact3PQJRGBLGRZY («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact3FPBW7WIDVV4 : TopologicalSpace.MetrizableSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ factQ4W7S2NVTA36 Shared01.fact6ZWK5OJLEPOJ (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factLFZWTSZJTHS2 : PerfectlyNormalSpace (spDGTJXK5NLB7I) :=
  propLogic2ONNXVYZFURY _ _ fact3FPBW7WIDVV4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (spDGTJXK5NLB7I)))
private theorem factGSLENQDF6Q62 : CompletelyNormalSpace (spDGTJXK5NLB7I) :=
  propLogicOVQ5B3QYRHE2 _ _ factLFZWTSZJTHS2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (spDGTJXK5NLB7I)))
private theorem factUTSQPXEXT7XH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spDGTJXK5NLB7I) :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factIXQLHX4DMZI7 factGSLENQDF6Q62 factMVNP3LXMYCRJ (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (spDGTJXK5NLB7I)))
private theorem factJC6QRKNAMZLS : TopologicalSpace.IsCompletelyMetrizableSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factBBYOC3E5WOK3 Shared01.factPKNNCNXOI3V3 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
private theorem factM3WPUSSN7SCV : TopologicalSpace.SeparableSpace (spDGTJXK5NLB7I) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factS3AVZIU5ZFIB Shared01.factTS634CBUQCXM (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.CountableErdosStar.Space)))
-- 1100000000000000010000000000000: product(product(product(hilbert-cube, rational-tangent-disc), torus), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (PreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), @OrderTopology ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)))) := ⟨factSXVVP5JOFPOX, fact4BQS47RXYXVK, factQLNRDZU7CLEW, fact7DQO27ZTOHHL, factL3UFQ23QFURJ, fact2SXNOSXEZ6KA, factOZSEMNWZGNDB, factL5C726KDRFTB, factAJH7VGRPTMBB, factIJK4NPCRNO5U, factGAMJ76VA62MV, fact36Y2JDUWQJH6, factY4EUEGLENQOB, factQQDQH2B7UJPY, factLJFMP7PAQYQ6, factHZO2AMLN6I6K, factL2MR623WDIPU, fact23CQO5TGK46L, factQ24S4XCGWCBB, factBYGROS6BTMGN, factVD2B3ZVGEFJI, factEHXJHHRSUJNA, factYHNHVFXO2VKJ, factWXYN6E7IWJVF, factDM5E2N2Z3C7X, factVUDQW527YAD4, factDL3KKFO2ZDYB, fact2EFXQWLZYHYM, factIJFRUSPEVORN, factZEPESISDO3OV, fact7B3Q5FNGJCPX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)) = (fun i ↦ (131075 : Nat).testBit i.val) :=
  Core.mk_realises 131075 (dec_true factSXVVP5JOFPOX) (dec_true fact4BQS47RXYXVK) (dec_false factQLNRDZU7CLEW) (dec_false fact7DQO27ZTOHHL) (dec_false factL3UFQ23QFURJ) (dec_false fact2SXNOSXEZ6KA) (dec_false factOZSEMNWZGNDB) (dec_false factL5C726KDRFTB) (dec_false factAJH7VGRPTMBB) (dec_false factIJK4NPCRNO5U) (dec_false factGAMJ76VA62MV) (dec_false fact36Y2JDUWQJH6) (dec_false factY4EUEGLENQOB) (dec_false factQQDQH2B7UJPY) (dec_false factLJFMP7PAQYQ6) (dec_false factHZO2AMLN6I6K) (dec_false factL2MR623WDIPU) (dec_true fact23CQO5TGK46L) (dec_false factQ24S4XCGWCBB) (dec_false factBYGROS6BTMGN) (dec_false factVD2B3ZVGEFJI) (dec_false factEHXJHHRSUJNA) (dec_false factYHNHVFXO2VKJ) (dec_false factWXYN6E7IWJVF) (dec_false factDM5E2N2Z3C7X) (dec_false factVUDQW527YAD4) (dec_false factDL3KKFO2ZDYB) (dec_false fact2EFXQWLZYHYM) (dec_false factIJFRUSPEVORN) (dec_false factZEPESISDO3OV) (dec_false fact7B3Q5FNGJCPX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131075 : Nat).testBit i.val) :=
  ⟨((((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (Circle × Circle)) × (TopologyByExample.CombSpace)), inferInstance, ⟨factOPG7CFIX5P62, factRWHONXHBIKBH⟩, realises11⟩
-- 1110000000000100010000000000111: rational-tangent-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (PreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc) ∧ (LocallyConnectedSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(DiscreteTopology TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc)) ∧ (ContractibleSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc)) ∧ (¬(CompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (SigmaCompactSpace TopologyByExample.RationalTangentDisc) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc)) ∧ (¬(∃ o : LinearOrder TopologyByExample.RationalTangentDisc, @OrderTopology TopologyByExample.RationalTangentDisc _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc) := ⟨Shared01.fact526JNMM4QRA7, Shared01.factEEPIMFCRVJXS, Shared01.factFNHJBOSI7ZSB, factYG5MUEHRF6XU, factCAJQPXMBK2IT, Shared01.factTZNJFNT7F7TV, Shared01.factECCVJXVBOJER, Shared01.factNODZFUVFPAAS, Shared01.factRJ7DZ2GFN7CZ, Shared01.factHPVLAIN35LIB, Shared01.factSYKP65UA33FC, Shared01.fact3OKXSJJBENZ3, Shared01.factMVTGDX4P5YN5, Shared01.factOVNQRITPS376, Shared01.factZW3FE5AY5TKC, Shared01.factRJVTSSNZHFCN, Shared01.factMX3ZUIDF2KM2, Shared01.factHNUYFAOXK2NX, Shared01.factBDMEZ25ALTAI, Shared01.factFWZMXDXEEJ67, Shared01.factPW6IGKTGWC7X, factGKH7QB4H2FT2, Shared01.fact34O3UBGQ6OB5, factOCZHIIBVEYOP, Shared01.fact77DK2KHT22JN, factECKF2NZMSUHE, Shared01.factKCFVGGSSRM6R, Shared01.factPSJR4VSVAZUK, Shared01.factKBQPFHEY4ND3, Shared01.factDZPNGJMGLCH4, Shared01.fact7FAW6DORYLAG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (TopologyByExample.RationalTangentDisc) = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  Core.mk_realises 1879187463 (dec_true Shared01.fact526JNMM4QRA7) (dec_true Shared01.factEEPIMFCRVJXS) (dec_true Shared01.factFNHJBOSI7ZSB) (dec_false factYG5MUEHRF6XU) (dec_false factCAJQPXMBK2IT) (dec_false Shared01.factTZNJFNT7F7TV) (dec_false Shared01.factECCVJXVBOJER) (dec_false Shared01.factNODZFUVFPAAS) (dec_false Shared01.factRJ7DZ2GFN7CZ) (dec_false Shared01.factHPVLAIN35LIB) (dec_false Shared01.factSYKP65UA33FC) (dec_false Shared01.fact3OKXSJJBENZ3) (dec_false Shared01.factMVTGDX4P5YN5) (dec_true Shared01.factOVNQRITPS376) (dec_false Shared01.factZW3FE5AY5TKC) (dec_false Shared01.factRJVTSSNZHFCN) (dec_false Shared01.factMX3ZUIDF2KM2) (dec_true Shared01.factHNUYFAOXK2NX) (dec_false Shared01.factBDMEZ25ALTAI) (dec_false Shared01.factFWZMXDXEEJ67) (dec_false Shared01.factPW6IGKTGWC7X) (dec_false factGKH7QB4H2FT2) (dec_false Shared01.fact34O3UBGQ6OB5) (dec_false factOCZHIIBVEYOP) (dec_false Shared01.fact77DK2KHT22JN) (dec_false factECKF2NZMSUHE) (dec_false Shared01.factKCFVGGSSRM6R) (dec_false Shared01.factPSJR4VSVAZUK) (dec_true Shared01.factKBQPFHEY4ND3) (dec_true Shared01.factDZPNGJMGLCH4) (dec_true Shared01.fact7FAW6DORYLAG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879187463 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RationalTangentDisc), inferInstance, ⟨Shared01.factZMDOVVQSZ3CC, Shared01.factRTCWSLZF2LIL⟩, realises73⟩
-- 0010000000000000010100000000111: sum(closed-interval-two-points, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨factA6ZRK5PGCPF4, factBV3GHBXDLRNM, factWYQGTQAP7KQH, factF24346567QWV, factARB2HMYEFWPL, factW2BV5TQHRLIZ, factLMGXDEOOIUOB, factDRFOEAQS3H26, fact3AUQULQKFYKB, factDY4DTY2ZM2RO, factX54SLPGGOEGA, factMXRMIXRO6PFN, factXYORSXGHPF6D, factIAD5IVST4N7A, factJDB5OTXFGCWJ, factMJ33YAX2ARVS, factDMHIL4CYDMSR, factDXWF56PPLZQT, factYZ52UN2323XE, factIHMM6VOUUFZ2, factGMMPTKJSFXHP, fact7AXZEF5OMFI2, factPL4TAKWSDBNX, factIBX2SKZ6AS4U, factOXNQCHJ2OPA2, factJGLXNFV46ZAT, fact37MOMULVIFQZ, fact72B2A4HHTS3A, fact2DJORKGGNQ3A, fact3J76W6CXDXG3, fact32TIEYP3SWOH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  Core.mk_realises 1879703556 (dec_false factA6ZRK5PGCPF4) (dec_false factBV3GHBXDLRNM) (dec_true factWYQGTQAP7KQH) (dec_false factF24346567QWV) (dec_false factARB2HMYEFWPL) (dec_false factW2BV5TQHRLIZ) (dec_false factLMGXDEOOIUOB) (dec_false factDRFOEAQS3H26) (dec_false fact3AUQULQKFYKB) (dec_false factDY4DTY2ZM2RO) (dec_false factX54SLPGGOEGA) (dec_false factMXRMIXRO6PFN) (dec_false factXYORSXGHPF6D) (dec_false factIAD5IVST4N7A) (dec_false factJDB5OTXFGCWJ) (dec_false factMJ33YAX2ARVS) (dec_false factDMHIL4CYDMSR) (dec_true factDXWF56PPLZQT) (dec_false factYZ52UN2323XE) (dec_true factIHMM6VOUUFZ2) (dec_false factGMMPTKJSFXHP) (dec_false fact7AXZEF5OMFI2) (dec_false factPL4TAKWSDBNX) (dec_false factIBX2SKZ6AS4U) (dec_false factOXNQCHJ2OPA2) (dec_false factJGLXNFV46ZAT) (dec_false fact37MOMULVIFQZ) (dec_false fact72B2A4HHTS3A) (dec_true fact2DJORKGGNQ3A) (dec_true fact3J76W6CXDXG3) (dec_true fact32TIEYP3SWOH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879703556 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨fact5WM4GR4GG3WJ, fact3XT6EE4YURMA⟩, realises81⟩
-- 0000000000000001110000100000111: sum(torus, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(LocallyConnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle × Circle) ⊕ (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (ℕ → Bool))) := ⟨factSGJL4CLCG2CN, factPPSJEO5ALQ6X, fact7HEYVBIQPD4P, factHAM473DXT7IT, fact32O6JUC7XRW4, factMCGKXHOMAUNH, factQBBEMYTK5B27, factF5HE7EJI7DSR, factYWGHRU4RVCEX, factJFOJVTQSFM3W, factCWD34KB2CM4I, factADQIXT2LZL3X, factGIQIX7TZ4TYY, factVAJ2YJJD6MF3, factH6WL473EGAZ7, factULD2WHYNM7CL, factU4NCPA22URI6, fact25BDIQUQRU2R, factMESB4C7JI5FF, factQXQQ6ON5IGN4, factDFH32GMJOD23, factPFVOMBE6GXTL, fact5AP6M52RJZA3, factOIUHMBV2YP3L, factKA3JXSQTK4PT, factG2QL75MDPNYM, factV37EWCMH7RHM, fact4YVA3P4HWEO4, factX3AMYVTOKLRZ, factZ4KCYYAPW54G, factAVMSJ5ERTKKV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((Circle × Circle) ⊕ (ℕ → Bool)) = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  Core.mk_realises 1883471872 (dec_false factSGJL4CLCG2CN) (dec_false factPPSJEO5ALQ6X) (dec_false fact7HEYVBIQPD4P) (dec_false factHAM473DXT7IT) (dec_false fact32O6JUC7XRW4) (dec_false factMCGKXHOMAUNH) (dec_false factQBBEMYTK5B27) (dec_false factF5HE7EJI7DSR) (dec_false factYWGHRU4RVCEX) (dec_false factJFOJVTQSFM3W) (dec_false factCWD34KB2CM4I) (dec_false factADQIXT2LZL3X) (dec_false factGIQIX7TZ4TYY) (dec_false factVAJ2YJJD6MF3) (dec_false factH6WL473EGAZ7) (dec_true factULD2WHYNM7CL) (dec_true factU4NCPA22URI6) (dec_true fact25BDIQUQRU2R) (dec_false factMESB4C7JI5FF) (dec_false factQXQQ6ON5IGN4) (dec_false factDFH32GMJOD23) (dec_false factPFVOMBE6GXTL) (dec_true fact5AP6M52RJZA3) (dec_false factOIUHMBV2YP3L) (dec_false factKA3JXSQTK4PT) (dec_false factG2QL75MDPNYM) (dec_false factV37EWCMH7RHM) (dec_false fact4YVA3P4HWEO4) (dec_true factX3AMYVTOKLRZ) (dec_true factZ4KCYYAPW54G) (dec_true factAVMSJ5ERTKKV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883471872 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (ℕ → Bool)), inferInstance, ⟨factVUUO4JW7U3YM, factI2REL2YVSN2M⟩, realises88⟩
-- 0000000000000001110100100000111: sum(sum(torus, cantor-set), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(PreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (CompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), @OrderTopology (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool))) := ⟨factOOB6JTVLDGBL, factL5DYPIHMXPYZ, factPEYGE65XHH57, factR2PGQF5HBQUB, factMRKWGPH45NK6, factQQ425SKUIYUD, factNSNQ265QBBAW, factNI252OM43KYT, fact6LTD3LI6HI5Z, factYO465TLIOHUI, factKSRRKDAQGC6X, factFAXI3XVXYH5O, factFO77BC3XNPP4, factOSTSJZO3CPIG, factR7FJC5Z7LJMM, factXKKVJNHK5G67, fact7EG4PBQX4LNO, factV56OXEICTCWN, factSRHR6LSWTCED, fact3BXHSVZDCGU5, factQD4VYBVD5OIJ, fact73K3U3FMIOKD, factF5ZBOINS65SB, factIHA2CCFAPKBE, fact26I6BD5CKSXU, factZXYSXGHX5VGF, factI6JTRZPCZKR6, factQPGI3YANZ6TO, factJMFC3BX6MRB3, factG22H34RI7TLE, factP4UDH6TM5UVY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)) = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  Core.mk_realises 1883996160 (dec_false factOOB6JTVLDGBL) (dec_false factL5DYPIHMXPYZ) (dec_false factPEYGE65XHH57) (dec_false factR2PGQF5HBQUB) (dec_false factMRKWGPH45NK6) (dec_false factQQ425SKUIYUD) (dec_false factNSNQ265QBBAW) (dec_false factNI252OM43KYT) (dec_false fact6LTD3LI6HI5Z) (dec_false factYO465TLIOHUI) (dec_false factKSRRKDAQGC6X) (dec_false factFAXI3XVXYH5O) (dec_false factFO77BC3XNPP4) (dec_false factOSTSJZO3CPIG) (dec_false factR7FJC5Z7LJMM) (dec_true factXKKVJNHK5G67) (dec_true fact7EG4PBQX4LNO) (dec_true factV56OXEICTCWN) (dec_false factSRHR6LSWTCED) (dec_true fact3BXHSVZDCGU5) (dec_false factQD4VYBVD5OIJ) (dec_false fact73K3U3FMIOKD) (dec_true factF5ZBOINS65SB) (dec_false factIHA2CCFAPKBE) (dec_false fact26I6BD5CKSXU) (dec_false factZXYSXGHX5VGF) (dec_false factI6JTRZPCZKR6) (dec_false factQPGI3YANZ6TO) (dec_true factJMFC3BX6MRB3) (dec_true factG22H34RI7TLE) (dec_true factP4UDH6TM5UVY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996160 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (ℕ → Bool)) ⊕ (Bool)), inferInstance, ⟨factJJ5OOM37Z2E5, factTPXXZLD2JDXO⟩, realises92⟩
-- 0010000000000001110100100000111: sum(torus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × Circle) ⊕ (Bool)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (SigmaCompactSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Circle × Circle) ⊕ (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Bool)), @OrderTopology ((Circle × Circle) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle × Circle) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × Circle) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle × Circle) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle × Circle) ⊕ (Bool))) := ⟨fact7PU27TL7TXZK, fact6QIFFQW7VPXM, factVPJOWICCHKB5, factHFBU4KRLP7T4, factC5SH3ZUPZDT3, fact3O5D273UWSGH, factOVAS4IUTLMKM, fact3NIHEKVKISWG, factOG3UHMORO3F6, factL6JNA6VN7TBI, fact4JAUEWMNOBH3, factE4RSHRY55WOW, factORFI3RNPRCYX, factRUN7PA7J3JSO, fact6EHVTNLTYSJL, factROCXSL3LXQGS, fact75KTL3ZGM2TS, fact2QIIDRTPIL52, factPIDG5DWSROB6, factUQDSDVTLBFYM, factWSCXOIFHVS24, factIHGOSXWOOMPS, factNVFHTE5D7JG2, factBYQOUABKRCTE, factUI7RLN73RPN3, factBSM3H4A7DNSU, factKZGDRKMQZC7R, factZVYWEMSQ6VKV, fact3UGXOKSPZO6Z, factR6X42QUNNT3L, factSEXV6KGYL7Q3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × Circle) ⊕ (Bool)) = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  Core.mk_realises 1883996164 (dec_false fact7PU27TL7TXZK) (dec_false fact6QIFFQW7VPXM) (dec_true factVPJOWICCHKB5) (dec_false factHFBU4KRLP7T4) (dec_false factC5SH3ZUPZDT3) (dec_false fact3O5D273UWSGH) (dec_false factOVAS4IUTLMKM) (dec_false fact3NIHEKVKISWG) (dec_false factOG3UHMORO3F6) (dec_false factL6JNA6VN7TBI) (dec_false fact4JAUEWMNOBH3) (dec_false factE4RSHRY55WOW) (dec_false factORFI3RNPRCYX) (dec_false factRUN7PA7J3JSO) (dec_false fact6EHVTNLTYSJL) (dec_true factROCXSL3LXQGS) (dec_true fact75KTL3ZGM2TS) (dec_true fact2QIIDRTPIL52) (dec_false factPIDG5DWSROB6) (dec_true factUQDSDVTLBFYM) (dec_false factWSCXOIFHVS24) (dec_false factIHGOSXWOOMPS) (dec_true factNVFHTE5D7JG2) (dec_false factBYQOUABKRCTE) (dec_false factUI7RLN73RPN3) (dec_false factBSM3H4A7DNSU) (dec_false factKZGDRKMQZC7R) (dec_false factZVYWEMSQ6VKV) (dec_true fact3UGXOKSPZO6Z) (dec_true factR6X42QUNNT3L) (dec_true factSEXV6KGYL7Q3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1883996164 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Bool)), inferInstance, ⟨factDNAOZTMXSOVL, factWJ2N2T3B27KT⟩, realises93⟩
-- 0010000000000001110011110000111: product(finite-discrete, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(PreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (LocallyConnectedSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallyDisconnectedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TotallySeparatedSpace ((Bool) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Bool) × (Circle × Circle)))) ∧ (¬(DiscreteTopology ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Bool) × (Circle × Circle)))) ∧ (¬(ContractibleSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Bool) × (Circle × Circle)))) ∧ (CompactSpace ((Bool) × (Circle × Circle))) ∧ (LocallyCompactSpace ((Bool) × (Circle × Circle))) ∧ (SigmaCompactSpace ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle × Circle))) ∧ (¬(TopologyByExample.RigidSpace ((Bool) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Bool) × (Circle × Circle)), @OrderTopology ((Bool) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Bool) × (Circle × Circle)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Bool) × (Circle × Circle)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.CountableDimensionalSpace ((Bool) × (Circle × Circle))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Bool) × (Circle × Circle))) := ⟨factRAQ3XXP7NYET, factDHO5W567LDGM, factVALIVTMZ6TLQ, fact64BDN2X3MLV4, factIQGQYEF5HPU6, factGG7B2P6ZLA4G, fact52A5PFALHHKA, factLPGT4HZKIGT6, factW32KVRTHK6R4, fact7HCXF5OKC3HG, factFSWCTUGKDU24, factRIXPBE2V33JF, fact5SY3XHZ56NQ3, factM2A5VUHSUUES, fact3QCAM4SSE5LU, factNVOGDZOZTJAO, factKG3GE5Q7LYSR, factBIIKQEZQC3VE, factQWTQU4QCPOWN, fact3FPN7REMA3BZ, factSVXH75GAZA7I, factPEOCCND4G5H7, fact6RYHO3DS5SHG, factQ472HITNW57W, factMIA7BQIJZQ2Q, factRCIYJGSCHX6S, factEEUTXGF26AJP, factLGXQSHQMVQ6B, factIHQLDXJ76P67, fact2KFXXRJ7AOMG, fact5Q7VSIBPY62H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Bool) × (Circle × Circle)) = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  Core.mk_realises 1895006212 (dec_false factRAQ3XXP7NYET) (dec_false factDHO5W567LDGM) (dec_true factVALIVTMZ6TLQ) (dec_false fact64BDN2X3MLV4) (dec_false factIQGQYEF5HPU6) (dec_false factGG7B2P6ZLA4G) (dec_false fact52A5PFALHHKA) (dec_false factLPGT4HZKIGT6) (dec_false factW32KVRTHK6R4) (dec_false fact7HCXF5OKC3HG) (dec_false factFSWCTUGKDU24) (dec_false factRIXPBE2V33JF) (dec_false fact5SY3XHZ56NQ3) (dec_false factM2A5VUHSUUES) (dec_false fact3QCAM4SSE5LU) (dec_true factNVOGDZOZTJAO) (dec_true factKG3GE5Q7LYSR) (dec_true factBIIKQEZQC3VE) (dec_false factQWTQU4QCPOWN) (dec_false fact3FPN7REMA3BZ) (dec_true factSVXH75GAZA7I) (dec_true factPEOCCND4G5H7) (dec_true fact6RYHO3DS5SHG) (dec_true factQ472HITNW57W) (dec_false factMIA7BQIJZQ2Q) (dec_false factRCIYJGSCHX6S) (dec_false factEEUTXGF26AJP) (dec_false factLGXQSHQMVQ6B) (dec_true factIHQLDXJ76P67) (dec_true fact2KFXXRJ7AOMG) (dec_true fact5Q7VSIBPY62H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1895006212 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle × Circle)), inferInstance, ⟨factFVQPP72EJTNY, factMHZ4BZJMYUKQ⟩, realises98⟩
-- 0000000000000001110000000001111: product(cantor-set, comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) := ⟨fact2INSRGSOLZOX, factCSVRGHKQ4EJC, factQ4AYNVVTPGOW, factGWFNILMQDQ7H, factF7DYWOUVDFRF, Shared01.factPDWEVWCFDQNH, Shared01.fact5V67AURSBOQR, Shared01.factSK7DPXAE2V2H, Shared01.factM7L2FK22O2MD, Shared01.factPKAMQTGO2AYN, fact3KRUHEFSTKZ2, Shared01.factTQBRA5475KYZ, Shared01.factBCNCWBXL2ZEJ, factK6NQ4IYYUYZJ, factMR47PN6NN7VJ, factFGYCVQ3YRKDG, fact4SBQH62YBBPQ, Shared01.fact7H4LJURTY7OG, factQMFUFPARWZ6B, factW2PVDG2UCGSL, factT4CHKT7X2TB3, factDH4HOII5CUON, fact4S6DWTFOIMW3, factTQR4ECGJRVBU, fact72M7OUWJIF6E, factHRUUBRN4Z235, Shared01.factLCWV7TFFJW4C, Shared01.factMXSPFSYQVGWX, Shared01.factBXRNJ6674D2X, Shared01.factUASZ7O7II5JX, Shared01.factSHKVWXFFGCNI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CombSpace)) = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  Core.mk_realises 2013495296 (dec_false fact2INSRGSOLZOX) (dec_false factCSVRGHKQ4EJC) (dec_false factQ4AYNVVTPGOW) (dec_false factGWFNILMQDQ7H) (dec_false factF7DYWOUVDFRF) (dec_false Shared01.factPDWEVWCFDQNH) (dec_false Shared01.fact5V67AURSBOQR) (dec_false Shared01.factSK7DPXAE2V2H) (dec_false Shared01.factM7L2FK22O2MD) (dec_false Shared01.factPKAMQTGO2AYN) (dec_false fact3KRUHEFSTKZ2) (dec_false Shared01.factTQBRA5475KYZ) (dec_false Shared01.factBCNCWBXL2ZEJ) (dec_false factK6NQ4IYYUYZJ) (dec_false factMR47PN6NN7VJ) (dec_true factFGYCVQ3YRKDG) (dec_true fact4SBQH62YBBPQ) (dec_true Shared01.fact7H4LJURTY7OG) (dec_false factQMFUFPARWZ6B) (dec_false factW2PVDG2UCGSL) (dec_false factT4CHKT7X2TB3) (dec_false factDH4HOII5CUON) (dec_false fact4S6DWTFOIMW3) (dec_false factTQR4ECGJRVBU) (dec_false fact72M7OUWJIF6E) (dec_false factHRUUBRN4Z235) (dec_false Shared01.factLCWV7TFFJW4C) (dec_true Shared01.factMXSPFSYQVGWX) (dec_true Shared01.factBXRNJ6674D2X) (dec_true Shared01.factUASZ7O7II5JX) (dec_true Shared01.factSHKVWXFFGCNI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013495296 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CombSpace)), inferInstance, ⟨Shared01.factSJIAR5TQODOH, Shared01.fact6KLGKMT6W7RE⟩, realises115⟩
-- 0000000000000000000100000001111: sum(sum(product(cantor-set, comb-space), baire-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(PreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(CompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(LocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(SigmaCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), @OrderTopology ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool))) := ⟨factKLMBJI4J63KT, factFBLRHHVH3WST, factMDBHCTJM5VB2, factHCH2RNAMJO3Y, factGTL4PQFQORAI, fact2C2O57X7MBSP, factBI5432R25HVP, factZSW3VKBFTGAY, fact5TIJKMUAALYG, factIR3U7ZT4227F, factWVCKAZBYTN6J, factYSTFESJB34US, factJS3PWAUW7W23, fact2CY5B53HZPOO, factYXL2BDL7F2ZL, factQPWK5Y3DN6UL, fact5ORXP3KSOD3Z, factWUEJSMRRWCQ7, factQZ75MGQRLY5H, factAJR5NRAWK52N, factTAKT53EXAXDO, factAFDWABBCCR2N, factEQMPSZ3I5ZTU, factMQUQI6HIJLCQ, factSTJJDH7IW37U, fact3MCO7ROS74YD, fact3PM6MJ25EBVH, factFBK5DAL6NXLK, factKUB25LULNGIO, factXFOD52GEJAGF, factYRNABTDSIHOV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)) = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  Core.mk_realises 2013790208 (dec_false factKLMBJI4J63KT) (dec_false factFBLRHHVH3WST) (dec_false factMDBHCTJM5VB2) (dec_false factHCH2RNAMJO3Y) (dec_false factGTL4PQFQORAI) (dec_false fact2C2O57X7MBSP) (dec_false factBI5432R25HVP) (dec_false factZSW3VKBFTGAY) (dec_false fact5TIJKMUAALYG) (dec_false factIR3U7ZT4227F) (dec_false factWVCKAZBYTN6J) (dec_false factYSTFESJB34US) (dec_false factJS3PWAUW7W23) (dec_false fact2CY5B53HZPOO) (dec_false factYXL2BDL7F2ZL) (dec_false factQPWK5Y3DN6UL) (dec_false fact5ORXP3KSOD3Z) (dec_false factWUEJSMRRWCQ7) (dec_false factQZ75MGQRLY5H) (dec_true factAJR5NRAWK52N) (dec_false factTAKT53EXAXDO) (dec_false factAFDWABBCCR2N) (dec_false factEQMPSZ3I5ZTU) (dec_false factMQUQI6HIJLCQ) (dec_false factSTJJDH7IW37U) (dec_false fact3MCO7ROS74YD) (dec_false fact3PM6MJ25EBVH) (dec_true factFBK5DAL6NXLK) (dec_true factKUB25LULNGIO) (dec_true factXFOD52GEJAGF) (dec_true factYRNABTDSIHOV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013790208 : Nat).testBit i.val) :=
  ⟨((((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (ℕ → ℕ)) ⊕ (Bool)), inferInstance, ⟨factL5KSZYP75FRG, factKRPEMW6E7BPE⟩, realises126⟩
-- 0000000000000001110100000001111: sum(product(cantor-set, comb-space), finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(PreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(DiscreteTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(ContractibleSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (CompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (LocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (SigmaCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), @OrderTopology (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool))) := ⟨factAQQ7HFI6AODB, fact2SP36R7ZFQID, factIVVRDT4ZRITZ, fact4M3LJA2SERMC, factX5KY5VCCH7MK, fact44YBYI262DEV, fact73JDXMWEKUGB, factGTN4CYK3WTDY, fact7KHMCCGO6WGF, fact7BKBZ7CQ77IA, factWTDBYULTAONT, fact3BIF45NCL4MU, factBQULXR4QR7E6, factJJG3E7OQDUBY, factQ5JITAE3YI7F, factTIXMKELZU7XB, factJMSYSB4VMCLC, factNFDRAFD3KKZS, factPSOHNE2EHED3, factBLDUBJGCAPT3, fact3YXVFVDUT6LT, factEW24OZDTQIU7, factDUXWAQXI6RAQ, factGK4RP3B32S6X, factGUCELO7WCLCA, fact7L7OVZFEWGX2, factK7VABG5WJP5B, fact7Z6GPIQLICWX, fact3EVWWLHUKCOA, factCIRBQZB5KRH7, fact47HPAQZESR5G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)) = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  Core.mk_realises 2014019584 (dec_false factAQQ7HFI6AODB) (dec_false fact2SP36R7ZFQID) (dec_false factIVVRDT4ZRITZ) (dec_false fact4M3LJA2SERMC) (dec_false factX5KY5VCCH7MK) (dec_false fact44YBYI262DEV) (dec_false fact73JDXMWEKUGB) (dec_false factGTN4CYK3WTDY) (dec_false fact7KHMCCGO6WGF) (dec_false fact7BKBZ7CQ77IA) (dec_false factWTDBYULTAONT) (dec_false fact3BIF45NCL4MU) (dec_false factBQULXR4QR7E6) (dec_false factJJG3E7OQDUBY) (dec_false factQ5JITAE3YI7F) (dec_true factTIXMKELZU7XB) (dec_true factJMSYSB4VMCLC) (dec_true factNFDRAFD3KKZS) (dec_false factPSOHNE2EHED3) (dec_true factBLDUBJGCAPT3) (dec_false fact3YXVFVDUT6LT) (dec_false factEW24OZDTQIU7) (dec_false factDUXWAQXI6RAQ) (dec_false factGK4RP3B32S6X) (dec_false factGUCELO7WCLCA) (dec_false fact7L7OVZFEWGX2) (dec_false factK7VABG5WJP5B) (dec_true fact7Z6GPIQLICWX) (dec_true fact3EVWWLHUKCOA) (dec_true factCIRBQZB5KRH7) (dec_true fact47HPAQZESR5G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014019584 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) × (TopologyByExample.CombSpace)) ⊕ (Bool)), inferInstance, ⟨factY53QCUG3Z3ZV, factX2IWV2IVBNPK⟩, realises138⟩
-- 0000011110011000000000000111111: wedge(cantor-set, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(PreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (¬(ContractibleSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)))) ∧ (∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), @OrderTopology (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ))) := ⟨factQHDAQV6U3JYG, factX34GOFO5E4U5, factNSWOUV7TBXD3, factGCLY5WWCVRXM, fact2DXSL6EILBXB, factKKW5K2PWFEWX, fact4AHWW2AU6DV6, factNW2ZTR24MDW4, factR3QAAUNR4IW7, factCFOVITGHRNY6, factBTRMR577LKF2, factL7OQQMPAPF3A, factUVRTRAVB5UA3, factTXU4XEHH6YTR, factPWRHFCAX46DL, fact4KPPQL6SYEMB, factMDHHI7H5FRBC, factQ6NFVN5B4XYA, factSK2SPO45GMKY, factHHDK53KTD3BH, fact2WQRQE375IMC, factP3KR2VGCSAS3, factDQ7GQYWRNGIQ, factMLLXNT43CTGT, factESMZWOBTKKPD, factQCX4AJVPZ5RO, factW5LKHSIVQA6E, factCAL2QXQN2RH4, factZQ5G463JGRYE, factIU2BSC5C2HEI, factX2KHH2BGV3RX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)) = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  Core.mk_realises 2113935840 (dec_false factQHDAQV6U3JYG) (dec_false factX34GOFO5E4U5) (dec_false factNSWOUV7TBXD3) (dec_false factGCLY5WWCVRXM) (dec_false fact2DXSL6EILBXB) (dec_true factKKW5K2PWFEWX) (dec_true fact4AHWW2AU6DV6) (dec_true factNW2ZTR24MDW4) (dec_true factR3QAAUNR4IW7) (dec_false factCFOVITGHRNY6) (dec_false factBTRMR577LKF2) (dec_true factL7OQQMPAPF3A) (dec_true factUVRTRAVB5UA3) (dec_false factTXU4XEHH6YTR) (dec_false factPWRHFCAX46DL) (dec_false fact4KPPQL6SYEMB) (dec_false factMDHHI7H5FRBC) (dec_false factQ6NFVN5B4XYA) (dec_false factSK2SPO45GMKY) (dec_false factHHDK53KTD3BH) (dec_false fact2WQRQE375IMC) (dec_false factP3KR2VGCSAS3) (dec_false factDQ7GQYWRNGIQ) (dec_false factMLLXNT43CTGT) (dec_false factESMZWOBTKKPD) (dec_true factQCX4AJVPZ5RO) (dec_true factW5LKHSIVQA6E) (dec_true factCAL2QXQN2RH4) (dec_true factZQ5G463JGRYE) (dec_true factIU2BSC5C2HEI) (dec_true factX2KHH2BGV3RX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2113935840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (ℕ → Bool) (ℕ → ℕ)), inferInstance, ⟨fact43YIGMOAE6SG, factAE3ZTMNVYVA3⟩, realises159⟩
-- 0010000000001001110100000111111: closed-interval-two-points
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(DiscreteTopology TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(ContractibleSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.IntervalTwoPoints.Space)) ∧ (CompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (LocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (TopologyByExample.HasIsolatedPoint TopologyByExample.IntervalTwoPoints.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntervalTwoPoints.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.IntervalTwoPoints.Space)) ∧ (∃ o : LinearOrder TopologyByExample.IntervalTwoPoints.Space, @OrderTopology TopologyByExample.IntervalTwoPoints.Space _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) := ⟨factHZWDEQJB3JQ6, factTOTLM5XESGQ2, factKC7RCIAAHQDG, factKWDCWD4QVTPN, factW62XCFDPF22U, factQTLOJS32QTQB, factCE2DJK43Y5G7, fact7UHLUFCWDEVV, fact3YIEK4B5BVS3, factPUU37MOWQJSG, factT7P57JJHLDM4, factGY3WPIIZTCF3, factOTPJNRTZAPWN, factHKUUJEX7IMYY, factGT4LGH5L5WRR, factMFUFKZ3NPAIT, fact2NYEJAZHZWNX, factXWCMX45EQ724, factD7OC2FB3Q2M7, factIZVC6H3K6MDB, factITI4YDBZKOYO, factIK3ONDD2NJXQ, fact3NARSHNHZYCU, factYQIZWFHYHOVJ, fact7XZMN7RIHKMS, factGMNH2M7AHNME, fact532RS7SSZCVP, factMPKYSSJRANOK, factFVVXXCUMQPAF, factVFFOH4WQ7XS2, factNWK2EU5O3XBA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (TopologyByExample.IntervalTwoPoints.Space) = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  Core.mk_realises 2114686980 (dec_false factHZWDEQJB3JQ6) (dec_false factTOTLM5XESGQ2) (dec_true factKC7RCIAAHQDG) (dec_false factKWDCWD4QVTPN) (dec_false factW62XCFDPF22U) (dec_false factQTLOJS32QTQB) (dec_false factCE2DJK43Y5G7) (dec_false fact7UHLUFCWDEVV) (dec_false fact3YIEK4B5BVS3) (dec_false factPUU37MOWQJSG) (dec_false factT7P57JJHLDM4) (dec_false factGY3WPIIZTCF3) (dec_true factOTPJNRTZAPWN) (dec_false factHKUUJEX7IMYY) (dec_false factGT4LGH5L5WRR) (dec_true factMFUFKZ3NPAIT) (dec_true fact2NYEJAZHZWNX) (dec_true factXWCMX45EQ724) (dec_false factD7OC2FB3Q2M7) (dec_true factIZVC6H3K6MDB) (dec_false factITI4YDBZKOYO) (dec_false factIK3ONDD2NJXQ) (dec_false fact3NARSHNHZYCU) (dec_false factYQIZWFHYHOVJ) (dec_false fact7XZMN7RIHKMS) (dec_true factGMNH2M7AHNME) (dec_true fact532RS7SSZCVP) (dec_true factMPKYSSJRANOK) (dec_true factFVVXXCUMQPAF) (dec_true factVFFOH4WQ7XS2) (dec_true factNWK2EU5O3XBA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114686980 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.IntervalTwoPoints.Space), inferInstance, ⟨factXGNI5HC5ND6P, fact37YMHX2WAWDG⟩, realises173⟩
-- 0000010000000001110100000000000: sum(countable-power-pseudo-arc, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness206 : (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), @OrderTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)))) := ⟨factFIVIR5L4ZHAU, factFJ5UMAJ6BCJG, factW7NMYPIFG5B5, factYD23UGB6GQ2F, factWPWKDX2AVF2G, factEDIVOZIYR4KI, factUZNGLQP5H5H2, fact6243XRBBLN4I, factMIBDT6I2W7PD, factOGWI77OO6KZ3, fact524FB6XEJSLC, fact7UPZWYF5Z4RH, factTUMPGB3LDP34, factN2VUCOI7LAF6, factQHERYZL7FN4J, factPJHUK3I5I2JN, factQHRDEH3QEU3Y, factX4QLCJJMS3J3, factGBX42VLRD3FS, factMQZTXS3A6LG7, fact3ZW7E5PMPUPN, factB2G2NAHYN6UA, factT4TRYRT2VIZ4, fact34Z53UICNQST, fact3PGEEPVJX72J, fact5APSNA5XB5QW, fact5PNHZUHTSELY, factPRZ2PPL2SSON, fact2INZIJ2JHGZX, factHDEP5XDISOPG, fact564GOBQBNVKF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises206 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)) = (fun i ↦ (753696 : Nat).testBit i.val) :=
  Core.mk_realises 753696 (dec_false factFIVIR5L4ZHAU) (dec_false factFJ5UMAJ6BCJG) (dec_false factW7NMYPIFG5B5) (dec_false factYD23UGB6GQ2F) (dec_false factWPWKDX2AVF2G) (dec_true factEDIVOZIYR4KI) (dec_false factUZNGLQP5H5H2) (dec_false fact6243XRBBLN4I) (dec_false factMIBDT6I2W7PD) (dec_false factOGWI77OO6KZ3) (dec_false fact524FB6XEJSLC) (dec_false fact7UPZWYF5Z4RH) (dec_false factTUMPGB3LDP34) (dec_false factN2VUCOI7LAF6) (dec_false factQHERYZL7FN4J) (dec_true factPJHUK3I5I2JN) (dec_true factQHRDEH3QEU3Y) (dec_true factX4QLCJJMS3J3) (dec_false factGBX42VLRD3FS) (dec_true factMQZTXS3A6LG7) (dec_false fact3ZW7E5PMPUPN) (dec_false factB2G2NAHYN6UA) (dec_false factT4TRYRT2VIZ4) (dec_false fact34Z53UICNQST) (dec_false fact3PGEEPVJX72J) (dec_false fact5APSNA5XB5QW) (dec_false fact5PNHZUHTSELY) (dec_false factPRZ2PPL2SSON) (dec_false fact2INZIJ2JHGZX) (dec_false factHDEP5XDISOPG) (dec_false fact564GOBQBNVKF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (753696 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact4VVRJ7IZL6CT, fact7PPDDASNGYPE⟩, realises206⟩
-- 0010000000001000110100000011111: sum(real-line, closed-interval-two-points)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(PreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyConnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TotallySeparatedSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(DiscreteTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(ContractibleSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(CompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (LocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (SigmaCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)))) ∧ (¬(∃ o : LinearOrder ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), @OrderTopology ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) _ o.toPreorder)) ∧ (TopologyByExample.EmbeddableInRealLine ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space))) := ⟨factEWROGGE3FH4A, factOHITEH4MJIUO, factYJGZJED5H7G2, factOPI6UQAWG47K, factNURO3ANLTY6T, factRCK5Z74LBHQA, fact7DVPIDA4VVVZ, factKJZYPXPPRIJ4, factIT4FXVI6PWMH, factQ2CPNPWC7MNR, factI6HJILDZF7UX, factVE5JTBCPRU6W, factOIIPBDEVHDZM, factVCFKWDHUHK2V, factAGVKX5V3XFHA, factHQORHHZMYOCZ, fact4WVQATHQLW7F, factKZHPM7Q5YQS2, fact2RCOGJFHVS63, factEI66WVSK6ZAH, factTQLGDFMSWWGN, factE44HFHOT2UZ2, factAK7PN46G4ZVW, factESYQQNKH2GYL, factZVT2WPGLCDYS, fact3XA2IXJD3FOW, factXCUP6YRSM56G, factUZCTARB4N74C, factU43GETWR2KB3, factUAQMVPYHYQWF, fact4V2HHOYPZ3FN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow ((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)) = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  Core.mk_realises 2081099780 (dec_false factEWROGGE3FH4A) (dec_false factOHITEH4MJIUO) (dec_true factYJGZJED5H7G2) (dec_false factOPI6UQAWG47K) (dec_false factNURO3ANLTY6T) (dec_false factRCK5Z74LBHQA) (dec_false fact7DVPIDA4VVVZ) (dec_false factKJZYPXPPRIJ4) (dec_false factIT4FXVI6PWMH) (dec_false factQ2CPNPWC7MNR) (dec_false factI6HJILDZF7UX) (dec_false factVE5JTBCPRU6W) (dec_true factOIIPBDEVHDZM) (dec_false factVCFKWDHUHK2V) (dec_false factAGVKX5V3XFHA) (dec_false factHQORHHZMYOCZ) (dec_true fact4WVQATHQLW7F) (dec_true factKZHPM7Q5YQS2) (dec_false fact2RCOGJFHVS63) (dec_true factEI66WVSK6ZAH) (dec_false factTQLGDFMSWWGN) (dec_false factE44HFHOT2UZ2) (dec_false factAK7PN46G4ZVW) (dec_false factESYQQNKH2GYL) (dec_false factZVT2WPGLCDYS) (dec_false fact3XA2IXJD3FOW) (dec_true factXCUP6YRSM56G) (dec_true factUZCTARB4N74C) (dec_true factU43GETWR2KB3) (dec_true factUAQMVPYHYQWF) (dec_true fact4V2HHOYPZ3FN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2081099780 : Nat).testBit i.val) :=
  ⟨((ℝ) ⊕ (TopologyByExample.IntervalTwoPoints.Space)), inferInstance, ⟨factRSNUZLTLJKAJ, fact47Q7Z5QYMDJR⟩, realises213⟩
-- 0000000000000001110011010000111: product(cantor-set, circle-cross-rp3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(PreconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(ContractibleSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (CompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (SigmaCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)), @OrderTopology ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace))) := ⟨fact245ABXN3AL3R, factTV3HJ5QH7L6W, fact2IMAVS2NFC43, factA3KKOVEM3KC2, factOSYJ74SQ55CB, factFNLFP6SURBCP, factGGWLBN2OF4I7, factICPSLVHPHUYS, factVVQ3EROHXX7Z, fact5LZOCZTLOKOI, fact27HMXNIDRDTV, factJQIE7F6F2NCH, factPX7LWTTZ42CL, factDDS7EU55GC6D, factWLF3OQEY4WMT, factEUOV4QI6ZDOG, factMUKKOUJVRWXX, fact2W2W44L7QWEJ, factHM6FYZYRFJX2, factZ4VGAJLPVJMM, factJ537NJ3RSIEB, factZYXCVQT2RGCV, factDITKCJXUU6K6, factJJ2PAT437XXV, factXMWKUKM57DHR, fact3JVWZ4N3TKM3, factQMYQMIVG72GH, factGI7KSWO5UOXK, factMQDQVDRJVUEO, fact4AXSSCTDUBWI, factOJGDU5AJ772V⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow ((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)) = (fun i ↦ (1890811904 : Nat).testBit i.val) :=
  Core.mk_realises 1890811904 (dec_false fact245ABXN3AL3R) (dec_false factTV3HJ5QH7L6W) (dec_false fact2IMAVS2NFC43) (dec_false factA3KKOVEM3KC2) (dec_false factOSYJ74SQ55CB) (dec_false factFNLFP6SURBCP) (dec_false factGGWLBN2OF4I7) (dec_false factICPSLVHPHUYS) (dec_false factVVQ3EROHXX7Z) (dec_false fact5LZOCZTLOKOI) (dec_false fact27HMXNIDRDTV) (dec_false factJQIE7F6F2NCH) (dec_false factPX7LWTTZ42CL) (dec_false factDDS7EU55GC6D) (dec_false factWLF3OQEY4WMT) (dec_true factEUOV4QI6ZDOG) (dec_true factMUKKOUJVRWXX) (dec_true fact2W2W44L7QWEJ) (dec_false factHM6FYZYRFJX2) (dec_false factZ4VGAJLPVJMM) (dec_true factJ537NJ3RSIEB) (dec_true factZYXCVQT2RGCV) (dec_false factDITKCJXUU6K6) (dec_true factJJ2PAT437XXV) (dec_false factXMWKUKM57DHR) (dec_false fact3JVWZ4N3TKM3) (dec_false factQMYQMIVG72GH) (dec_false factGI7KSWO5UOXK) (dec_true factMQDQVDRJVUEO) (dec_true fact4AXSSCTDUBWI) (dec_true factOJGDU5AJ772V)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1890811904 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle × TopologyByExample.RealProjectiveThreeSpace)), inferInstance, ⟨factDIQTOODMAB5Q, factZKEOQDFFFTU2⟩, realises240⟩
-- 0000000000001000000100000000011: sum(closed-interval-two-points, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space))) := ⟨factSU6LK67WPNGR, factDNEPHD4UEPHS, factZJE7625QAXBT, factZTDGGS2HVJ5O, fact2UU3PI7U3OF5, factY4POSKARRI6F, factBNERV3EGI3HC, fact5BDQSZLF5HWH, factST5EVZLU7HQR, factJJ6WDUXJMZE4, factVRQ43HYWOG46, factSWFMSU55UMQF, factZOY2SFOUA2GU, factS32IO4V657D7, factJ7O62CMH4UEA, factHMK3EGPIMB6K, factEPVP5MTJ4LO6, factYHCKFFP54JGT, factNQD7HG5CT7EG, factGIU3HH3EGNGF, factIAGRZDHT2WLC, fact56EVS5KGAJW5, factYA4IJ3LKUETA, fact4EU6FJFH2XRS, fact4K6UWMCSG3RP, fact5VMB5VEHMGYQ, factOHYGGRHDABYD, factJG7JH4QJ5YST, fact7ZVZY6CEIO6Z, factIIEGC4SZZR6Z, factQQMWLYB4UBXL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1611141120 : Nat).testBit i.val) :=
  Core.mk_realises 1611141120 (dec_false factSU6LK67WPNGR) (dec_false factDNEPHD4UEPHS) (dec_false factZJE7625QAXBT) (dec_false factZTDGGS2HVJ5O) (dec_false fact2UU3PI7U3OF5) (dec_false factY4POSKARRI6F) (dec_false factBNERV3EGI3HC) (dec_false fact5BDQSZLF5HWH) (dec_false factST5EVZLU7HQR) (dec_false factJJ6WDUXJMZE4) (dec_false factVRQ43HYWOG46) (dec_false factSWFMSU55UMQF) (dec_true factZOY2SFOUA2GU) (dec_false factS32IO4V657D7) (dec_false factJ7O62CMH4UEA) (dec_false factHMK3EGPIMB6K) (dec_false factEPVP5MTJ4LO6) (dec_false factYHCKFFP54JGT) (dec_false factNQD7HG5CT7EG) (dec_true factGIU3HH3EGNGF) (dec_false factIAGRZDHT2WLC) (dec_false fact56EVS5KGAJW5) (dec_false factYA4IJ3LKUETA) (dec_false fact4EU6FJFH2XRS) (dec_false fact4K6UWMCSG3RP) (dec_false fact5VMB5VEHMGYQ) (dec_false factOHYGGRHDABYD) (dec_false factJG7JH4QJ5YST) (dec_false fact7ZVZY6CEIO6Z) (dec_true factIIEGC4SZZR6Z) (dec_true factQQMWLYB4UBXL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611141120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨factFKYAHL4DADPE, fact7J6OATL5SOSS⟩, realises244⟩
-- 0000000000001000000100000000111: sum(closed-interval-two-points, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness245 : (¬(PreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨factLY73MIAS5KMQ, factO4GK6BW4GSUA, factKG7C7KZT6FRE, factD5AR7HPFYCCY, factWAKRWJAUI6GG, factWHEOK3VA2ZXE, factG7J4XS6B2UZJ, fact5JGVNLRJ7GCD, factA3OBK27V3BLW, factK5B32YAI7X6H, factDBKXJXSTG5B6, factDTFII5GRA4LQ, factDXQC4A3L2FS6, factHMGP4X34OGC6, fact3K3UMACEADL5, factU4LYLN2J2HB6, factB75ZR4LEPXOW, factYOILG5YP7MIA, factXEZU5AAIJLPA, fact37ZIKC5DM2UZ, fact3COLWELJ5HHQ, factN37TDXVUSEWO, factEFWO7L62RUCD, factSBVYWC6UUFSY, factLM6SWE3FQEVE, factEOX7R7NES3JX, factRHFUXZ4UKM5P, factEPUXIA7S3M6V, factM3YDGRCFNFUD, fact53TSDZJH52TC, factM3U6AL6LH4US⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises245 : Core.studyRow ((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879576576 : Nat).testBit i.val) :=
  Core.mk_realises 1879576576 (dec_false factLY73MIAS5KMQ) (dec_false factO4GK6BW4GSUA) (dec_false factKG7C7KZT6FRE) (dec_false factD5AR7HPFYCCY) (dec_false factWAKRWJAUI6GG) (dec_false factWHEOK3VA2ZXE) (dec_false factG7J4XS6B2UZJ) (dec_false fact5JGVNLRJ7GCD) (dec_false factA3OBK27V3BLW) (dec_false factK5B32YAI7X6H) (dec_false factDBKXJXSTG5B6) (dec_false factDTFII5GRA4LQ) (dec_true factDXQC4A3L2FS6) (dec_false factHMGP4X34OGC6) (dec_false fact3K3UMACEADL5) (dec_false factU4LYLN2J2HB6) (dec_false factB75ZR4LEPXOW) (dec_false factYOILG5YP7MIA) (dec_false factXEZU5AAIJLPA) (dec_true fact37ZIKC5DM2UZ) (dec_false fact3COLWELJ5HHQ) (dec_false factN37TDXVUSEWO) (dec_false factEFWO7L62RUCD) (dec_false factSBVYWC6UUFSY) (dec_false factLM6SWE3FQEVE) (dec_false factEOX7R7NES3JX) (dec_false factRHFUXZ4UKM5P) (dec_false factEPUXIA7S3M6V) (dec_true factM3YDGRCFNFUD) (dec_true fact53TSDZJH52TC) (dec_true factM3U6AL6LH4US)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow245 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879576576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.IntervalTwoPoints.Space) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨fact432T2W74HS7L, factLITEVTCLICDE⟩, realises245⟩
-- 0000010000010000001000000000011: product(baire-space, countable-dimensional-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(PreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)), @OrderTopology ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space))) := ⟨fact2SIESMLXPMOA, factRWJKY34LAU57, factEM2GBCVP7YBN, fact4Q3UH2JKOF5N, factSQWGMPYXXFUQ, factMCSANBNFYV72, factLGU5HJTZOORX, factZMDAQB7ND25P, factRXBEEGGYSPFJ, factWML7N2LOGBWM, factI5NJUK4XAVFK, factFUOIN7PPPX7A, factDWHZVV47K6YS, factDZS5TFQABSTR, factOV4HFKKJJTXV, factTNKYU2SXJSPH, factL3DLCKEYZRGA, factKDNZHD5J7LAB, factG6BHBSFJPNFP, factFU6ITHV77WXZ, factJ3JXBJOIHCLZ, factNLVO4MUVY52C, fact7P3JHJB7OTMS, factFFBBWFO2ETHD, fact5SOF6DMZKNKJ, factUINNQYLKHPXE, fact4D3K22D2WDSJ, factJQUP6VBNYUWJ, factSLUTEKULACBY, factMVNP3LXMYCRJ, factUTSQPXEXT7XH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)) = (fun i ↦ (1610876960 : Nat).testBit i.val) :=
  Core.mk_realises 1610876960 (dec_false fact2SIESMLXPMOA) (dec_false factRWJKY34LAU57) (dec_false factEM2GBCVP7YBN) (dec_false fact4Q3UH2JKOF5N) (dec_false factSQWGMPYXXFUQ) (dec_true factMCSANBNFYV72) (dec_false factLGU5HJTZOORX) (dec_false factZMDAQB7ND25P) (dec_false factRXBEEGGYSPFJ) (dec_false factWML7N2LOGBWM) (dec_false factI5NJUK4XAVFK) (dec_true factFUOIN7PPPX7A) (dec_false factDWHZVV47K6YS) (dec_false factDZS5TFQABSTR) (dec_false factOV4HFKKJJTXV) (dec_false factTNKYU2SXJSPH) (dec_false factL3DLCKEYZRGA) (dec_false factKDNZHD5J7LAB) (dec_true factG6BHBSFJPNFP) (dec_false factFU6ITHV77WXZ) (dec_false factJ3JXBJOIHCLZ) (dec_false factNLVO4MUVY52C) (dec_false fact7P3JHJB7OTMS) (dec_false factFFBBWFO2ETHD) (dec_false fact5SOF6DMZKNKJ) (dec_false factUINNQYLKHPXE) (dec_false fact4D3K22D2WDSJ) (dec_false factJQUP6VBNYUWJ) (dec_false factSLUTEKULACBY) (dec_true factMVNP3LXMYCRJ) (dec_true factUTSQPXEXT7XH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610876960 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (TopologyByExample.CountableErdosStar.Space)), inferInstance, ⟨factJC6QRKNAMZLS, factM3WPUSSN7SCV⟩, realises251⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
