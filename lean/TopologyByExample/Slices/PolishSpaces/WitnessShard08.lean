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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.HalfOpenInterval
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealRaySums
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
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
import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp6QCEZXGZKK4R := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)
private noncomputable abbrev spKPSJYNW37FMX := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)
private noncomputable abbrev spYRXYQ3W4I7YU := (ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)
private noncomputable abbrev spX657VIHLOHCP := (Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)
private noncomputable abbrev spLZCYURYQE23S := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spNMOTLWEUWRBM := (Unit) ⊕ (TopologyByExample.RigidHilbertCube)
private noncomputable abbrev spN7CJO6TCVA6B := (TopologyByExample.RigidDendrite) ⊕ (Unit)
private noncomputable abbrev sp6WYHGVUMXMLB := (Unit) ⊕ (TopologyByExample.RigidSquare)
private noncomputable abbrev spEMIBWRYAFAJ2 := (ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev spC33XGD3IQL35 := (ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
private theorem fact3L6H6WHKYNVI : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factM3M7SFLNNL4D (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factFH22RXAPKJKY : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factGL3NJRTX2I7V fact3L6H6WHKYNVI (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factM5VMMXL7MMAE : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
private theorem factYYUS5R4W7LF3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factM5VMMXL7MMAE (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
private theorem factZCGSKWEGSZHV : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ factYYUS5R4W7LF3 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
private theorem factB3S7NV7TJES3 : PreconnectedSpace (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ factFH22RXAPKJKY factZCGSKWEGSZHV (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factIAX3V7JTXPKZ : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factNJHBFIV6BQT5 Shared01.factM3M7SFLNNL4D (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem fact6VAT774HGPVV : TopologyByExample.PathPreconnectedSpace (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ factIAX3V7JTXPKZ factYYUS5R4W7LF3 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact2JC6ZII3BEOU : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
private theorem fact5PBIYKWKDESW : LocallyConnectedSpace (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factFHN3CDRPTJZK fact2JC6ZII3BEOU (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factKPZAHT4FU3YX : ¬(TopologyByExample.BiconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared01.factETMFB3GLU4DU Shared01.factD6YRZ36PPKAI (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h21 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h23 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h23
private theorem fact7FOV4PJYZL7B : ¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h24 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  propLogicOPB6HJ3EFHA4 _ _ _ factKPZAHT4FU3YX («conditional_rule.product-biconnected-factors» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6WZYUDNYYCQ : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h27 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h27
  have h28 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h28
  have h26 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6JMIH2HO5XB : Nonempty TopologyByExample.RigidRealPower := by
  have h30 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h30
private theorem factFFGJYO5LSTVL : ¬(TopologyByExample.BiconnectedSpace (spYRXYQ3W4I7YU)) :=
  have _h29 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h31 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicAQEP42RROULG _ _ _ fact7FOV4PJYZL7B («conditional_rule.product-biconnected-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factLOKKYZ75Q5H2 : ¬(TopologyByExample.HasDispersionPoint (Set.Ico (0 : ℝ) 1)) :=
  propLogicBTI3WTX5LYSO _ _ factKPZAHT4FU3YX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Set.Ico (0 : ℝ) 1)))
private theorem factBGKY2OKMR7JL : ¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicOPB6HJ3EFHA4 _ _ _ factLOKKYZ75Q5H2 («conditional_rule.product-has-dispersion-point-factors» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factUMYU4LTTHSCJ : ¬(TopologyByExample.HasDispersionPoint (spYRXYQ3W4I7YU)) :=
  propLogicAQEP42RROULG _ _ _ factBGKY2OKMR7JL («conditional_rule.product-has-dispersion-point-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTNP5H5VQJCKP : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spYRXYQ3W4I7YU)) :=
  have _h40 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h41 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6237Z7RIMEI4 («conditional_rule.product-totally-path-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factBTT7ZPRTSALA : ¬(TotallyDisconnectedSpace (spYRXYQ3W4I7YU)) :=
  have _h44 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h45 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMFI7EYF5QNHL («conditional_rule.product-totally-disconnected» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factGUVUSI5DSDGN : ¬(TotallySeparatedSpace (spYRXYQ3W4I7YU)) :=
  have _h48 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h49 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3PVJUQYFOYMV («conditional_rule.product-totally-separated» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factIX2SOEVGJCJR : ¬(ZeroDimensionalSpace (spYRXYQ3W4I7YU)) :=
  have _h52 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h53 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJNKXW2JR2CG2 («conditional_rule.product-zero-dimensional» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factDR73QPMZORBB : ¬(TopologyByExample.ScatteredSpace (spYRXYQ3W4I7YU)) :=
  have _h56 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h57 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5DSY75OGUMQI («conditional_rule.product-scattered» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factUMHU5DXAJWKD : ¬(DiscreteTopology (spYRXYQ3W4I7YU)) :=
  have _h60 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicFMFBO3QBI4TO _ _ Shared01.fact2UYMN22H6UAM («conditional_rule.product-discrete-first-factor» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factANSKLYHG72LT : ¬(TopologyByExample.PunctiformSpace (spYRXYQ3W4I7YU)) :=
  have _h63 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h64 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicAQEP42RROULG _ _ _ Shared01.factM5KXAVTS3CTT («conditional_rule.product-punctiform-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact7MPVW5G3DH4W : ¬(TopologyByExample.HasCountableDispersionSet (spYRXYQ3W4I7YU)) :=
  have _h67 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h68 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicAQEP42RROULG _ _ _ Shared01.factFRJUPCPJ5W6H («conditional_rule.product-has-countable-dispersion-set-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factXLT5J63K2MOJ : ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.closedHalfPlane_contractible
private theorem factRO2DYLPJUEZR : ContractibleSpace (spYRXYQ3W4I7YU) :=
  propLogicWZFWVUAVDWQS _ _ _ factXLT5J63K2MOJ factM5VMMXL7MMAE («conditional_rule.product-contractible» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factJMAHWEMOS3ET : ¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_fixedPointProperty
private theorem fact5E3MO3VTUINV : ¬(TopologyByExample.FixedPointProperty (spYRXYQ3W4I7YU)) :=
  propLogicAQEP42RROULG _ _ _ factJMAHWEMOS3ET («conditional_rule.product-not-fixed-point-property-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factCUS6QFYMYBEX : ¬(CompactSpace (spYRXYQ3W4I7YU)) :=
  have _h75 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h76 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7ANHAKZLXEJW («conditional_rule.product-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factPGLCGSRQYCOH : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
private theorem factYXALFMNCNAGS : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factPGLCGSRQYCOH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
private theorem factJM52IIQFXWEG : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
private theorem factOVEFNQJPGESP : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factZCGSKWEGSZHV factYXALFMNCNAGS factJM52IIQFXWEG (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem factDH24K5HEUSLU : ¬(LocallyCompactSpace (spYRXYQ3W4I7YU)) :=
  have _h83 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h84 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicYVBQRYXDBRBZ _ _ _ factOVEFNQJPGESP («conditional_rule.product-locally-compact-factors» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHNUF2U6JSGZQ : ¬(SigmaCompactSpace (spYRXYQ3W4I7YU)) :=
  have _h87 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h88 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicEORSNBC7IGRK _ _ _ factJM52IIQFXWEG («conditional_rule.product-sigma-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factOFFJMPK4Z3FG : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
private theorem fact3UMUJSBA5KR3 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spYRXYQ3W4I7YU)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factLG6D4WBLN4CU factOFFJMPK4Z3FG («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNUC6SOZTSJA3 : ¬(TopologyByExample.HasIsolatedPoint (spYRXYQ3W4I7YU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5P44BXJPEVQJ («conditional_rule.product-has-isolated-point» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factBVXZQT7KSNAV : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
private theorem factEMFMCKBJEJV4 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogicHXGCY2TARWSJ _ _ _ factBVXZQT7KSNAV factOVEFNQJPGESP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5WEYFWR4XA7Q : ¬(WeaklyLocallyCompactSpace (spYRXYQ3W4I7YU)) :=
  have _h100 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h101 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicEORSNBC7IGRK _ _ _ factEMFMCKBJEJV4 («conditional_rule.product-weakly-locally-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factNOK3USO6SEE5 : ¬(TopologyByExample.HomogeneousSpace (spYRXYQ3W4I7YU)) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact5WEYFWR4XA7Q fact3UMUJSBA5KR3 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spYRXYQ3W4I7YU)) (h2 := h2))
private theorem factFKL6IRECCBAN : ¬(TopologyByExample.BihomogeneousSpace (spYRXYQ3W4I7YU)) :=
  propLogicHSOW4744KAQM _ _ factNOK3USO6SEE5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYRXYQ3W4I7YU)))
private theorem fact46OCAPTM34WR : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factLYEEXVTCGFNW Shared01.factPYHLCNXAWHYE (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factE4OOPVUDXAUW : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
private theorem fact6QZCIW6IW26G : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogicB6XQEAJICZUX _ _ _ factYXALFMNCNAGS factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
private theorem fact5SXOIZZTJ6DM : SecondCountableTopology (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact46OCAPTM34WR fact6QZCIW6IW26G (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factTOPUFDLV3B4H : TopologicalSpace.IsCompletelyMetrizableSpace (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factAPXYBEMWEO22 factPGLCGSRQYCOH (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factEKSTN6J7SYGH : BaireSpace (spYRXYQ3W4I7YU) :=
  propLogicOVQ5B3QYRHE2 _ _ factTOPUFDLV3B4H (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (spYRXYQ3W4I7YU)))
private theorem factZ6ZQEBFAEAFO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYRXYQ3W4I7YU)) :=
  propLogicQOILV35227B2 _ _ _ _ _ factB3S7NV7TJES3 fact5SXOIZZTJ6DM factEKSTN6J7SYGH factNOK3USO6SEE5 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (spYRXYQ3W4I7YU)))
private theorem factZBPAJ2SV2JJM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYRXYQ3W4I7YU)) :=
  propLogicHSOW4744KAQM _ _ factFKL6IRECCBAN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYRXYQ3W4I7YU)))
private theorem factDOFAVNKDPV7D : ¬(TopologyByExample.RigidSpace (spYRXYQ3W4I7YU)) :=
  have _h121 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h122 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicAQEP42RROULG _ _ _ Shared01.fact3LBUU4SROAPM («conditional_rule.product-rigid-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXY5UVNWZIZPD : ¬(∃ o : LinearOrder (spYRXYQ3W4I7YU), @OrderTopology (spYRXYQ3W4I7YU) _ o.toPreorder) := by
  have h125 : (PreconnectedSpace (spYRXYQ3W4I7YU)) → (∃ o : LinearOrder (spYRXYQ3W4I7YU), @OrderTopology (spYRXYQ3W4I7YU) _ o.toPreorder) → (LocallyCompactSpace (spYRXYQ3W4I7YU)) := by
    clear * -
    let X : Type _ := spYRXYQ3W4I7YU
    intro h1 h2
    let : PreconnectedSpace (spYRXYQ3W4I7YU) := h1
    first
    | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spYRXYQ3W4I7YU))
    | exact («conditional_rule.connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spYRXYQ3W4I7YU))
  have h124 : ¬(∃ o : LinearOrder (spYRXYQ3W4I7YU), @OrderTopology (spYRXYQ3W4I7YU) _ o.toPreorder) := propLogicZZGHTQPGM6GV (PreconnectedSpace (spYRXYQ3W4I7YU)) (∃ o : LinearOrder (spYRXYQ3W4I7YU), @OrderTopology (spYRXYQ3W4I7YU) _ o.toPreorder) (LocallyCompactSpace (spYRXYQ3W4I7YU)) factB3S7NV7TJES3 factDH24K5HEUSLU h125
  exact h124
private theorem factYEV5Q5F4WQII : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
private theorem factILX7OCY2X2AC : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h129 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicBTI3WTX5LYSO _ _ factYEV5Q5F4WQII (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
private theorem factANPGXAWWUOK6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogicCEAWPNL42FWE _ _ _ factYYUS5R4W7LF3 factILX7OCY2X2AC (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
private theorem factDDF7NNLTO7LW : ¬(TopologyByExample.EmbeddableInRealLine (spYRXYQ3W4I7YU)) :=
  have _h132 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h133 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogic7W43GSPUHTQD _ _ _ Shared01.fact6237Z7RIMEI4 factANPGXAWWUOK6 («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factL3AAYR45JDRH : ¬(TopologyByExample.DimAtMostOneSpace (spYRXYQ3W4I7YU)) :=
  have _h136 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h137 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicAQEP42RROULG _ _ _ Shared01.factPJGEVU5VN2KM («conditional_rule.product-dim-at-most-one-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factVD4FUWJ6YT6U : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
private theorem fact6B5O2OM5OXR7 : T2Space TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
private theorem fact64ERBXJAJF6O : NormalSpace TopologyByExample.RigidRealPower :=
  propLogicNA4FZDH3CX7X _ _ _ factVD4FUWJ6YT6U fact6B5O2OM5OXR7 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
private theorem factJBC4LEDDAR6J : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
private theorem fact5X32ZFH5WYPG : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogicNXLAYIACK4BU _ _ _ fact64ERBXJAJF6O factJBC4LEDDAR6J (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
private theorem factJXB5TWFRJDRE : ¬(TopologyByExample.FiniteDimensionalSpace (spYRXYQ3W4I7YU)) :=
  have _h148 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h149 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicYVBQRYXDBRBZ _ _ _ fact5X32ZFH5WYPG («conditional_rule.product-finite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factXX7CEXXCBPNK : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2ONNXVYZFURY _ _ factYXALFMNCNAGS (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
private theorem factBJAITKO6TWYC : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogicOVQ5B3QYRHE2 _ _ factXX7CEXXCBPNK (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
private theorem factXWM4BUK3ZI7A : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogicAWLGMXG4S3EI _ _ _ _ fact6QZCIW6IW26G factBJAITKO6TWYC factJBC4LEDDAR6J (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
private theorem factJRM5CIMGQKOA : ¬(TopologyByExample.CountableDimensionalSpace (spYRXYQ3W4I7YU)) :=
  have _h158 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h159 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicYVBQRYXDBRBZ _ _ _ factXWM4BUK3ZI7A («conditional_rule.product-countable-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factHI2R4GQINPQG : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spYRXYQ3W4I7YU)) :=
  have _h162 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  have _h163 : Nonempty TopologyByExample.RigidRealPower := conditionN6JMIH2HO5XB
  propLogicYVBQRYXDBRBZ _ _ _ factJBC4LEDDAR6J («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem fact3IBHFKQV63PD : TopologicalSpace.SeparableSpace (spYRXYQ3W4I7YU) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factSIUNK5DWW35B factE4OOPVUDXAUW (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ × Set.Ico (0 : ℝ) 1)) (Y := (TopologyByExample.RigidRealPower)))
private theorem factX7K6FVNGMFMS : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.fixedPointProperty
private theorem factFKXICBNYFHFB : PreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factX7K6FVNGMFMS (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factQ57JTFCIALAC : ContractibleSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.contractibleSpace
private theorem factTFFN2KVZG2QY : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factQ57JTFCIALAC (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factY4HZKFGRPAKQ : LocallyConnectedSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.locallyConnectedSpace
private theorem factJ6PNDI5FC64Q : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.metrizableSpace
private theorem fact6HDXXOE5M2HF : CompactSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.compactSpace
private theorem factCYKWVXO5CH2D : WeaklyLocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ fact6HDXXOE5M2HF (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factNW4HBUIV5LGS : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogicNA4FZDH3CX7X _ _ _ factJ6PNDI5FC64Q factCYKWVXO5CH2D (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factWM3VCKDDWT2S : SigmaCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ fact6HDXXOE5M2HF (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact63MUEHH2EBWZ : TopologyByExample.SubmetrizableSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factLNJJD5SSJCEE : TopologicalSpace.SeparableSpace TopologyByExample.RigidHilbertCube :=
  propLogicNA4FZDH3CX7X _ _ _ factWM3VCKDDWT2S fact63MUEHH2EBWZ (fun _ _ ↦ «conditional_rule.sigma-compact-submetrizable-implies-separable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact7DKKLHZRZCUE : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
private theorem factFR2Y42JBM7FZ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogicYIQJGPURAYZR _ _ _ _ factNW4HBUIV5LGS factLNJJD5SSJCEE fact7DKKLHZRZCUE (fun _ _ _ ↦ «conditional_rule.polish-biconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factPMFHF4VPTNU4 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ fact7DKKLHZRZCUE (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factM4JIJWF75HPN : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) := TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
private theorem factL24MDLANEXUN : ¬(TopologyByExample.CWComplexSpace TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factM4JIJWF75HPN (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factNLEA3LTI5XNF : ¬(DiscreteTopology TopologyByExample.RigidHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factL24MDLANEXUN (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factOTZ2GN5XE33N : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factNW4HBUIV5LGS factY4HZKFGRPAKQ factNLEA3LTI5XNF (fun _ _ _ ↦ «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factTQMFVY5TAT5T : ¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ fact7DKKLHZRZCUE (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factZPBUBG4FOOWE : ¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factTQMFVY5TAT5T (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factS73TPAUC4YBB : TopologyByExample.CompactTests.KOmega false TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ fact6HDXXOE5M2HF (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact5WDIBEUBRG4G : ¬(TopologyByExample.UltranormalSpace TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factM4JIJWF75HPN (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factFSSEXRS7RV6X : ¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factS73TPAUC4YBB fact5WDIBEUBRG4G (fun h1 _ ↦ «conditional_rule.k-omega-1-space-zero-dimensional-implies-ultranormal» (X := (TopologyByExample.RigidHilbertCube)) (h1 := h1))
private theorem factPPNPATYPMHQF : T2Space TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factVVNIINFM5DUB : FirstCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factL4FCDLIGS46M : ¬(Countable TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ fact7DKKLHZRZCUE (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factJQTAZIURS5Z3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube) :=
  propLogicTPFIV3GQH5MF _ _ _ _ _ fact6HDXXOE5M2HF factPPNPATYPMHQF factVVNIINFM5DUB factL4FCDLIGS46M (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factLZHXLMBX246Y : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube) :=
  propLogicZZGHTQPGM6GV _ _ _ fact6HDXXOE5M2HF factTQMFVY5TAT5T (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factA3KIGG5ARY4R : RegularSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factKSMVZAJD2HBF : LocallyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogicNA4FZDH3CX7X _ _ _ factA3KIGG5ARY4R factCYKWVXO5CH2D (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQWY73K5XYCIZ : Nonempty TopologyByExample.RigidHilbertCube := by
  have h216 : Nonempty TopologyByExample.RigidHilbertCube := @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
  exact h216
private theorem fact45KZD7GP7OEW : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube) :=
  have _h217 : Nonempty TopologyByExample.RigidHilbertCube := conditionQWY73K5XYCIZ
  propLogic27A7SAUGIGCQ _ _ factCYKWVXO5CH2D (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factA237BOID34PO : T1Space TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factPPNPATYPMHQF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factHU5JVCMEYKOQ : ¬(Subsingleton TopologyByExample.RigidHilbertCube) :=
  have _h223 : Nonempty TopologyByExample.RigidHilbertCube := conditionQWY73K5XYCIZ
  propLogicBTI3WTX5LYSO _ _ factPMFHF4VPTNU4 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact4BVT3YRRAB23 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factFKXICBNYFHFB factA237BOID34PO factHU5JVCMEYKOQ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factWHLWAJ5WHALN : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.rigidSpace
private theorem factFRMJCWETOQE4 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factWHLWAJ5WHALN (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factLFSH4MRIROSJ : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factFRMJCWETOQE4 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factXCEHLMBATUQQ : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factLFSH4MRIROSJ factL4FCDLIGS46M (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factLTRTBAFI66GL : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factXCEHLMBATUQQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factHGEJLMCOQA3W : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factWHLWAJ5WHALN (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factIBG4TSTL4YWR : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factLNJJD5SSJCEE factHGEJLMCOQA3W factL4FCDLIGS46M (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factQBOV2P3D7OZ3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factX7K6FVNGMFMS (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factY42YDPOHLOJC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube) :=
  propLogicPO62FX7M2V75 _ _ _ factQBOV2P3D7OZ3 factHU5JVCMEYKOQ (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factLGHYZR2FE6YU : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factM4JIJWF75HPN (fun _ ↦ «conditional_rule.go-space-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXJGDLCEJX4DP : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := by
  have h245 : (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidHilbertCube) := by
    clear * -
    let X : Type _ := TopologyByExample.RigidHilbertCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidHilbertCube)
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidHilbertCube)
  have h242 : ¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.RigidHilbertCube) (∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder) factLGHYZR2FE6YU h245
  exact h242
private theorem factHUVD4DX5WDWL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ fact7DKKLHZRZCUE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factOAZWFW2AVATG : NormalSpace TopologyByExample.RigidHilbertCube :=
  propLogicB6XQEAJICZUX _ _ _ fact6HDXXOE5M2HF factPPNPATYPMHQF (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact6FTRIGOC6UGK : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogicNXLAYIACK4BU _ _ _ factOAZWFW2AVATG factM4JIJWF75HPN (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factZ5SFTGQ4AZL2 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube) :=
  propLogicHSOW4744KAQM _ _ fact6FTRIGOC6UGK (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factUKIJ6NZRV4SO : CountablyCompactSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ fact6HDXXOE5M2HF (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factDDPU7C5AVFVM : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factAJYW5EXGTWF3 : SecondCountableTopology TopologyByExample.RigidHilbertCube :=
  propLogicB6XQEAJICZUX _ _ _ factUKIJ6NZRV4SO factDDPU7C5AVFVM (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RigidHilbertCube)))
private theorem fact7DOHFSXYBOP5 : PerfectlyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factJ6PNDI5FC64Q (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factWBEFVOLYFIQT : CompletelyNormalSpace TopologyByExample.RigidHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ fact7DOHFSXYBOP5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidHilbertCube)))
private theorem factZX4J54AN3TBZ : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factAJYW5EXGTWF3 factWBEFVOLYFIQT factM4JIJWF75HPN (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h267 : Nonempty Unit := inferInstance
  exact h267
private theorem factA5UAY3MTGFXP : ¬(PreconnectedSpace (spNMOTLWEUWRBM)) :=
  have _h268 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h269 : Nonempty TopologyByExample.RigidHilbertCube := conditionQWY73K5XYCIZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factDHMGAX23DEOZ : ¬(TopologyByExample.PathPreconnectedSpace (spNMOTLWEUWRBM)) :=
  have _h272 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h273 : Nonempty TopologyByExample.RigidHilbertCube := conditionQWY73K5XYCIZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem factZQSFFM3NNBZF : LocallyConnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
private theorem fact7PP2USMLGDS4 : LocallyConnectedSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factZQSFFM3NNBZF factY4HZKFGRPAKQ («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factE6A34TVRTS5P : ¬(TopologyByExample.BiconnectedSpace (spNMOTLWEUWRBM)) :=
  propLogicHSOW4744KAQM _ _ factA5UAY3MTGFXP (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spNMOTLWEUWRBM)))
private theorem fact4XR43HBR3CVP : ¬(TopologyByExample.HasCountableDispersionSet (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ fact7DKKLHZRZCUE («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factVLCWFEW3GAAB : ¬(TopologyByExample.HasDispersionPoint (spNMOTLWEUWRBM)) :=
  propLogicBTI3WTX5LYSO _ _ fact4XR43HBR3CVP (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spNMOTLWEUWRBM)))
private theorem fact43X3KMK2AXBR : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factOTZ2GN5XE33N («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factITSTKSZYHD4Z : ¬(TotallyDisconnectedSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factTQMFVY5TAT5T («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factFGKYIU5WRPLD : ¬(TotallySeparatedSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factZPBUBG4FOOWE («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factGLPC3RLR5ZFJ : ¬(ZeroDimensionalSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factFSSEXRS7RV6X («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factFLPQINFUAYB6 : ¬(TopologyByExample.ScatteredSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factJQTAZIURS5Z3 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factE7727MTXFWPZ : ¬(DiscreteTopology (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factNLEA3LTI5XNF («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factT4E5G6VQFMXK : ¬(TopologyByExample.PunctiformSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factLZHXLMBX246Y («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact52KXJK3GV7GV : ¬(ContractibleSpace (spNMOTLWEUWRBM)) :=
  propLogicHSOW4744KAQM _ _ factDHMGAX23DEOZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spNMOTLWEUWRBM)))
private theorem fact333VCFITRXTY : ¬(TopologyByExample.FixedPointProperty (spNMOTLWEUWRBM)) :=
  propLogicBTI3WTX5LYSO _ _ factA5UAY3MTGFXP (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spNMOTLWEUWRBM)))
private theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
private theorem factRF7ACJATE6TL : CompactSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factUWJ5QALIGAHT fact6HDXXOE5M2HF («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact5PDAVUEDPEWE : TopologyByExample.OrdinalTopologySpace Unit := TopologyByExample.point_ordinalTopology
private theorem fact6B6LTIIW27LS : PrespectralSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact5PDAVUEDPEWE (fun _ ↦ «conditional_rule.ordinal-space-implies-compact-open-basis» (X := (Unit)))
private theorem factPLUE6QZGIF57 : LocallyCompactSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact6B6LTIIW27LS (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (Unit)))
private theorem factQ6IABS77K5B7 : LocallyCompactSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factPLUE6QZGIF57 factKSMVZAJD2HBF («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factOWEHMMPA37ID : SigmaCompactSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factUWJ5QALIGAHT (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
private theorem factZLV4X7ZLG6LG : SigmaCompactSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factOWEHMMPA37ID factWM3VCKDDWT2S («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
private theorem fact5DGSR5KVH76M : TopologyByExample.HasIsolatedPoint Unit :=
  have _h320 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
private theorem factS5CIHGBI63UB : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic5WFBFOOQH3TN _ _ fact5DGSR5KVH76M (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
private theorem factFAUWVDIQC5MC : ¬(TopologyByExample.NowhereLocallyCompactSpace (spNMOTLWEUWRBM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factCX536KBDPEEX : TopologyByExample.HasIsolatedPoint (spNMOTLWEUWRBM) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factXADWT2GUID4E : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
private theorem factG36JZNA7RK5Y : TopologyByExample.PunctiformSpace Unit :=
  propLogicFAPPPUOKIOFK _ _ _ factCQRCTFN4WQS2 factXADWT2GUID4E (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
private theorem fact6RO6MRN2JPXT : TotallyDisconnectedSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ factUWJ5QALIGAHT factG36JZNA7RK5Y (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionF46MILCUBSI6 : Nontrivial TopologyByExample.RigidHilbertCube := by
  have h332 : Nontrivial TopologyByExample.RigidHilbertCube := TopologyByExample.RigidHilbertCube.nontrivial
  exact h332
private theorem factEP5TELT767XN : ¬(TopologyByExample.HomogeneousSpace (spNMOTLWEUWRBM)) :=
  have _h331 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h333 : Nontrivial TopologyByExample.RigidHilbertCube := conditionF46MILCUBSI6
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT factFKXICBNYFHFB («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact4M53GP357Z2B : ¬(TopologyByExample.BihomogeneousSpace (spNMOTLWEUWRBM)) :=
  propLogicHSOW4744KAQM _ _ factEP5TELT767XN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNMOTLWEUWRBM)))
private theorem factOKPNDP4FG3A3 : SecondCountableTopology Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
private theorem factOJZBE3JPJAET : TopologicalSpace.SeparableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact6MB3MFEOGIWJ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNMOTLWEUWRBM)) :=
  have _h342 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h343 : Nontrivial TopologyByExample.RigidHilbertCube := conditionF46MILCUBSI6
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ factOJZBE3JPJAET factLNJJD5SSJCEE fact6RO6MRN2JPXT factFKXICBNYFHFB factIBG4TSTL4YWR («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact6K5IZMMO6UVN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNMOTLWEUWRBM)) :=
  propLogicHSOW4744KAQM _ _ fact4M53GP357Z2B (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNMOTLWEUWRBM)))
private theorem factOCEYJZ4TVLRP : TopologyByExample.RigidSpace (spNMOTLWEUWRBM) :=
  have _h348 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h349 : Nontrivial TopologyByExample.RigidHilbertCube := conditionF46MILCUBSI6
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT factFKXICBNYFHFB factXADWT2GUID4E factWHLWAJ5WHALN («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factXS77LZ4TGKNV : ¬(∃ o : LinearOrder (spNMOTLWEUWRBM), @OrderTopology (spNMOTLWEUWRBM) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factUWJ5QALIGAHT fact6HDXXOE5M2HF factXJGDLCEJX4DP («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factS5VL36WSMC6Q : ¬(TopologyByExample.EmbeddableInRealLine (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factHUVD4DX5WDWL («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factFJB3NX5PTHRH : ¬(TopologyByExample.DimAtMostOneSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factZ5SFTGQ4AZL2 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factWS4PEOA3JU4K : ¬(TopologyByExample.FiniteDimensionalSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6FTRIGOC6UGK («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact642IEDDDLZ6P : ¬(TopologyByExample.CountableDimensionalSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factZX4J54AN3TBZ («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact6E6AIA7NJPGD : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spNMOTLWEUWRBM)) :=
  propLogicEORSNBC7IGRK _ _ _ factM4JIJWF75HPN («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem fact56263QZYBQ4A : DiscreteTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem factCO53UPNO2S7E : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
private theorem factUO7HBKGROFND : TopologicalSpace.IsCompletelyMetrizableSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factCO53UPNO2S7E factNW4HBUIV5LGS («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
private theorem factLQX4PELOTMNT : TopologicalSpace.SeparableSpace (spNMOTLWEUWRBM) :=
  propLogicWZFWVUAVDWQS _ _ _ factOJZBE3JPJAET factLNJJD5SSJCEE («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h372 : Nonempty (ℕ → ℕ) := inferInstance
  exact h372
private theorem fact3IX3JAEUFBXD : ¬(PreconnectedSpace (spEMIBWRYAFAJ2)) :=
  have _h373 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h374 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact4UCDVEKRNT6Z : ¬(TopologyByExample.PathPreconnectedSpace (spEMIBWRYAFAJ2)) :=
  have _h377 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h378 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factHNKRTWYFBTBV : ¬(LocallyConnectedSpace (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factW3RDRPPPYKIF : ¬(TopologyByExample.BiconnectedSpace (spEMIBWRYAFAJ2)) :=
  propLogicHSOW4744KAQM _ _ fact3IX3JAEUFBXD (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spEMIBWRYAFAJ2)))
private theorem factGPHO2DPPOUR7 : ¬(TopologyByExample.HasCountableDispersionSet (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFRJUPCPJ5W6H («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factQDW5D3AVZHA3 : ¬(TopologyByExample.HasDispersionPoint (spEMIBWRYAFAJ2)) :=
  propLogicBTI3WTX5LYSO _ _ factGPHO2DPPOUR7 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spEMIBWRYAFAJ2)))
private theorem factT22PTAKBNQ5J : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6237Z7RIMEI4 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factMEZWWGZI3ZS6 : ¬(TotallyDisconnectedSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMFI7EYF5QNHL («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factMDDJWFFHQPE5 : ¬(TotallySeparatedSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3PVJUQYFOYMV («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factFMC2BA2MJDBJ : ¬(ZeroDimensionalSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJNKXW2JR2CG2 («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factTQSDMZHC53UU : ¬(TopologyByExample.ScatteredSpace (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factB2JFCPYE4MTT : ¬(DiscreteTopology (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factK2LK77CKZSPH : ¬(TopologyByExample.PunctiformSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factM5KXAVTS3CTT («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factJY5HC74B6W2V : ¬(ContractibleSpace (spEMIBWRYAFAJ2)) :=
  propLogicHSOW4744KAQM _ _ fact4UCDVEKRNT6Z (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spEMIBWRYAFAJ2)))
private theorem factNEOYPM6CR377 : ¬(TopologyByExample.FixedPointProperty (spEMIBWRYAFAJ2)) :=
  propLogicBTI3WTX5LYSO _ _ fact3IX3JAEUFBXD (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spEMIBWRYAFAJ2)))
private theorem factQTPQB6BHELWA : ¬(CompactSpace (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factOOULCQOWM7ZU : ¬(LocallyCompactSpace (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factHK36PBSVMTGW : ¬(SigmaCompactSpace (spEMIBWRYAFAJ2)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factX6NG5QHR5YUJ : ¬(TopologyByExample.NowhereLocallyCompactSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factLG6D4WBLN4CU («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact32AFLP75IXAV : ¬(TopologyByExample.HasIsolatedPoint (spEMIBWRYAFAJ2)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factA4WH2RFKMWJX Shared01.fact5P44BXJPEVQJ («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factXBPS2K5URNZQ : ¬(TopologyByExample.HomogeneousSpace (spEMIBWRYAFAJ2)) :=
  have _h417 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h418 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  propLogicTFPEMK7M3Q2Y _ _ _ Shared01.factVKESGRVJNIVL Shared01.factFHN3CDRPTJZK («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factENHRCL326E23 : ¬(TopologyByExample.BihomogeneousSpace (spEMIBWRYAFAJ2)) :=
  propLogicHSOW4744KAQM _ _ factXBPS2K5URNZQ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEMIBWRYAFAJ2)))
private theorem factQ5C3KRHMSXTK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spEMIBWRYAFAJ2)) :=
  propLogicXK44HWSUP3GH _ _ _ _ _ _ _ _ _ _ Shared01.factS3AVZIU5ZFIB Shared01.factSIUNK5DWW35B Shared01.factGDJQ7ZHE2WSR Shared01.factUZHZXO3WGRBC Shared01.factKUSPXSQTAEJK («conditional_rule.sum-nlc-lc-symmetry» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact2YAZCQZE22UP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEMIBWRYAFAJ2)) :=
  propLogicHSOW4744KAQM _ _ factENHRCL326E23 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spEMIBWRYAFAJ2)))
private theorem factX3NG6LOCOOQR : ¬(TopologyByExample.RigidSpace (spEMIBWRYAFAJ2)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factB4ADE6GXTBWO : ¬(TopologyByExample.LocallyOrderableSpace (spEMIBWRYAFAJ2)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factLZGJSHCXX6OO («conditional_rule.sum-locally-orderable-reflects» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMJI4B5GRYXRS : ¬(∃ o : LinearOrder (spEMIBWRYAFAJ2), @OrderTopology (spEMIBWRYAFAJ2) _ o.toPreorder) := by
  have h431 : (∃ o : LinearOrder (spEMIBWRYAFAJ2), @OrderTopology (spEMIBWRYAFAJ2) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (spEMIBWRYAFAJ2)) := by
    clear * -
    let X : Type _ := spEMIBWRYAFAJ2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (spEMIBWRYAFAJ2))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (spEMIBWRYAFAJ2))
  have h428 : ¬(∃ o : LinearOrder (spEMIBWRYAFAJ2), @OrderTopology (spEMIBWRYAFAJ2) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (spEMIBWRYAFAJ2), @OrderTopology (spEMIBWRYAFAJ2) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (spEMIBWRYAFAJ2)) factB4ADE6GXTBWO h431
  exact h428
private theorem factEIEXEM2OZX7B : ¬(TopologyByExample.EmbeddableInRealLine (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSRR2KQOLVLCB («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factMIGLE6OO2L2R : ¬(TopologyByExample.DimAtMostOneSpace (spEMIBWRYAFAJ2)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPJGEVU5VN2KM («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factUJXA3T7BKSCL : TopologyByExample.FiniteDimensionalSpace (spEMIBWRYAFAJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFQWOGDOBUFFM Shared01.factY7CCF2MTD7L3 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact3IYVL7ZDKCPT : TopologyByExample.CountableDimensionalSpace (spEMIBWRYAFAJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIVZVLOMIR6MT Shared01.factM5XKUJ2DG2XM («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factMQ4FKTUX4EIA : TopologyByExample.WeaklyInfiniteDimensionalSpace (spEMIBWRYAFAJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factODQBWEYKKRH5 Shared01.factRHIYTDK3RCDQ («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factNWZHQ3GFF2FK : TopologicalSpace.IsCompletelyMetrizableSpace (spEMIBWRYAFAJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBBYOC3E5WOK3 Shared01.factAPXYBEMWEO22 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factRFE6X2F4S73M : TopologicalSpace.SeparableSpace (spEMIBWRYAFAJ2) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factS3AVZIU5ZFIB Shared01.factSIUNK5DWW35B («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factEHLQ5IEGR2SD : ¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.closedHalfPlane_not_homogeneous
private theorem factIMOC2TQFDU2U : ¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ factEHLQ5IEGR2SD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factKSO3GTPWI5GR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogicHSOW4744KAQM _ _ factIMOC2TQFDU2U (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCAB65W6AZPKS : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := by
  have h451 : (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) := by
    clear * -
    let X : Type _ := ℝ × Set.Ico (0 : ℝ) 1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1))
  have h450 : ¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (ℝ × Set.Ico (0 : ℝ) 1)) Shared01.factLZGJSHCXX6OO h451
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWM6LWWO56NMX : Nonempty TopologyByExample.RigidSquare := by
  have h454 : Nonempty TopologyByExample.RigidSquare := @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
  exact h454
private theorem factHS3KHCXJH75O : ¬(PreconnectedSpace (sp6WYHGVUMXMLB)) :=
  have _h453 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h455 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factGOZES3BCWPIM : ¬(TopologyByExample.PathPreconnectedSpace (sp6WYHGVUMXMLB)) :=
  have _h458 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h459 : Nonempty TopologyByExample.RigidSquare := conditionWM6LWWO56NMX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factVLZZPGQHRETK : LocallyConnectedSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factZQSFFM3NNBZF Shared01.factAL3ISVXPI4FE («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factAB4HYAQ42WKH : ¬(TopologyByExample.BiconnectedSpace (sp6WYHGVUMXMLB)) :=
  propLogicHSOW4744KAQM _ _ factHS3KHCXJH75O (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6WYHGVUMXMLB)))
private theorem factSKCMYA2L37V3 : ¬(TopologyByExample.HasCountableDispersionSet (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGMTBGSIZPCZE («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factQLKIXBADVNVZ : ¬(TopologyByExample.HasDispersionPoint (sp6WYHGVUMXMLB)) :=
  propLogicBTI3WTX5LYSO _ _ factSKCMYA2L37V3 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6WYHGVUMXMLB)))
private theorem fact4HNCCJDC4NI2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBZIXS7P5OS2R («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factN27RZ2WNYPW3 : ¬(TotallyDisconnectedSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact23LAGY4GUXUY («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factLZKOLXAZFKXK : ¬(TotallySeparatedSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXSHB6T3VCXDS («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factTN5T67Y7UYWC : ¬(ZeroDimensionalSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJWOUX7XWTHEB («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factN3T3KGDXROTX : ¬(TopologyByExample.ScatteredSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWKNQONNLHSMF («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factXGH54W2VKI3F : ¬(DiscreteTopology (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTBARWCBNV3TJ («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factQZOCSIXXUEOL : ¬(TopologyByExample.PunctiformSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factN72QGPLBZWXQ («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factBRYKQPHLE7HS : ¬(ContractibleSpace (sp6WYHGVUMXMLB)) :=
  propLogicHSOW4744KAQM _ _ factGOZES3BCWPIM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6WYHGVUMXMLB)))
private theorem factVM32LGXBKDZY : ¬(TopologyByExample.FixedPointProperty (sp6WYHGVUMXMLB)) :=
  propLogicBTI3WTX5LYSO _ _ factHS3KHCXJH75O (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6WYHGVUMXMLB)))
private theorem factUBNHQBVP74QY : CompactSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factUWJ5QALIGAHT Shared01.factDM6I6SGKD7C6 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factIZL2VXQSXFLR : LocallyCompactSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factPLUE6QZGIF57 Shared01.factPGHJYHMYAZJO («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factIOU55RL6ZFUG : SigmaCompactSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factOWEHMMPA37ID Shared01.factKX45VQAOYXSO («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem fact25PKCDV2TK2U : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp6WYHGVUMXMLB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factMODM44WTMSMG : TopologyByExample.HasIsolatedPoint (sp6WYHGVUMXMLB) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWKMCAYL74ZIN : Nontrivial TopologyByExample.RigidSquare := by
  have h499 : Nontrivial TopologyByExample.RigidSquare := TopologyByExample.RigidSquare.nontrivial
  exact h499
private theorem fact7S4SLB5QDEFV : ¬(TopologyByExample.HomogeneousSpace (sp6WYHGVUMXMLB)) :=
  have _h498 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h500 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared01.factSZHDPGU4N6ZX («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factYM72C36VXANK : ¬(TopologyByExample.BihomogeneousSpace (sp6WYHGVUMXMLB)) :=
  propLogicHSOW4744KAQM _ _ fact7S4SLB5QDEFV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6WYHGVUMXMLB)))
private theorem factKAT3TTAP7HQU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6WYHGVUMXMLB)) :=
  have _h505 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h506 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ factOJZBE3JPJAET Shared01.fact6PRJAVDBNA2P fact6RO6MRN2JPXT Shared01.factSZHDPGU4N6ZX Shared01.factRZLCEUUYAKTS («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factM3YBGEJBQNJD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6WYHGVUMXMLB)) :=
  propLogicHSOW4744KAQM _ _ factYM72C36VXANK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6WYHGVUMXMLB)))
private theorem factTBLQPMYJSEVQ : TopologyByExample.RigidSpace (sp6WYHGVUMXMLB) :=
  have _h511 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h512 : Nontrivial TopologyByExample.RigidSquare := conditionWKMCAYL74ZIN
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared01.factSZHDPGU4N6ZX factXADWT2GUID4E Shared01.factYXIV3RDQQ2Z2 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factJQII7JSEDYQA : ¬(∃ o : LinearOrder (sp6WYHGVUMXMLB), @OrderTopology (sp6WYHGVUMXMLB) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factUWJ5QALIGAHT Shared01.factDM6I6SGKD7C6 Shared01.fact4YJUOTCGMGOU («conditional_rule.sum-linearly-orderable-compact» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factR545R4EPIBMG : ¬(TopologyByExample.EmbeddableInRealLine (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHDIPKDJR7POB («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factLUG25O5ZHVB5 : ¬(TopologyByExample.DimAtMostOneSpace (sp6WYHGVUMXMLB)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXSQCGGVWBCWI («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factT4ZJQN437INL : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
private theorem factUTGELA6WK3LE : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factT4ZJQN437INL (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
private theorem factPCJQK7SSD7VX : TopologyByExample.FiniteDimensionalSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factUTGELA6WK3LE Shared01.factJLCILHQU55O2 («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factXBB3FB6T4XVQ : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-countable-dimensional» (X := (Unit)))
private theorem factJRLK6EOXETNM : TopologyByExample.CountableDimensionalSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factXBB3FB6T4XVQ Shared01.fact2YPTSUVSKELW («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factP4XW25DR3NVD : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (Unit)))
private theorem factM53SVWJVKJDJ : TopologyByExample.WeaklyInfiniteDimensionalSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factP4XW25DR3NVD Shared01.factZUPP5U53HMLQ («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factFMMV34HRUJAA : TopologicalSpace.IsCompletelyMetrizableSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factCO53UPNO2S7E Shared01.factHN6K5S4OXV2G («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
private theorem factHJBIK2NIDDGM : TopologicalSpace.SeparableSpace (sp6WYHGVUMXMLB) :=
  propLogicWZFWVUAVDWQS _ _ _ factOJZBE3JPJAET Shared01.fact6PRJAVDBNA2P («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.RigidSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h540 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h540
private theorem factG33ZMH6VT5B5 : ¬(PreconnectedSpace (spLZCYURYQE23S)) :=
  have _h539 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h541 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factGAFBH6HDCEYU : ¬(TopologyByExample.PathPreconnectedSpace (spLZCYURYQE23S)) :=
  have _h544 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h545 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDISASBMJVUU5 : LocallyConnectedSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factZQSFFM3NNBZF Shared01.factP4GEKBKPIQH4 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOUBJSBAOFNG6 : ¬(TopologyByExample.BiconnectedSpace (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factG33ZMH6VT5B5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spLZCYURYQE23S)))
private theorem fact3FCIORDIKNBW : T2Space Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
private theorem factGXCD5IOTW6PQ : T1Space Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact3FCIORDIKNBW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
private theorem factFWFEXRUGJNGI : T1Space (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factGXCD5IOTW6PQ Shared01.factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factUMFMIOBKLFC4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDHMRKGDYTXMA («conditional_rule.sum-totally-path-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXYWQUGB7KENJ : ¬(TopologyByExample.HasDispersionPoint (spLZCYURYQE23S)) :=
  propLogicNXLAYIACK4BU _ _ _ factFWFEXRUGJNGI factUMFMIOBKLFC4 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spLZCYURYQE23S)))
private theorem factSI2VGXYP346Z : ¬(TotallyDisconnectedSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU3RVIWOTOW3R («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factZRBOYAOQGPFB : ¬(TotallySeparatedSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIY6YO6LBNXLB : ¬(ZeroDimensionalSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJEBD6GUYW6AQ («conditional_rule.sum-zero-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factYXEFRRM4DD7Z : ¬(TopologyByExample.ScatteredSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUFX554VZWR46 («conditional_rule.sum-scattered» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factHCB3LSXUGJZT : ¬(DiscreteTopology (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factI3KPYZ7EAAYP : ¬(TopologyByExample.PunctiformSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMD4H4PJVTGBX («conditional_rule.sum-punctiform» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factW5C6AGMQFP6V : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
private theorem factNKMTAHBEFDNC : TopologyByExample.HasCountableDispersionSet (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factW5C6AGMQFP6V Shared01.factTRULF2ZH6VJU («conditional_rule.sum-has-countable-dispersion-set» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factYZTETOONBRX4 : ¬(ContractibleSpace (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factGAFBH6HDCEYU (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spLZCYURYQE23S)))
private theorem factFG5P3AMYXZHH : ¬(TopologyByExample.FixedPointProperty (spLZCYURYQE23S)) :=
  propLogicBTI3WTX5LYSO _ _ factG33ZMH6VT5B5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spLZCYURYQE23S)))
private theorem fact2KC4VX47WJNS : ¬(CompactSpace (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factNSI3FVTBNRFR : LocallyCompactSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factPLUE6QZGIF57 Shared01.factVYSCROMUNY7X («conditional_rule.sum-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDVK6N7FFNG6V : SigmaCompactSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factOWEHMMPA37ID Shared01.factE6FUZGPZFESN («conditional_rule.sum-sigma-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXWDY4F3S4JHU : ¬(TopologyByExample.NowhereLocallyCompactSpace (spLZCYURYQE23S)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factPO6QMTAGLTRR : TopologyByExample.HasIsolatedPoint (spLZCYURYQE23S) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h593 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h593
private theorem factUY3A7A6DKYRJ : ¬(TopologyByExample.HomogeneousSpace (spLZCYURYQE23S)) :=
  have _h592 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h594 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factQJLIOGCZCLF4 : ¬(TopologyByExample.BihomogeneousSpace (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factUY3A7A6DKYRJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLZCYURYQE23S)))
private theorem fact2GZKOG57PSLX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLZCYURYQE23S)) :=
  have _h599 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h600 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ factOJZBE3JPJAET Shared01.fact3NJMOD33LRSJ fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER Shared01.factIOEO3TVNVT5J («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOPB42LKANLV5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLZCYURYQE23S)) :=
  propLogicHSOW4744KAQM _ _ factQJLIOGCZCLF4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLZCYURYQE23S)))
private theorem factCH4MBWTNOEA6 : TopologyByExample.RigidSpace (spLZCYURYQE23S) :=
  have _h605 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h606 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ fact6RO6MRN2JPXT Shared01.factOWQD2UW4V7ER factXADWT2GUID4E Shared01.fact4WSYKLXBZIHL («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact232TW2JQVPMF : SecondCountableTopology (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factOKPNDP4FG3A3 Shared01.factKBFQWTC7Y2IS («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factG4XFSXFTZ4C7 : ¬(TopologyByExample.EmbeddableInRealLine (spLZCYURYQE23S)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJUEEDXPLXSWP («conditional_rule.sum-embeddable-in-real-line» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4ROPKIM33GA6 : ¬(∃ o : LinearOrder (spLZCYURYQE23S), @OrderTopology (spLZCYURYQE23S) _ o.toPreorder) := by
  have h613 : (SecondCountableTopology (spLZCYURYQE23S)) → (∃ o : LinearOrder (spLZCYURYQE23S), @OrderTopology (spLZCYURYQE23S) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spLZCYURYQE23S)) := by
    clear * -
    let X : Type _ := spLZCYURYQE23S
    intro h1 h2
    let : SecondCountableTopology (spLZCYURYQE23S) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spLZCYURYQE23S))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spLZCYURYQE23S))
  have h608 : ¬(∃ o : LinearOrder (spLZCYURYQE23S), @OrderTopology (spLZCYURYQE23S) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spLZCYURYQE23S)) (∃ o : LinearOrder (spLZCYURYQE23S), @OrderTopology (spLZCYURYQE23S) _ o.toPreorder) (SecondCountableTopology (spLZCYURYQE23S)) fact232TW2JQVPMF factG4XFSXFTZ4C7 h613
  exact h608
private theorem factZ3WVDWCAKXXD : TopologyByExample.DimAtMostOneSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factT4ZJQN437INL Shared01.fact44LDGT4JP3X7 («conditional_rule.sum-dim-at-most-one» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factFNIBX5PRKK4D : TopologyByExample.FiniteDimensionalSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factUTGELA6WK3LE Shared01.factM27MUY4A7XQX («conditional_rule.sum-finite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factHEUQMBHQTPQV : TopologyByExample.CountableDimensionalSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factXBB3FB6T4XVQ Shared01.factBVOGPWDKN62W («conditional_rule.sum-countable-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factZJDZXNBDJPMH : TopologyByExample.WeaklyInfiniteDimensionalSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factP4XW25DR3NVD Shared01.factVUJMG3N4YNPN («conditional_rule.sum-weakly-infinite-dimensional» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5MLM6FGPFWUQ : TopologicalSpace.IsCompletelyMetrizableSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factCO53UPNO2S7E Shared01.factPVIOK2PCUB2S («conditional_rule.sum-completely-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factGOAN2ZBKRMGQ : TopologicalSpace.SeparableSpace (spLZCYURYQE23S) :=
  propLogicWZFWVUAVDWQS _ _ _ factOJZBE3JPJAET Shared01.fact3NJMOD33LRSJ («conditional_rule.sum-separable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h627 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h627
private theorem factD64SCZHJ7GHR : ¬(PreconnectedSpace (spN7CJO6TCVA6B)) :=
  have _h628 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h629 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factJ72HCJ3WCDDW : ¬(TopologyByExample.PathPreconnectedSpace (spN7CJO6TCVA6B)) :=
  have _h632 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h633 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact5GF5MJ5A2MJM : LocallyConnectedSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2MCFDMHWQWU4 factZQSFFM3NNBZF («conditional_rule.sum-locally-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factHHBZP2FGJ42H : ¬(TopologyByExample.BiconnectedSpace (spN7CJO6TCVA6B)) :=
  propLogicHSOW4744KAQM _ _ factD64SCZHJ7GHR (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spN7CJO6TCVA6B)))
private theorem factIG2P5TH3DLUH : T1Space (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZOR4BNRAW66J factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factHIRSLNYIZAJM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3VY4WLRSAHOD («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factNZWOH3USBAOG : ¬(TopologyByExample.HasDispersionPoint (spN7CJO6TCVA6B)) :=
  propLogicNXLAYIACK4BU _ _ _ factIG2P5TH3DLUH factHIRSLNYIZAJM (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spN7CJO6TCVA6B)))
private theorem factX7XMR42JPQQG : ¬(TotallyDisconnectedSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM4PZJ2ZUL7AE («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factDHALW2L3IDPI : ¬(TotallySeparatedSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factR4NMF7TT76MS : ¬(ZeroDimensionalSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2ZUTREKQ6MDB («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factIVXALTNMEKKG : ¬(TopologyByExample.ScatteredSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSYGIYOP2NSBF («conditional_rule.sum-scattered» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factH76GS5PVW6OW : ¬(DiscreteTopology (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact3H4JDUHPSUOC : ¬(TopologyByExample.PunctiformSpace (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4ATK6ZD5QV23 («conditional_rule.sum-punctiform» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factO7RMKIZMZILC : TopologyByExample.HasCountableDispersionSet (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYLCXRUTIPU5L factW5C6AGMQFP6V («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factMC3PG6DYLIDY : ¬(ContractibleSpace (spN7CJO6TCVA6B)) :=
  propLogicHSOW4744KAQM _ _ factJ72HCJ3WCDDW (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spN7CJO6TCVA6B)))
private theorem factZHA6WDVFQS6R : ¬(TopologyByExample.FixedPointProperty (spN7CJO6TCVA6B)) :=
  propLogicBTI3WTX5LYSO _ _ factD64SCZHJ7GHR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spN7CJO6TCVA6B)))
private theorem factAYIL45KRBDNN : CompactSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJ3UC2RHH7UXC factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factHBZPUJ2KVILD : LocallyCompactSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factL7CWIFC6KQ4S factPLUE6QZGIF57 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factCTIEQTAJ3XQE : SigmaCompactSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKV4EFRE4USZN factOWEHMMPA37ID («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factTC4BSTAK4YEV : ¬(TopologyByExample.NowhereLocallyCompactSpace (spN7CJO6TCVA6B)) :=
  propLogicFV2LFWBCLOWO _ _ _ factS5CIHGBI63UB («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factVKEIEYUX3HHH : TopologyByExample.HasIsolatedPoint (spN7CJO6TCVA6B) :=
  propLogicJLNDTZPK3LVZ _ _ _ fact5DGSR5KVH76M («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h674 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h674
private theorem factRYHXFWL7BX5Z : ¬(TopologyByExample.HomogeneousSpace (spN7CJO6TCVA6B)) :=
  have _h675 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h676 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 fact6RO6MRN2JPXT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factRGPXKMXXIOBV : ¬(TopologyByExample.BihomogeneousSpace (spN7CJO6TCVA6B)) :=
  propLogicHSOW4744KAQM _ _ factRYHXFWL7BX5Z (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spN7CJO6TCVA6B)))
private theorem factXDYRFPGQEGNR : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spN7CJO6TCVA6B)) :=
  have _h681 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h682 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factKUXIFN5RZK33 factOJZBE3JPJAET Shared01.fact23SI44P6WRE5 fact6RO6MRN2JPXT Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factZCAXNOEZ3MYY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spN7CJO6TCVA6B)) :=
  propLogicHSOW4744KAQM _ _ factRGPXKMXXIOBV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spN7CJO6TCVA6B)))
private theorem factK3LOZL7KFHKR : TopologyByExample.RigidSpace (spN7CJO6TCVA6B) :=
  have _h687 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h688 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicUKSGNBKOZKUA _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 fact6RO6MRN2JPXT Shared01.factFDPGZ3E24H55 factXADWT2GUID4E («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factXI3NWFFURTJL : ¬(∃ o : LinearOrder (spN7CJO6TCVA6B), @OrderTopology (spN7CJO6TCVA6B) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factJ3UC2RHH7UXC factUWJ5QALIGAHT Shared01.factLYBU27RU4FWY («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factEAQGDVPD2XIX : ¬(TopologyByExample.EmbeddableInRealLine (spN7CJO6TCVA6B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factD4TATKTA5UQ2 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factPYM4BHZ72PEB : TopologyByExample.DimAtMostOneSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHMRJB5UTK4CT factT4ZJQN437INL («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factLJCWEG4E5KIY : TopologyByExample.FiniteDimensionalSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZIXPL2TRMJH3 factUTGELA6WK3LE («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factIPZL47IPFF6O : TopologyByExample.CountableDimensionalSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAOOGWMPHJ2WH factXBB3FB6T4XVQ («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem factURYKB6IC3WOB : TopologyByExample.WeaklyInfiniteDimensionalSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSGXHSJOIP2FC factP4XW25DR3NVD («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact7XGXQNKRQSCR : TopologicalSpace.IsCompletelyMetrizableSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBHEO7RU42RHV factCO53UPNO2S7E («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
private theorem fact4Z6DVIK3CV3R : TopologicalSpace.SeparableSpace (spN7CJO6TCVA6B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKUXIFN5RZK33 factOJZBE3JPJAET («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMSSSHZY2DUSK : Nonempty (ℝ ⊕ ℝ) := by
  have h710 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h710
  have h709 : Nonempty (ℝ ⊕ ℝ) := inferInstance
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAJDLJZIFCITK : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := by
  have h711 : Nonempty (ℝ ⊕ ℝ) := conditionMSSSHZY2DUSK
  let : Nonempty (ℝ ⊕ ℝ) := h711
  have h708 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := inferInstance
  exact h708
private theorem factXGCRHUCXXG33 : ¬(PreconnectedSpace (spC33XGD3IQL35)) :=
  have _h707 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h712 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := conditionAJDLJZIFCITK
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factMEWCIUETADTQ : ¬(TopologyByExample.PathPreconnectedSpace (spC33XGD3IQL35)) :=
  have _h715 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h716 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := conditionAJDLJZIFCITK
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factGORX5ZFTWZD2 : ¬(LocallyConnectedSpace (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVKESGRVJNIVL («conditional_rule.sum-locally-connected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factGK6YBUJIEQ5S : ¬(TopologyByExample.BiconnectedSpace (spC33XGD3IQL35)) :=
  propLogicHSOW4744KAQM _ _ factXGCRHUCXXG33 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spC33XGD3IQL35)))
private theorem factJZIJUXSEBSHH : T1Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factX7E4JT5B7UY7 Shared01.factX7E4JT5B7UY7 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem factJ3UHNS7K3BNK : T1Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factJZIJUXSEBSHH factJZIJUXSEBSHH («conditional_rule.sum-t1» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factX7T6S5AO5JNQ : T1Space (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2BL7I3WPHVZ6 factJ3UHNS7K3BNK («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factP4MANO2CO77F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factDQMQPY6ZDENH («conditional_rule.sum-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factOFWZZN2CA7GP : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factP4MANO2CO77F («conditional_rule.sum-totally-path-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factCYQ2V2SKQTTH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factOFWZZN2CA7GP («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factJ7W7V25DR53S : ¬(TopologyByExample.HasDispersionPoint (spC33XGD3IQL35)) :=
  propLogicNXLAYIACK4BU _ _ _ factX7T6S5AO5JNQ factCYQ2V2SKQTTH (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spC33XGD3IQL35)))
private theorem factITIRB3QC5GHT : ¬(TotallyDisconnectedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factNL6WZINCSBOQ («conditional_rule.sum-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
private theorem factR6NAJ5S37W2V : ¬(TotallyDisconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factITIRB3QC5GHT («conditional_rule.sum-totally-disconnected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact42DPJ6R6CW3Q : ¬(TotallyDisconnectedSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factR6NAJ5S37W2V («conditional_rule.sum-totally-disconnected» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factA5FABNR5EQOZ : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem factDOCHVHY56IPS : ¬(TotallySeparatedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factA5FABNR5EQOZ («conditional_rule.sum-totally-separated» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factM62DSG5NEIS4 : ¬(TotallySeparatedSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factDOCHVHY56IPS («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factYNJNNXC22XXO : ¬(ZeroDimensionalSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factPSEDOHEBRWAM («conditional_rule.sum-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factGUZK6VELHXHD : ¬(ZeroDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factYNJNNXC22XXO («conditional_rule.sum-zero-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factRRYJWBI6DAK7 : ¬(ZeroDimensionalSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factGUZK6VELHXHD («conditional_rule.sum-zero-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factRRSKDN2BBHQQ : ¬(TopologyByExample.ScatteredSpace (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact2ONFMS7XFVY7 («conditional_rule.sum-scattered» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factR6EUFHJVXVSM : ¬(DiscreteTopology (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factPJ2HNWC4DC27 : ¬(TopologyByExample.PunctiformSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.fact6YMX73T23BJ4 («conditional_rule.sum-punctiform» (X := (ℝ)) (Y := (ℝ)))
private theorem factIAXSLBBM4FDS : ¬(TopologyByExample.PunctiformSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factPJ2HNWC4DC27 («conditional_rule.sum-punctiform» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factZI5VLGFVC2PU : ¬(TopologyByExample.PunctiformSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factIAXSLBBM4FDS («conditional_rule.sum-punctiform» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factQENS2XQHWNJP : TopologyByExample.HasCountableDispersionSet (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factELSCXGGM4ND5 Shared01.factELSCXGGM4ND5 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ)) (Y := (ℝ)))
private theorem factAPZX6HUGTTJ6 : TopologyByExample.HasCountableDispersionSet ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factQENS2XQHWNJP factQENS2XQHWNJP («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factFZFNF4XB5UHX : TopologyByExample.HasCountableDispersionSet (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRX3P67KREOVR factAPZX6HUGTTJ6 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factSIMN3JA7ZFV6 : ¬(ContractibleSpace (spC33XGD3IQL35)) :=
  propLogicHSOW4744KAQM _ _ factMEWCIUETADTQ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spC33XGD3IQL35)))
private theorem factG2HVVUYB3ROA : ¬(TopologyByExample.FixedPointProperty (spC33XGD3IQL35)) :=
  propLogicBTI3WTX5LYSO _ _ factXGCRHUCXXG33 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spC33XGD3IQL35)))
private theorem factLLDGRSJIX57Q : ¬(CompactSpace (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact5IFFONT7B3W2 : ¬(LocallyCompactSpace (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factS3AIZMUUMANY : ¬(SigmaCompactSpace (spC33XGD3IQL35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factEOD4W4AP4NV2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factMT4LNVY7BDJQ («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factNTOFZJ2FT45U : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factEOD4W4AP4NV2 («conditional_rule.sum-nowhere-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact36XN7JGTDQPT : ¬(TopologyByExample.NowhereLocallyCompactSpace (spC33XGD3IQL35)) :=
  propLogicEORSNBC7IGRK _ _ _ factNTOFZJ2FT45U («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factJWW6BRAAP4DW : ¬(TopologyByExample.HasIsolatedPoint (ℝ ⊕ ℝ)) :=
  propLogicUJMSL3HGKMLX _ _ Shared01.factFH3OWNN27C3T Shared01.factFH3OWNN27C3T («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3QUDQJARLUUG : ¬(TopologyByExample.HasIsolatedPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicAIGMGRVLSCZC _ _ factJWW6BRAAP4DW factJWW6BRAAP4DW («conditional_rule.sum-has-isolated-point-clauses» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factXEYYIMRYDV7B : ¬(TopologyByExample.HasIsolatedPoint (spC33XGD3IQL35)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factA4WH2RFKMWJX fact3QUDQJARLUUG («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factOLNGXO54CL67 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact7DCE5OJAYXNO Shared01.fact7DCE5OJAYXNO («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3X5DAIX5UQKX : LocallyConnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factOLNGXO54CL67 factOLNGXO54CL67 («conditional_rule.sum-locally-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factTVFLFDUHKAD4 : ¬(TopologyByExample.HomogeneousSpace (spC33XGD3IQL35)) :=
  have _h797 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h798 : Nonempty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) := conditionAJDLJZIFCITK
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factVKESGRVJNIVL fact3X5DAIX5UQKX («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact45DQ6BR6UJ3R : ¬(TopologyByExample.BihomogeneousSpace (spC33XGD3IQL35)) :=
  propLogicHSOW4744KAQM _ _ factTVFLFDUHKAD4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spC33XGD3IQL35)))
private theorem factTTH5JFA3FRHK : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem factRHPS45AXKOVD : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factBBYOC3E5WOK3 factTTH5JFA3FRHK (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem factVIFHJ2UV4YAL : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem factOFJISIDLPE66 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogic4Q5CNDSGR3JZ _ _ factVIFHJ2UV4YAL factVIFHJ2UV4YAL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factKMUA2VKQQUHM : TopologyByExample.CountableDenseHomogeneousSpace (spC33XGD3IQL35) :=
  propLogicZ5QG5UVBVFQI _ _ _ factRHPS45AXKOVD factOFJISIDLPE66 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factKGE7ESAQSP3G : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spC33XGD3IQL35)) :=
  propLogicHSOW4744KAQM _ _ fact45DQ6BR6UJ3R (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spC33XGD3IQL35)))
private theorem factGG5XJT7KMV57 : ¬(TopologyByExample.RigidSpace (spC33XGD3IQL35)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZCGJ5KHQKX53 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h814 : (ZeroDimensionalSpace (ℕ → ℕ)) → (SecondCountableTopology (ℕ → ℕ)) → (T1Space (ℕ → ℕ)) → (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      intro h1 h2 h3
      let : ZeroDimensionalSpace (ℕ → ℕ) := h1
      let : SecondCountableTopology (ℕ → ℕ) := h2
      let : T1Space (ℕ → ℕ) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder)
    have h813 : ∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) (SecondCountableTopology (ℕ → ℕ)) (T1Space (ℕ → ℕ)) (ZeroDimensionalSpace (ℕ → ℕ)) Shared01.factTIHFQXKXT73R Shared01.factKH3PD26I725J Shared01.fact2BL7I3WPHVZ6 h814
    exact h813
private theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCUNFSQXLTEWA : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h817 : (((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ
      let Y : Type _ := ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompactSpace ℝ) ∨ (CompactSpace ℝ) ∨ (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder)))
    have h816 : ∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder := propLogicJMYG4YPBWV2Q (CompactSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) factMJN5IHBHX6WV factMJN5IHBHX6WV Shared01.factORBRTPO755C3 Shared01.factORBRTPO755C3 h817
    exact h816
private theorem factTYFTCGADRKQ6 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYVDVUW3Y65Y3 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h820 : (((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℝ ⊕ ℝ
      let Y : Type _ := ℝ ⊕ ℝ
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) → (CompactSpace (ℝ ⊕ ℝ)) ∨ (CompactSpace (ℝ ⊕ ℝ)) ∨ (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder)))
    have h815 : ∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder := propLogicWCJALAK2YGPK (CompactSpace (ℝ ⊕ ℝ)) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℝ ⊕ ℝ), @OrderTopology (ℝ ⊕ ℝ) _ o.toPreorder) factCUNFSQXLTEWA factCUNFSQXLTEWA factTYFTCGADRKQ6 factTYFTCGADRKQ6 h820
    exact h815
private theorem factNLG3N53AI2H5 : ¬(CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factTYFTCGADRKQ6 («conditional_rule.sum-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEP5C6EENMI5K : ∃ o : LinearOrder (spC33XGD3IQL35), @OrderTopology (spC33XGD3IQL35) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h823 : (((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (spC33XGD3IQL35), @OrderTopology (spC33XGD3IQL35) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → ℕ
      let Y : Type _ := (ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)
      exact («conditional_rule.sum-linearly-orderable-noncompact» (X := X) (Y := Y) : ((∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) → (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) → (CompactSpace (ℕ → ℕ)) ∨ (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) ∨ (∃ o : LinearOrder (spC33XGD3IQL35), @OrderTopology (spC33XGD3IQL35) _ o.toPreorder)))
    have h812 : ∃ o : LinearOrder (spC33XGD3IQL35), @OrderTopology (spC33XGD3IQL35) _ o.toPreorder := propLogicFWGDZMGCRJBD (CompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (CompactSpace (ℕ → ℕ)) (∃ o : LinearOrder (spC33XGD3IQL35), @OrderTopology (spC33XGD3IQL35) _ o.toPreorder) (∃ o : LinearOrder ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)), @OrderTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) _ o.toPreorder) (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) factZCGJ5KHQKX53 factYVDVUW3Y65Y3 Shared01.factBA33FGCTH5EN factNLG3N53AI2H5 h823
    exact h812
private theorem factI6J5PHW6NQ4D : TopologyByExample.EmbeddableInRealLine (ℕ → ℕ) :=
  propLogic2LR5MIIPGYPF _ _ _ _ Shared01.factTIHFQXKXT73R Shared01.factKH3PD26I725J Shared01.fact2BL7I3WPHVZ6 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℕ → ℕ)))
private theorem factWHDVOZJDJSIB : TopologyByExample.EmbeddableInRealLine (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact3HSLZOPX4KLE Shared01.fact3HSLZOPX4KLE («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ)) (Y := (ℝ)))
private theorem fact4CQG6IQAVOJC : TopologyByExample.EmbeddableInRealLine ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factWHDVOZJDJSIB factWHDVOZJDJSIB («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factVSKTOX4ZTFY2 : TopologyByExample.EmbeddableInRealLine (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ factI6J5PHW6NQ4D fact4CQG6IQAVOJC («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factV6XW5YGRO2BY : TopologyByExample.DimAtMostOneSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factOL5GHQGFV5EW Shared01.factOL5GHQGFV5EW («conditional_rule.sum-dim-at-most-one» (X := (ℝ)) (Y := (ℝ)))
private theorem factD3GOW3WZNO3D : TopologyByExample.DimAtMostOneSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factV6XW5YGRO2BY factV6XW5YGRO2BY («conditional_rule.sum-dim-at-most-one» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factZAASKLH2XO62 : TopologyByExample.DimAtMostOneSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact37ECF7CLB6QH factD3GOW3WZNO3D («conditional_rule.sum-dim-at-most-one» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact7SI6YET6EVA4 : TopologyByExample.FiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factSER6WPROXDCR Shared01.factSER6WPROXDCR («conditional_rule.sum-finite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factSOE3IRHLKBV2 : TopologyByExample.FiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ fact7SI6YET6EVA4 fact7SI6YET6EVA4 («conditional_rule.sum-finite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factXYSK3DQPBJQQ : TopologyByExample.FiniteDimensionalSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFQWOGDOBUFFM factSOE3IRHLKBV2 («conditional_rule.sum-finite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factOIRHZ5GUQ523 : TopologyByExample.CountableDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factEHKAO3LN3XCQ Shared01.factEHKAO3LN3XCQ («conditional_rule.sum-countable-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factB6V3DLPRXJ7J : TopologyByExample.CountableDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factOIRHZ5GUQ523 factOIRHZ5GUQ523 («conditional_rule.sum-countable-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factE4GJCD72HUQX : TopologyByExample.CountableDimensionalSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIVZVLOMIR6MT factB6V3DLPRXJ7J («conditional_rule.sum-countable-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factVSEJDQS2U3HU : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factJ25XQY3ORFHA Shared01.factJ25XQY3ORFHA («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ)) (Y := (ℝ)))
private theorem factXM7554SVABEN : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factVSEJDQS2U3HU factVSEJDQS2U3HU («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factO3KZSQLBZT64 : TopologyByExample.WeaklyInfiniteDimensionalSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factODQBWEYKKRH5 factXM7554SVABEN («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factJ66L5U4IV22G : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factEBUKQLY4W6LC Shared01.factEBUKQLY4W6LC («conditional_rule.sum-completely-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem factUE5LWNQDWQV4 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factJ66L5U4IV22G factJ66L5U4IV22G («conditional_rule.sum-completely-metrizable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factDQBPICINCH6Y : TopologicalSpace.IsCompletelyMetrizableSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBBYOC3E5WOK3 factUE5LWNQDWQV4 («conditional_rule.sum-completely-metrizable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factHDV4EWMKY2RJ : TopologicalSpace.SeparableSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factYCIQSXHZHR55 Shared01.factYCIQSXHZHR55 («conditional_rule.sum-separable» (X := (ℝ)) (Y := (ℝ)))
private theorem factHQECDQ7VXK7T : TopologicalSpace.SeparableSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factHDV4EWMKY2RJ factHDV4EWMKY2RJ («conditional_rule.sum-separable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factC4H426BMACZI : TopologicalSpace.SeparableSpace (spC33XGD3IQL35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factS3AVZIU5ZFIB factHQECDQ7VXK7T («conditional_rule.sum-separable» (X := (ℕ → ℕ)) (Y := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factSPOOHTDKURAY : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factHGPMQ6ALBPPA (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem factSKJD3FISHEVW : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact6QLTETACSYGQ : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic2ONNXVYZFURY _ _ factSKJD3FISHEVW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem factCBPUPQBNNFUG : PreconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem factUYRWBBDOXHQU : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
private theorem factW5ZK6KKSPG67 : TopologyByExample.PathPreconnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factUYRWBBDOXHQU (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (Unit)))
private theorem fact5UZTWVOYYEPI : TopologyByExample.BiconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem factV72QSFAMIOEP : TopologyByExample.HasDispersionPoint Unit :=
  have _h879 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (Unit)))
private theorem fact3V76QXDFSYU7 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ fact5UZTWVOYYEPI fact3FCIORDIKNBW (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (Unit)))
private theorem factNS6U67MGVQNJ : ZeroDimensionalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact4D5NKS2MQEVE : T0Space Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (Unit)))
private theorem factUR6H37Z3Z72L : TotallySeparatedSpace Unit :=
  propLogicILAKSUV5ZV37 _ _ _ factNS6U67MGVQNJ fact4D5NKS2MQEVE (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Unit)))
private theorem factY77Z3LVGWNOF : TopologyByExample.ScatteredSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact5PDAVUEDPEWE (fun _ ↦ «conditional_rule.ordinal-space-implies-scattered» (X := (Unit)))
private theorem factGEORFBCAEQOG : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem factI2I5MRTH6M7O : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factGEORFBCAEQOG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem factWHTWB7WWYXVA : TopologyByExample.HomogeneousSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factI2I5MRTH6M7O (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem factMX2RCWVFLGQL : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIGEERP7P46NC : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h898 : (TopologyByExample.OrdinalTopologySpace Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : TopologyByExample.OrdinalTopologySpace Unit := h1
      exact («conditional_rule.ordinal-space-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h897 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogicOVQ5B3QYRHE2 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.OrdinalTopologySpace Unit) fact5PDAVUEDPEWE h898
    exact h897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h900 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h900
private theorem factOUTFWCWMTVW4 : ¬(PreconnectedSpace (spKPSJYNW37FMX)) :=
  have _h901 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h902 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factWOL6Q7DXOEEO : ¬(TopologyByExample.PathPreconnectedSpace (spKPSJYNW37FMX)) :=
  have _h905 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h906 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact7IKZWDUL45NY : ¬(LocallyConnectedSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factUEBDNCNKBLCV : ¬(TopologyByExample.BiconnectedSpace (spKPSJYNW37FMX)) :=
  propLogicHSOW4744KAQM _ _ factOUTFWCWMTVW4 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spKPSJYNW37FMX)))
private theorem factSRCBESVA5OSW : ¬(TopologyByExample.HasDispersionPoint (spKPSJYNW37FMX)) :=
  propLogicBTI3WTX5LYSO _ _ factUEBDNCNKBLCV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spKPSJYNW37FMX)))
private theorem factO7TAIFTV6HZF : TopologyByExample.TotallyPathDisconnectedSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factNP27VFGVYMOH («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factG7OKMTUBWME2 : ¬(TotallyDisconnectedSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact44UFVLH3TK2B : ¬(TotallySeparatedSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factTSWMBUNEWYAC : ¬(ZeroDimensionalSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factWLZGU7GNOW32 : ¬(TopologyByExample.ScatteredSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factEV5G7KTG5R4D : ¬(DiscreteTopology (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact4P4MYILXIECF : ¬(TopologyByExample.PunctiformSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factFZAJ2CVZ5RC4 : TopologyByExample.HasCountableDispersionSet (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factRX3P67KREOVR («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factTP2D6TNGBR7E : ¬(ContractibleSpace (spKPSJYNW37FMX)) :=
  propLogicHSOW4744KAQM _ _ factWOL6Q7DXOEEO (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spKPSJYNW37FMX)))
private theorem factNRCDPXUANRKX : ¬(TopologyByExample.FixedPointProperty (spKPSJYNW37FMX)) :=
  propLogicBTI3WTX5LYSO _ _ factOUTFWCWMTVW4 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spKPSJYNW37FMX)))
private theorem factW56MJ4QWVTYX : ¬(CompactSpace (spKPSJYNW37FMX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factGVCZ3OSPLELJ : ¬(LocallyCompactSpace (spKPSJYNW37FMX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHT7FBYJWUBAC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factC4QG25FCSVFQ : ¬(SigmaCompactSpace (spKPSJYNW37FMX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBM7UF4J5AFFP («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factLJQAZGQHYMGU : ¬(TopologyByExample.NowhereLocallyCompactSpace (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factRJOPXWJK55SR : ¬(TopologyByExample.HasIsolatedPoint (spKPSJYNW37FMX)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factIPLULKJNM5WK Shared01.factA4WH2RFKMWJX («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNDK3JCD7CCY : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h945 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h945
private theorem fact2JPAQU5SF4GV : ¬(TopologyByExample.HomogeneousSpace (spKPSJYNW37FMX)) :=
  have _h946 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h947 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factV7XBV4C2KWCK («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factZQJQLPPIFTVS : ¬(TopologyByExample.BihomogeneousSpace (spKPSJYNW37FMX)) :=
  propLogicHSOW4744KAQM _ _ fact2JPAQU5SF4GV (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spKPSJYNW37FMX)))
private theorem factLSLUCJBXTWWF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKPSJYNW37FMX)) :=
  have _h952 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h953 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factS3AVZIU5ZFIB Shared01.factUV4KA7RV6MZG Shared01.factV7XBV4C2KWCK Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factVGEV65YXAZFR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKPSJYNW37FMX)) :=
  propLogicHSOW4744KAQM _ _ factZQJQLPPIFTVS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spKPSJYNW37FMX)))
private theorem factUBVCP5FFYB33 : ¬(TopologyByExample.RigidSpace (spKPSJYNW37FMX)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factSW5FHEKXTKIN : SecondCountableTopology (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAUU37Q44PXNP Shared01.factKH3PD26I725J («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factA4X7GB2URZ4A : ¬(TopologyByExample.EmbeddableInRealLine (spKPSJYNW37FMX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJBVRAN6FZEQS : ¬(∃ o : LinearOrder (spKPSJYNW37FMX), @OrderTopology (spKPSJYNW37FMX) _ o.toPreorder) := by
  have h964 : (SecondCountableTopology (spKPSJYNW37FMX)) → (∃ o : LinearOrder (spKPSJYNW37FMX), @OrderTopology (spKPSJYNW37FMX) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spKPSJYNW37FMX)) := by
    clear * -
    let X : Type _ := spKPSJYNW37FMX
    intro h1 h2
    let : SecondCountableTopology (spKPSJYNW37FMX) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spKPSJYNW37FMX))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spKPSJYNW37FMX))
  have h959 : ¬(∃ o : LinearOrder (spKPSJYNW37FMX), @OrderTopology (spKPSJYNW37FMX) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spKPSJYNW37FMX)) (∃ o : LinearOrder (spKPSJYNW37FMX), @OrderTopology (spKPSJYNW37FMX) _ o.toPreorder) (SecondCountableTopology (spKPSJYNW37FMX)) factSW5FHEKXTKIN factA4X7GB2URZ4A h964
  exact h959
private theorem fact25BNLG4A4QKT : TopologyByExample.DimAtMostOneSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHOOOQU6SHXDD Shared01.fact37ECF7CLB6QH («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact5EGTGRPCUEX2 : TopologyByExample.FiniteDimensionalSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYFHLBKVWAXRK Shared01.factFQWOGDOBUFFM («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factDHSREKBAKEM7 : TopologyByExample.CountableDimensionalSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factIVZVLOMIR6MT («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem fact4CR7IU3R6KRT : TopologyByExample.WeaklyInfiniteDimensionalSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factODQBWEYKKRH5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factK75UI2RGTYTX : TopologicalSpace.IsCompletelyMetrizableSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDWUIPDWQWU43 Shared01.factBBYOC3E5WOK3 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
private theorem factGEVY5GXA57UX : TopologicalSpace.SeparableSpace (spKPSJYNW37FMX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factS3AVZIU5ZFIB («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h979 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h979
private theorem factCH5NCQ2EEO27 : ¬(PreconnectedSpace (sp6QCEZXGZKK4R)) :=
  have _h978 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h980 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factIN4N5JB5GMUQ : ¬(TopologyByExample.PathPreconnectedSpace (sp6QCEZXGZKK4R)) :=
  have _h983 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h984 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factLTFNQQM6UA4R : ¬(TopologyByExample.BiconnectedSpace (sp6QCEZXGZKK4R)) :=
  propLogicHSOW4744KAQM _ _ factCH5NCQ2EEO27 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (sp6QCEZXGZKK4R)))
private theorem factW2PZZI3ZANA7 : ¬(TopologyByExample.HasDispersionPoint (sp6QCEZXGZKK4R)) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact532PHBPEK4DX (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (sp6QCEZXGZKK4R)))
private theorem factZ7FV3JUZGSVN : ¬(ContractibleSpace (sp6QCEZXGZKK4R)) :=
  propLogicHSOW4744KAQM _ _ factIN4N5JB5GMUQ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (sp6QCEZXGZKK4R)))
private theorem factOLSVZSRNXZR7 : ¬(TopologyByExample.FixedPointProperty (sp6QCEZXGZKK4R)) :=
  propLogicBTI3WTX5LYSO _ _ factCH5NCQ2EEO27 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (sp6QCEZXGZKK4R)))
private theorem factKYQLO3ISFM6N : CompactSpace (sp6QCEZXGZKK4R) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factU7327HKGUHSV Shared01.factSQYWQ4PUNCGW («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYRCDQ4GP5BRN : ¬(TopologyByExample.HomogeneousSpace (sp6QCEZXGZKK4R)) :=
  propLogicHSOW4744KAQM _ _ Shared01.factT4Y5C56KTLWL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp6QCEZXGZKK4R)))
private theorem factNG4RI3VXZRYK : ¬(TopologyByExample.BihomogeneousSpace (sp6QCEZXGZKK4R)) :=
  propLogicHSOW4744KAQM _ _ factYRCDQ4GP5BRN (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6QCEZXGZKK4R)))
private theorem factC5ZUU7YP42BH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6QCEZXGZKK4R)) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared01.factBBQ2WN4M2LWE Shared01.factT4Y5C56KTLWL (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp6QCEZXGZKK4R)))
private theorem factN7G3ABN5CIJ3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6QCEZXGZKK4R)) :=
  propLogicHSOW4744KAQM _ _ factNG4RI3VXZRYK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6QCEZXGZKK4R)))
private theorem factAIYVQIRNKXOC : ¬(∃ o : LinearOrder (sp6QCEZXGZKK4R), @OrderTopology (sp6QCEZXGZKK4R) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factSQYWQ4PUNCGW Shared01.factMVCELT3VKN66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJLY76XOWTGOI : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.factCPCYOJ55LJNT Shared01.factISY6MUSB6UAT (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factNICORL4ZFPLJ : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factMNBQEYNCISEJ factJLY76XOWTGOI (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factQ2XALECC3NVA : ¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factNICORL4ZFPLJ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWKQYJN4NMYEL : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ Shared01.factDW456WKYOPP4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factO3A3EW3MVQUK : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FiniteErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWEQN6UUHX7MR (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factXHXOCMNYXV6K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factO3A3EW3MVQUK Shared01.factISY6MUSB6UAT (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact6N3D46HWQN4J : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.FiniteErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factTCBHTP2A6ZXP (fun _ ↦ «conditional_rule.go-space-implies-dim-at-most-one» (X := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7HFLRH6LOIQ5 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := by
  have h1021 : (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.FiniteErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FiniteErdosStar.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.FiniteErdosStar.Space)
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.FiniteErdosStar.Space)
  have h1018 : ¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.FiniteErdosStar.Space) (∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder) fact6N3D46HWQN4J h1021
  exact h1018
private theorem fact7IECMCFLRRXE : ¬(PreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have _h1024 : Nonempty (ℝ ⊕ ℝ) := conditionMSSSHZY2DUSK
  have _h1025 : Nonempty (ℝ ⊕ ℝ) := conditionMSSSHZY2DUSK
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factAKJQENF372RF : ¬(PreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ fact7IECMCFLRRXE («conditional_rule.countable-power-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factWBJBUH6FM3ZP : ¬(TopologyByExample.PathPreconnectedSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  have _h1030 : Nonempty (ℝ ⊕ ℝ) := conditionMSSSHZY2DUSK
  have _h1031 : Nonempty (ℝ ⊕ ℝ) := conditionMSSSHZY2DUSK
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factCYE2AQ2CVHBZ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factWBJBUH6FM3ZP («conditional_rule.countable-power-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factV5UGEVQKLMVI : ¬(LocallyConnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicT2NUDEUJ2DD7 _ _ _ fact7IECMCFLRRXE («conditional_rule.countable-power-locally-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factX2OEBAQOSGBN : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared01.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem factC7BZXEWYGWOW : ¬(DiscreteTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic7PWUW42FGD5U _ _ factX2OEBAQOSGBN («conditional_rule.sum-discrete» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factVBUORCWM4GUF : ¬(Subsingleton ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factC7BZXEWYGWOW (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factHMHANJC7GL7B : ¬(TopologyByExample.BiconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicQVVFWS6YJUX6 _ _ factVBUORCWM4GUF («conditional_rule.countable-power-biconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factXD7XS377RMBR : ¬(TopologyByExample.HasDispersionPoint ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicNXLAYIACK4BU _ _ _ factJ3UHNS7K3BNK factOFWZZN2CA7GP (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factJA6HI4ESLMHM : ¬(TopologyByExample.HasDispersionPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicIBBLHP4BUOTA _ _ _ factXD7XS377RMBR («conditional_rule.countable-power-has-dispersion-point» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factW5Z2CQISRZAM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factOFWZZN2CA7GP («conditional_rule.countable-power-totally-path-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factHEYEDK2HI7CU : ¬(TotallyDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factR6NAJ5S37W2V («conditional_rule.countable-power-totally-disconnected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factMEMII6YLMOF5 : ¬(TotallySeparatedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factDOCHVHY56IPS («conditional_rule.countable-power-totally-separated» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factGS5XPSC3QY6A : ¬(ZeroDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factGUZK6VELHXHD («conditional_rule.countable-power-zero-dimensional» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factTWTPLM4NMS5R : ¬(TopologyByExample.ScatteredSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicQVVFWS6YJUX6 _ _ factVBUORCWM4GUF («conditional_rule.countable-power-scattered» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact6O5T3X6TYAAR : ¬(DiscreteTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicQVVFWS6YJUX6 _ _ factVBUORCWM4GUF («conditional_rule.countable-power-discrete» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factKATVNJETRMKC : ¬(TopologyByExample.PunctiformSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicAHLBXSEGHYIE _ _ factIAXSLBBM4FDS («conditional_rule.countable-power-punctiform-reflection» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factLESGZSDTZHMQ : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic44LXJA634E5O _ _ _ factR6NAJ5S37W2V («conditional_rule.countable-power-not-cds-of-not-td» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact6PCU7CJI2GCB : ¬(ContractibleSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicHSOW4744KAQM _ _ factWBJBUH6FM3ZP (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factXPMCHY3DU2IV : ¬(ContractibleSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ fact6PCU7CJI2GCB («conditional_rule.countable-power-contractible» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factC26VEFFSAAKI : ¬(TopologyByExample.FixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ fact7IECMCFLRRXE (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factPUBPCRJ4IYOK : ¬(TopologyByExample.FixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicOBGIRBWUFJA7 _ _ _ _ factC26VEFFSAAKI («conditional_rule.countable-power-polish-clauses» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factUOYVRLM3COE6 : ¬(CompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicNKU4AAMQSKQG _ _ factNLG3N53AI2H5 («conditional_rule.countable-power-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factYZTUY5ZOMVGF : ¬(LocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factNLG3N53AI2H5 («conditional_rule.countable-power-locally-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factZE3TFZLVIZGW : ¬(SigmaCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic5ZRIUPBRTMDM _ _ factNLG3N53AI2H5 («conditional_rule.countable-power-sigma-compact» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factWZQD2W46HHGK : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicKCAFC6BMS3ZN _ _ _ _ factNLG3N53AI2H5 («conditional_rule.countable-power-polish-clauses» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factKYHMGCNW7PQU : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic2LID34P6SCUI _ _ factWZQD2W46HHGK (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem factSML3UUMLDQB5 : TopologyByExample.HomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicWKQHVF3OW2FA _ _ _ _ _ fact3X5DAIX5UQKX fact4CQG6IQAVOJC factOFJISIDLPE66 fact3QUDQJARLUUG (fun _ _ _ h4 ↦ «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h4 := h4))
private theorem factZLCKCSNPV5QC : TopologyByExample.HomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic2ONNXVYZFURY _ _ factSML3UUMLDQB5 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact2SHRLI5DU2P7 : SecondCountableTopology (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factLYEEXVTCGFNW Shared01.factLYEEXVTCGFNW («conditional_rule.sum-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem factTPPKOO3QQD6B : SecondCountableTopology ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ fact2SHRLI5DU2P7 fact2SHRLI5DU2P7 («conditional_rule.sum-second-countable» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factOHA667NIC4QV : T2Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factL2R2SRW6CPR6 Shared01.factL2R2SRW6CPR6 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem factVNFLOEVCQLZ2 : T2Space ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ factOHA667NIC4QV factOHA667NIC4QV («conditional_rule.sum-t2» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem fact3EEKCIEUHQH6 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.factR2WCL74NM3XT Shared01.factR2WCL74NM3XT («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factMY5B4BW63JZI : LocallyCompactSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ fact3EEKCIEUHQH6 fact3EEKCIEUHQH6 («conditional_rule.sum-locally-compact» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factV4NBVTVYX4HD : TopologyByExample.BihomogeneousSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicV6UPH34FKTKP _ _ _ _ _ _ factTPPKOO3QQD6B factOFJISIDLPE66 factSML3UUMLDQB5 factVNFLOEVCQLZ2 factMY5B4BW63JZI (fun _ _ _ _ _ ↦ «conditional_rule.locally-compact-homogeneous-cdh-implies-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factOEX4LCDBYQHF : TopologyByExample.BihomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic2ONNXVYZFURY _ _ factV4NBVTVYX4HD (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factRSHLW2O4MZQC : T2Space (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4PMWLDHUWOJX _ _ factVNFLOEVCQLZ2 («conditional_rule.countable-power-t2» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factYNJUO5GIC3ZZ : SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4PMWLDHUWOJX _ _ factTPPKOO3QQD6B («conditional_rule.countable-power-second-countable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ Shared01.factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
private theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
private theorem fact5TCQHGMABNXP : RegularSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ factD4LMTRH63KUP factD4LMTRH63KUP («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
private theorem factZX6XV5E7CFPW : RegularSpace ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicX3MB5SXUIVIZ _ _ fact5TCQHGMABNXP fact5TCQHGMABNXP («conditional_rule.sum-regular» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factZJOHIWBXYWAM : RegularSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4PMWLDHUWOJX _ _ factZX6XV5E7CFPW («conditional_rule.countable-power-regular» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factEM6GTCQT43C7 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4PMWLDHUWOJX _ _ factUE5LWNQDWQV4 («conditional_rule.countable-power-completely-metrizable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factBL2LAUACTB2K : BaireSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicOVQ5B3QYRHE2 _ _ factEM6GTCQT43C7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem factPAX7VB3O5TNV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factRSHLW2O4MZQC factYNJUO5GIC3ZZ factZLCKCSNPV5QC factZJOHIWBXYWAM factBL2LAUACTB2K factKATVNJETRMKC factV5UGEVQKLMVI (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (h7 := h7))
private theorem factBVTHVKYJNRCI : TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)) :=
  propLogicFWGDX4MNMZWF _ _ _ _ fact4CQG6IQAVOJC factSML3UUMLDQB5 factR6NAJ5S37W2V (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) (h3 := h3))
private theorem factP7Z5IOQXNIAO : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicDA662PRTXB2T _ _ factBVTHVKYJNRCI («conditional_rule.countable-power-admits-compatible-group» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact4ZITIS3LSJUD : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared01.factUYZNWAUJWACQ Shared01.factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
private theorem factDB4PEXOC6PWZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogicF5BNU2YWZFZ4 _ _ fact4ZITIS3LSJUD fact4ZITIS3LSJUD («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem factEUIUHH4AMVLZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogicHMST7BWSWXWR _ _ factDB4PEXOC6PWZ factDB4PEXOC6PWZ («conditional_rule.sum-hfpp-reflects» (X := (ℝ ⊕ ℝ)) (Y := (ℝ ⊕ ℝ)))
private theorem factP2AUS2LJNIPJ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicAHLBXSEGHYIE _ _ factEUIUHH4AMVLZ («conditional_rule.countable-power-hfpp-reflects» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factTBCH6LEY7X74 : ¬(TopologyByExample.RigidSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogic6WHBTTNKKPNE _ _ _ factP2AUS2LJNIPJ factP7Z5IOQXNIAO (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (h2 := h2))
private theorem factXPZX4WKYBOG3 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicOQOI57QTEL7U _ _ _ factR6NAJ5S37W2V («conditional_rule.countable-power-not-cds-of-not-td» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOGGC42Y74M2I : ¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) := by
  have h1139 : (SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) → (∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := by
    clear * -
    let X : Type _ := ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))
    intro h1 h2
    let : SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
  have h1136 : ¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) (∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) (SecondCountableTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) factYNJUO5GIC3ZZ factXPZX4WKYBOG3 h1139
  exact h1136
private theorem factVZDAB6YY5GM3 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicWSOL3WWAK5UO _ _ _ _ _ factVNFLOEVCQLZ2 factOFWZZN2CA7GP («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factMUI4SWMQEKFG : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicHSOW4744KAQM _ _ factVZDAB6YY5GM3 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))))
private theorem fact3M5IQSI4H4LF : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicWCWUF5FBZ7WC _ _ _ _ _ factVNFLOEVCQLZ2 factOFWZZN2CA7GP («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem fact2FPDR3KTZD77 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) :=
  propLogicCEPIKMFD6WTG _ _ _ _ _ factVNFLOEVCQLZ2 factOFWZZN2CA7GP («conditional_rule.countable-power-closed-arc-dimension» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
private theorem factC4HRGVPAXQ4O : TopologicalSpace.SeparableSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) :=
  propLogic4PMWLDHUWOJX _ _ factHQECDQ7VXK7T («conditional_rule.countable-power-separable» (X := ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h1151 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h1151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWXG2Q24YJ7C6 : Nonempty TopologyByExample.FiniteErdosStar.Space := by
  have h1153 : Nonempty TopologyByExample.FiniteErdosStar.Space := ⟨TopologyByExample.FiniteErdosStar.tip⟩
  exact h1153
private theorem factNJXRQTYEMV35 : ¬(PreconnectedSpace (spX657VIHLOHCP)) :=
  have _h1152 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1154 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7EWURJJ3YGXP : ¬(TopologyByExample.PathPreconnectedSpace (spX657VIHLOHCP)) :=
  have _h1157 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1158 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factYLS22IBIWSKA : ¬(LocallyConnectedSpace (spX657VIHLOHCP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW42KB4X7ELN7 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factTLPYYXQZRQKG : ¬(TopologyByExample.BiconnectedSpace (spX657VIHLOHCP)) :=
  propLogicHSOW4744KAQM _ _ factNJXRQTYEMV35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spX657VIHLOHCP)))
private theorem fact7KESKE2UYVX6 : T1Space (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOVXCWNN4WN4W Shared01.factMGRHLIELULC5 («conditional_rule.sum-t1» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factP7RO5TW4BDHM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factE5O74DQ6ZXEW («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factPEZ3NG3MBJNH : ¬(TopologyByExample.HasDispersionPoint (spX657VIHLOHCP)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7KESKE2UYVX6 factP7RO5TW4BDHM (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spX657VIHLOHCP)))
private theorem factWOOYYHAQZVNV : ¬(TotallyDisconnectedSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSBM5QDAJRNIY («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factIANB4EYYOJXA : ¬(TotallySeparatedSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact66LNM5VM4GWF : ¬(ZeroDimensionalSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQXCBVKXH47MD («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factVNUA4EPRM4UG : ¬(TopologyByExample.ScatteredSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact4YN66BIZTXAR : ¬(DiscreteTopology (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact7Q7G4M4H4FRB : ¬(TopologyByExample.PunctiformSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYXUGHMYWRI77 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factBHY7JPB3GVWF : TopologyByExample.HasCountableDispersionSet (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYNCBYVREKFPJ Shared01.factHZNGNVDXYXCB («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factO4QJ75HTOIVP : ¬(ContractibleSpace (spX657VIHLOHCP)) :=
  propLogicHSOW4744KAQM _ _ fact7EWURJJ3YGXP (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spX657VIHLOHCP)))
private theorem factHCWRZ6TNP5GH : ¬(TopologyByExample.FixedPointProperty (spX657VIHLOHCP)) :=
  propLogicBTI3WTX5LYSO _ _ factNJXRQTYEMV35 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spX657VIHLOHCP)))
private theorem factLHMHVL6O7SGR : ¬(CompactSpace (spX657VIHLOHCP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5MEEPXJ76MXA («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRVVTKM4QRXFQ : ¬(LocallyCompactSpace (spX657VIHLOHCP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAT243JXJ5H5D («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factWUA435W4QW67 : ¬(SigmaCompactSpace (spX657VIHLOHCP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factO5NCFLJJIQSD («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factCEB6GTNTGOSY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK6VRVHNZ5WVX («conditional_rule.sum-nowhere-locally-compact» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factEUQ5VTQRV272 : ¬(TopologyByExample.HasIsolatedPoint (spX657VIHLOHCP)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factG3RFBMITES34 Shared01.fact7MEQLDPDK73G («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factMI7765SCFQ62 : ¬(TopologyByExample.HomogeneousSpace (spX657VIHLOHCP)) :=
  have _h1199 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1200 : Nonempty TopologyByExample.FiniteErdosStar.Space := conditionWXG2Q24YJ7C6
  propLogicWRSDH7H7KJWP _ _ _ Shared01.factBAXPULWZJPXK Shared01.factW42KB4X7ELN7 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factURAHT2RT543R : ¬(TopologyByExample.BihomogeneousSpace (spX657VIHLOHCP)) :=
  propLogicHSOW4744KAQM _ _ factMI7765SCFQ62 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spX657VIHLOHCP)))
private theorem factPZLONWI2VJP4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spX657VIHLOHCP)) :=
  propLogicRYZR3Y7QGOGD _ _ _ _ _ _ _ _ _ _ Shared01.factTGINRJEPPBZW Shared01.factU5X243DMUWUE Shared01.factK6TBV6VPJPSI Shared01.factCWRGVNO6YHIO Shared01.factKOVFESONC5QQ («conditional_rule.sum-lc-nlc-symmetry» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factQW2CNZO3ND2X : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spX657VIHLOHCP)) :=
  propLogicHSOW4744KAQM _ _ factURAHT2RT543R (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spX657VIHLOHCP)))
private theorem factMZGI4CXLB7A5 : ¬(TopologyByExample.RigidSpace (spX657VIHLOHCP)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factTQNES4CBKDFR : SecondCountableTopology (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZMIH2WLE7WN7 Shared01.factPP64US3IJVRF («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact2ADAABBCNV2Y : ¬(TopologyByExample.EmbeddableInRealLine (spX657VIHLOHCP)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact34FNPVYI4EDS («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYRL4D35SUQDT : ¬(∃ o : LinearOrder (spX657VIHLOHCP), @OrderTopology (spX657VIHLOHCP) _ o.toPreorder) := by
  have h1215 : (SecondCountableTopology (spX657VIHLOHCP)) → (∃ o : LinearOrder (spX657VIHLOHCP), @OrderTopology (spX657VIHLOHCP) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spX657VIHLOHCP)) := by
    clear * -
    let X : Type _ := spX657VIHLOHCP
    intro h1 h2
    let : SecondCountableTopology (spX657VIHLOHCP) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spX657VIHLOHCP))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spX657VIHLOHCP))
  have h1210 : ¬(∃ o : LinearOrder (spX657VIHLOHCP), @OrderTopology (spX657VIHLOHCP) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spX657VIHLOHCP)) (∃ o : LinearOrder (spX657VIHLOHCP), @OrderTopology (spX657VIHLOHCP) _ o.toPreorder) (SecondCountableTopology (spX657VIHLOHCP)) factTQNES4CBKDFR fact2ADAABBCNV2Y h1215
  exact h1210
private theorem factPBDKM23OJU4P : ¬(TopologyByExample.DimAtMostOneSpace (spX657VIHLOHCP)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTCBHTP2A6ZXP («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact4GQDWPDDYQYM : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
private theorem fact7LX3FDBDA6J2 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ fact4GQDWPDDYQYM (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
private theorem factA6CJYMRHUNWX : TopologyByExample.FiniteDimensionalSpace (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7LX3FDBDA6J2 Shared01.factYDDB7TX3EMPY («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem fact2IYSAONHJKQ5 : TopologyByExample.CountableDimensionalSpace (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFSQKY2ONKWHO Shared01.factRDNBMO6YDZKK («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factRK3VBAGXXBEO : TopologyByExample.WeaklyInfiniteDimensionalSpace (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWDQNWTA3PCSZ Shared01.factF7ZVWSSOD6A3 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factVFVKEAQXQ55K : TopologicalSpace.IsCompletelyMetrizableSpace (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKXM4P5V2OUKI Shared01.factNVS6DRUNDKVS («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
private theorem factJ54M4WLMG4OP : TopologicalSpace.SeparableSpace (spX657VIHLOHCP) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTGINRJEPPBZW Shared01.factU5X243DMUWUE («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.FiniteErdosStar.Space)))
-- 1110000000000100000000000000000: product(closed-half-plane, rigid-real-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (PreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (TopologyByExample.PathPreconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (LocallyConnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallyDisconnectedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TotallySeparatedSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(DiscreteTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (ContractibleSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(CompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(LocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(SigmaCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.RigidSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(∃ o : LinearOrder ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), @OrderTopology ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)))) := ⟨factB3S7NV7TJES3, fact6VAT774HGPVV, fact5PBIYKWKDESW, factFFGJYO5LSTVL, factUMYU4LTTHSCJ, factTNP5H5VQJCKP, factBTT7ZPRTSALA, factGUVUSI5DSDGN, factIX2SOEVGJCJR, factDR73QPMZORBB, factUMHU5DXAJWKD, factANSKLYHG72LT, fact7MPVW5G3DH4W, factRO2DYLPJUEZR, fact5E3MO3VTUINV, factCUS6QFYMYBEX, factDH24K5HEUSLU, factHNUF2U6JSGZQ, fact3UMUJSBA5KR3, factNUC6SOZTSJA3, factNOK3USO6SEE5, factFKL6IRECCBAN, factZ6ZQEBFAEAFO, factZBPAJ2SV2JJM, factDOFAVNKDPV7D, factXY5UVNWZIZPD, factDDF7NNLTO7LW, factL3AAYR45JDRH, factJXB5TWFRJDRE, factJRM5CIMGQKOA, factHI2R4GQINPQG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)) = (fun i ↦ (8199 : Nat).testBit i.val) :=
  Core.mk_realises 8199 (dec_true factB3S7NV7TJES3) (dec_true fact6VAT774HGPVV) (dec_true fact5PBIYKWKDESW) (dec_false factFFGJYO5LSTVL) (dec_false factUMYU4LTTHSCJ) (dec_false factTNP5H5VQJCKP) (dec_false factBTT7ZPRTSALA) (dec_false factGUVUSI5DSDGN) (dec_false factIX2SOEVGJCJR) (dec_false factDR73QPMZORBB) (dec_false factUMHU5DXAJWKD) (dec_false factANSKLYHG72LT) (dec_false fact7MPVW5G3DH4W) (dec_true factRO2DYLPJUEZR) (dec_false fact5E3MO3VTUINV) (dec_false factCUS6QFYMYBEX) (dec_false factDH24K5HEUSLU) (dec_false factHNUF2U6JSGZQ) (dec_false fact3UMUJSBA5KR3) (dec_false factNUC6SOZTSJA3) (dec_false factNOK3USO6SEE5) (dec_false factFKL6IRECCBAN) (dec_false factZ6ZQEBFAEAFO) (dec_false factZBPAJ2SV2JJM) (dec_false factDOFAVNKDPV7D) (dec_false factXY5UVNWZIZPD) (dec_false factDDF7NNLTO7LW) (dec_false factL3AAYR45JDRH) (dec_false factJXB5TWFRJDRE) (dec_false factJRM5CIMGQKOA) (dec_false factHI2R4GQINPQG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8199 : Nat).testBit i.val) :=
  ⟨((ℝ × Set.Ico (0 : ℝ) 1) × (TopologyByExample.RigidRealPower)), inferInstance, ⟨factTOPUFDLV3B4H, fact3IBHFKQV63PD⟩, realises8⟩
-- 1110000000000111110000001000000: rigid-hilbert-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (PreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyConnectedSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TotallySeparatedSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(DiscreteTopology TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube)) ∧ (ContractibleSpace TopologyByExample.RigidHilbertCube) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube) ∧ (CompactSpace TopologyByExample.RigidHilbertCube) ∧ (LocallyCompactSpace TopologyByExample.RigidHilbertCube) ∧ (SigmaCompactSpace TopologyByExample.RigidHilbertCube) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidHilbertCube)) ∧ (TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube) ∧ (¬(∃ o : LinearOrder TopologyByExample.RigidHilbertCube, @OrderTopology TopologyByExample.RigidHilbertCube _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidHilbertCube)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube)) := ⟨factFKXICBNYFHFB, factTFFN2KVZG2QY, factY4HZKFGRPAKQ, factFR2Y42JBM7FZ, factPMFHF4VPTNU4, factOTZ2GN5XE33N, factTQMFVY5TAT5T, factZPBUBG4FOOWE, factFSSEXRS7RV6X, factJQTAZIURS5Z3, factNLEA3LTI5XNF, factLZHXLMBX246Y, fact7DKKLHZRZCUE, factQ57JTFCIALAC, factX7K6FVNGMFMS, fact6HDXXOE5M2HF, factKSMVZAJD2HBF, factWM3VCKDDWT2S, fact45KZD7GP7OEW, fact4BVT3YRRAB23, factXCEHLMBATUQQ, factLTRTBAFI66GL, factIBG4TSTL4YWR, factY42YDPOHLOJC, factWHLWAJ5WHALN, factXJGDLCEJX4DP, factHUVD4DX5WDWL, factZ5SFTGQ4AZL2, fact6FTRIGOC6UGK, factZX4J54AN3TBZ, factM4JIJWF75HPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.RigidHilbertCube) = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  Core.mk_realises 17031175 (dec_true factFKXICBNYFHFB) (dec_true factTFFN2KVZG2QY) (dec_true factY4HZKFGRPAKQ) (dec_false factFR2Y42JBM7FZ) (dec_false factPMFHF4VPTNU4) (dec_false factOTZ2GN5XE33N) (dec_false factTQMFVY5TAT5T) (dec_false factZPBUBG4FOOWE) (dec_false factFSSEXRS7RV6X) (dec_false factJQTAZIURS5Z3) (dec_false factNLEA3LTI5XNF) (dec_false factLZHXLMBX246Y) (dec_false fact7DKKLHZRZCUE) (dec_true factQ57JTFCIALAC) (dec_true factX7K6FVNGMFMS) (dec_true fact6HDXXOE5M2HF) (dec_true factKSMVZAJD2HBF) (dec_true factWM3VCKDDWT2S) (dec_false fact45KZD7GP7OEW) (dec_false fact4BVT3YRRAB23) (dec_false factXCEHLMBATUQQ) (dec_false factLTRTBAFI66GL) (dec_false factIBG4TSTL4YWR) (dec_false factY42YDPOHLOJC) (dec_true factWHLWAJ5WHALN) (dec_false factXJGDLCEJX4DP) (dec_false factHUVD4DX5WDWL) (dec_false factZ5SFTGQ4AZL2) (dec_false fact6FTRIGOC6UGK) (dec_false factZX4J54AN3TBZ) (dec_false factM4JIJWF75HPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17031175 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidHilbertCube), inferInstance, ⟨factNW4HBUIV5LGS, factLNJJD5SSJCEE⟩, realises50⟩
-- 0010000000000001110100001000000: sum(one-point-space, rigid-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)))) := ⟨factA5UAY3MTGFXP, factDHMGAX23DEOZ, fact7PP2USMLGDS4, factE6A34TVRTS5P, factVLCWFEW3GAAB, fact43X3KMK2AXBR, factITSTKSZYHD4Z, factFGKYIU5WRPLD, factGLPC3RLR5ZFJ, factFLPQINFUAYB6, factE7727MTXFWPZ, factT4E5G6VQFMXK, fact4XR43HBR3CVP, fact52KXJK3GV7GV, fact333VCFITRXTY, factRF7ACJATE6TL, factQ6IABS77K5B7, factZLV4X7ZLG6LG, factFAUWVDIQC5MC, factCX536KBDPEEX, factEP5TELT767XN, fact4M53GP357Z2B, fact6MB3MFEOGIWJ, fact6K5IZMMO6UVN, factOCEYJZ4TVLRP, factXS77LZ4TGKNV, factS5VL36WSMC6Q, factFJB3NX5PTHRH, factWS4PEOA3JU4K, fact642IEDDDLZ6P, fact6E6AIA7NJPGD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidHilbertCube)) = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  Core.mk_realises 17530884 (dec_false factA5UAY3MTGFXP) (dec_false factDHMGAX23DEOZ) (dec_true fact7PP2USMLGDS4) (dec_false factE6A34TVRTS5P) (dec_false factVLCWFEW3GAAB) (dec_false fact43X3KMK2AXBR) (dec_false factITSTKSZYHD4Z) (dec_false factFGKYIU5WRPLD) (dec_false factGLPC3RLR5ZFJ) (dec_false factFLPQINFUAYB6) (dec_false factE7727MTXFWPZ) (dec_false factT4E5G6VQFMXK) (dec_false fact4XR43HBR3CVP) (dec_false fact52KXJK3GV7GV) (dec_false fact333VCFITRXTY) (dec_true factRF7ACJATE6TL) (dec_true factQ6IABS77K5B7) (dec_true factZLV4X7ZLG6LG) (dec_false factFAUWVDIQC5MC) (dec_true factCX536KBDPEEX) (dec_false factEP5TELT767XN) (dec_false fact4M53GP357Z2B) (dec_false fact6MB3MFEOGIWJ) (dec_false fact6K5IZMMO6UVN) (dec_true factOCEYJZ4TVLRP) (dec_false factXS77LZ4TGKNV) (dec_false factS5VL36WSMC6Q) (dec_false factFJB3NX5PTHRH) (dec_false factWS4PEOA3JU4K) (dec_false fact642IEDDDLZ6P) (dec_false fact6E6AIA7NJPGD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17530884 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidHilbertCube)), inferInstance, ⟨factUO7HBKGROFND, factLQX4PELOTMNT⟩, realises52⟩
-- 0000000000000000000000000000111: sum(baire-space, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(∃ o : LinearOrder ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), @OrderTopology ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) := ⟨fact3IX3JAEUFBXD, fact4UCDVEKRNT6Z, factHNKRTWYFBTBV, factW3RDRPPPYKIF, factQDW5D3AVZHA3, factT22PTAKBNQ5J, factMEZWWGZI3ZS6, factMDDJWFFHQPE5, factFMC2BA2MJDBJ, factTQSDMZHC53UU, factB2JFCPYE4MTT, factK2LK77CKZSPH, factGPHO2DPPOUR7, factJY5HC74B6W2V, factNEOYPM6CR377, factQTPQB6BHELWA, factOOULCQOWM7ZU, factHK36PBSVMTGW, factX6NG5QHR5YUJ, fact32AFLP75IXAV, factXBPS2K5URNZQ, factENHRCL326E23, factQ5C3KRHMSXTK, fact2YAZCQZE22UP, factX3NG6LOCOOQR, factMJI4B5GRYXRS, factEIEXEM2OZX7B, factMIGLE6OO2L2R, factUJXA3T7BKSCL, fact3IYVL7ZDKCPT, factMQ4FKTUX4EIA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  Core.mk_realises 1879048192 (dec_false fact3IX3JAEUFBXD) (dec_false fact4UCDVEKRNT6Z) (dec_false factHNKRTWYFBTBV) (dec_false factW3RDRPPPYKIF) (dec_false factQDW5D3AVZHA3) (dec_false factT22PTAKBNQ5J) (dec_false factMEZWWGZI3ZS6) (dec_false factMDDJWFFHQPE5) (dec_false factFMC2BA2MJDBJ) (dec_false factTQSDMZHC53UU) (dec_false factB2JFCPYE4MTT) (dec_false factK2LK77CKZSPH) (dec_false factGPHO2DPPOUR7) (dec_false factJY5HC74B6W2V) (dec_false factNEOYPM6CR377) (dec_false factQTPQB6BHELWA) (dec_false factOOULCQOWM7ZU) (dec_false factHK36PBSVMTGW) (dec_false factX6NG5QHR5YUJ) (dec_false fact32AFLP75IXAV) (dec_false factXBPS2K5URNZQ) (dec_false factENHRCL326E23) (dec_false factQ5C3KRHMSXTK) (dec_false fact2YAZCQZE22UP) (dec_false factX3NG6LOCOOQR) (dec_false factMJI4B5GRYXRS) (dec_false factEIEXEM2OZX7B) (dec_false factMIGLE6OO2L2R) (dec_true factUJXA3T7BKSCL) (dec_true fact3IYVL7ZDKCPT) (dec_true factMQ4FKTUX4EIA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879048192 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, ⟨factNWZHQ3GFF2FK, factRFE6X2F4S73M⟩, realises70⟩
-- 1110000000000100110000000000111: closed-half-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.BiconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.ScatteredSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.PunctiformSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (ContractibleSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.FixedPointProperty (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (LocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.RigidSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(∃ o : LinearOrder (ℝ × Set.Ico (0 : ℝ) 1), @OrderTopology (ℝ × Set.Ico (0 : ℝ) 1) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.CountableDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) := ⟨factFH22RXAPKJKY, factIAX3V7JTXPKZ, Shared01.factFHN3CDRPTJZK, fact7FOV4PJYZL7B, factBGKY2OKMR7JL, Shared01.fact6237Z7RIMEI4, Shared01.factMFI7EYF5QNHL, Shared01.fact3PVJUQYFOYMV, Shared01.factJNKXW2JR2CG2, Shared01.fact5DSY75OGUMQI, Shared01.fact2UYMN22H6UAM, Shared01.factM5KXAVTS3CTT, Shared01.factFRJUPCPJ5W6H, factXLT5J63K2MOJ, factJMAHWEMOS3ET, Shared01.fact7ANHAKZLXEJW, Shared01.factUZHZXO3WGRBC, Shared01.factEWZBWKZMF7NO, Shared01.factLG6D4WBLN4CU, Shared01.fact5P44BXJPEVQJ, factEHLQ5IEGR2SD, factIMOC2TQFDU2U, Shared01.factKUSPXSQTAEJK, factKSO3GTPWI5GR, Shared01.fact3LBUU4SROAPM, factCAB65W6AZPKS, Shared01.factSRR2KQOLVLCB, Shared01.factPJGEVU5VN2KM, Shared01.factY7CCF2MTD7L3, Shared01.factM5XKUJ2DG2XM, Shared01.factRHIYTDK3RCDQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (ℝ × Set.Ico (0 : ℝ) 1) = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  Core.mk_realises 1879252999 (dec_true factFH22RXAPKJKY) (dec_true factIAX3V7JTXPKZ) (dec_true Shared01.factFHN3CDRPTJZK) (dec_false fact7FOV4PJYZL7B) (dec_false factBGKY2OKMR7JL) (dec_false Shared01.fact6237Z7RIMEI4) (dec_false Shared01.factMFI7EYF5QNHL) (dec_false Shared01.fact3PVJUQYFOYMV) (dec_false Shared01.factJNKXW2JR2CG2) (dec_false Shared01.fact5DSY75OGUMQI) (dec_false Shared01.fact2UYMN22H6UAM) (dec_false Shared01.factM5KXAVTS3CTT) (dec_false Shared01.factFRJUPCPJ5W6H) (dec_true factXLT5J63K2MOJ) (dec_false factJMAHWEMOS3ET) (dec_false Shared01.fact7ANHAKZLXEJW) (dec_true Shared01.factUZHZXO3WGRBC) (dec_true Shared01.factEWZBWKZMF7NO) (dec_false Shared01.factLG6D4WBLN4CU) (dec_false Shared01.fact5P44BXJPEVQJ) (dec_false factEHLQ5IEGR2SD) (dec_false factIMOC2TQFDU2U) (dec_false Shared01.factKUSPXSQTAEJK) (dec_false factKSO3GTPWI5GR) (dec_false Shared01.fact3LBUU4SROAPM) (dec_false factCAB65W6AZPKS) (dec_false Shared01.factSRR2KQOLVLCB) (dec_false Shared01.factPJGEVU5VN2KM) (dec_true Shared01.factY7CCF2MTD7L3) (dec_true Shared01.factM5XKUJ2DG2XM) (dec_true Shared01.factRHIYTDK3RCDQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879252999 : Nat).testBit i.val) :=
  ⟨(ℝ × Set.Ico (0 : ℝ) 1), inferInstance, ⟨Shared01.factAPXYBEMWEO22, Shared01.factSIUNK5DWW35B⟩, realises76⟩
-- 0010000000000001110100001000111: sum(one-point-space, rigid-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.RigidSquare)), @OrderTopology ((Unit) ⊕ (TopologyByExample.RigidSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.RigidSquare)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.RigidSquare))) := ⟨factHS3KHCXJH75O, factGOZES3BCWPIM, factVLZZPGQHRETK, factAB4HYAQ42WKH, factQLKIXBADVNVZ, fact4HNCCJDC4NI2, factN27RZ2WNYPW3, factLZKOLXAZFKXK, factTN5T67Y7UYWC, factN3T3KGDXROTX, factXGH54W2VKI3F, factQZOCSIXXUEOL, factSKCMYA2L37V3, factBRYKQPHLE7HS, factVM32LGXBKDZY, factUBNHQBVP74QY, factIZL2VXQSXFLR, factIOU55RL6ZFUG, fact25PKCDV2TK2U, factMODM44WTMSMG, fact7S4SLB5QDEFV, factYM72C36VXANK, factKAT3TTAP7HQU, factM3YBGEJBQNJD, factTBLQPMYJSEVQ, factJQII7JSEDYQA, factR545R4EPIBMG, factLUG25O5ZHVB5, factPCJQK7SSD7VX, factJRLK6EOXETNM, factM53SVWJVKJDJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidSquare)) = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  Core.mk_realises 1896579076 (dec_false factHS3KHCXJH75O) (dec_false factGOZES3BCWPIM) (dec_true factVLZZPGQHRETK) (dec_false factAB4HYAQ42WKH) (dec_false factQLKIXBADVNVZ) (dec_false fact4HNCCJDC4NI2) (dec_false factN27RZ2WNYPW3) (dec_false factLZKOLXAZFKXK) (dec_false factTN5T67Y7UYWC) (dec_false factN3T3KGDXROTX) (dec_false factXGH54W2VKI3F) (dec_false factQZOCSIXXUEOL) (dec_false factSKCMYA2L37V3) (dec_false factBRYKQPHLE7HS) (dec_false factVM32LGXBKDZY) (dec_true factUBNHQBVP74QY) (dec_true factIZL2VXQSXFLR) (dec_true factIOU55RL6ZFUG) (dec_false fact25PKCDV2TK2U) (dec_true factMODM44WTMSMG) (dec_false fact7S4SLB5QDEFV) (dec_false factYM72C36VXANK) (dec_false factKAT3TTAP7HQU) (dec_false factM3YBGEJBQNJD) (dec_true factTBLQPMYJSEVQ) (dec_false factJQII7JSEDYQA) (dec_false factR545R4EPIBMG) (dec_false factLUG25O5ZHVB5) (dec_true factPCJQK7SSD7VX) (dec_true factJRLK6EOXETNM) (dec_true factM53SVWJVKJDJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1896579076 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidSquare)), inferInstance, ⟨factFMMV34HRUJAA, factHJBIK2NIDDGM⟩, realises101⟩
-- 0010000000001000110100001001111: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyConnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallyDisconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TotallySeparatedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(ZeroDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(ContractibleSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (LocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (SigmaCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HasIsolatedPoint ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(∃ o : LinearOrder ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), @OrderTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.DimAtMostOneSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) := ⟨factG33ZMH6VT5B5, factGAFBH6HDCEYU, factDISASBMJVUU5, factOUBJSBAOFNG6, factXYWQUGB7KENJ, factUMFMIOBKLFC4, factSI2VGXYP346Z, factZRBOYAOQGPFB, factIY6YO6LBNXLB, factYXEFRRM4DD7Z, factHCB3LSXUGJZT, factI3KPYZ7EAAYP, factNKMTAHBEFDNC, factYZTETOONBRX4, factFG5P3AMYXZHH, fact2KC4VX47WJNS, factNSI3FVTBNRFR, factDVK6N7FFNG6V, factXWDY4F3S4JHU, factPO6QMTAGLTRR, factUY3A7A6DKYRJ, factQJLIOGCZCLF4, fact2GZKOG57PSLX, factOPB42LKANLV5, factCH4MBWTNOEA6, fact4ROPKIM33GA6, factG4XFSXFTZ4C7, factZ3WVDWCAKXXD, factFNIBX5PRKK4D, factHEUQMBHQTPQV, factZJDZXNBDJPMH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  Core.mk_realises 2030768132 (dec_false factG33ZMH6VT5B5) (dec_false factGAFBH6HDCEYU) (dec_true factDISASBMJVUU5) (dec_false factOUBJSBAOFNG6) (dec_false factXYWQUGB7KENJ) (dec_false factUMFMIOBKLFC4) (dec_false factSI2VGXYP346Z) (dec_false factZRBOYAOQGPFB) (dec_false factIY6YO6LBNXLB) (dec_false factYXEFRRM4DD7Z) (dec_false factHCB3LSXUGJZT) (dec_false factI3KPYZ7EAAYP) (dec_true factNKMTAHBEFDNC) (dec_false factYZTETOONBRX4) (dec_false factFG5P3AMYXZHH) (dec_false fact2KC4VX47WJNS) (dec_true factNSI3FVTBNRFR) (dec_true factDVK6N7FFNG6V) (dec_false factXWDY4F3S4JHU) (dec_true factPO6QMTAGLTRR) (dec_false factUY3A7A6DKYRJ) (dec_false factQJLIOGCZCLF4) (dec_false fact2GZKOG57PSLX) (dec_false factOPB42LKANLV5) (dec_true factCH4MBWTNOEA6) (dec_false fact4ROPKIM33GA6) (dec_false factG4XFSXFTZ4C7) (dec_true factZ3WVDWCAKXXD) (dec_true factFNIBX5PRKK4D) (dec_true factHEUQMBHQTPQV) (dec_true factZJDZXNBDJPMH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030768132 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, ⟨fact5MLM6FGPFWUQ, factGOAN2ZBKRMGQ⟩, realises156⟩
-- 0010000000001001110100001001111: sum(rigid-dendrite, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (LocallyConnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(ContractibleSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (LocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (SigmaCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.RigidDendrite) ⊕ (Unit)), @OrderTopology ((TopologyByExample.RigidDendrite) ⊕ (Unit)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.RigidDendrite) ⊕ (Unit)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.RigidDendrite) ⊕ (Unit))) := ⟨factD64SCZHJ7GHR, factJ72HCJ3WCDDW, fact5GF5MJ5A2MJM, factHHBZP2FGJ42H, factNZWOH3USBAOG, factHIRSLNYIZAJM, factX7XMR42JPQQG, factDHALW2L3IDPI, factR4NMF7TT76MS, factIVXALTNMEKKG, factH76GS5PVW6OW, fact3H4JDUHPSUOC, factO7RMKIZMZILC, factMC3PG6DYLIDY, factZHA6WDVFQS6R, factAYIL45KRBDNN, factHBZPUJ2KVILD, factCTIEQTAJ3XQE, factTC4BSTAK4YEV, factVKEIEYUX3HHH, factRYHXFWL7BX5Z, factRGPXKMXXIOBV, factXDYRFPGQEGNR, factZCAXNOEZ3MYY, factK3LOZL7KFHKR, factXI3NWFFURTJL, factEAQGDVPD2XIX, factPYM4BHZ72PEB, factLJCWEG4E5KIY, factIPZL47IPFF6O, factURYKB6IC3WOB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (Unit)) = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  Core.mk_realises 2030800900 (dec_false factD64SCZHJ7GHR) (dec_false factJ72HCJ3WCDDW) (dec_true fact5GF5MJ5A2MJM) (dec_false factHHBZP2FGJ42H) (dec_false factNZWOH3USBAOG) (dec_false factHIRSLNYIZAJM) (dec_false factX7XMR42JPQQG) (dec_false factDHALW2L3IDPI) (dec_false factR4NMF7TT76MS) (dec_false factIVXALTNMEKKG) (dec_false factH76GS5PVW6OW) (dec_false fact3H4JDUHPSUOC) (dec_true factO7RMKIZMZILC) (dec_false factMC3PG6DYLIDY) (dec_false factZHA6WDVFQS6R) (dec_true factAYIL45KRBDNN) (dec_true factHBZPUJ2KVILD) (dec_true factCTIEQTAJ3XQE) (dec_false factTC4BSTAK4YEV) (dec_true factVKEIEYUX3HHH) (dec_false factRYHXFWL7BX5Z) (dec_false factRGPXKMXXIOBV) (dec_false factXDYRFPGQEGNR) (dec_false factZCAXNOEZ3MYY) (dec_true factK3LOZL7KFHKR) (dec_false factXI3NWFFURTJL) (dec_false factEAQGDVPD2XIX) (dec_true factPYM4BHZ72PEB) (dec_true factLJCWEG4E5KIY) (dec_true factIPZL47IPFF6O) (dec_true factURYKB6IC3WOB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2030800900 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (Unit)), inferInstance, ⟨fact7XGXQNKRQSCR, fact4Z6DVIK3CV3R⟩, realises157⟩
-- 0000000000001000000000100111111: sum(baire-space, four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HasCountableDispersionSet ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(ContractibleSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (∃ o : LinearOrder ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) := ⟨factXGCRHUCXXG33, factMEWCIUETADTQ, factGORX5ZFTWZD2, factGK6YBUJIEQ5S, factJ7W7V25DR53S, factCYQ2V2SKQTTH, fact42DPJ6R6CW3Q, factM62DSG5NEIS4, factRRYJWBI6DAK7, factRRSKDN2BBHQQ, factR6EUFHJVXVSM, factZI5VLGFVC2PU, factFZFNF4XB5UHX, factSIMN3JA7ZFV6, factG2HVVUYB3ROA, factLLDGRSJIX57Q, fact5IFFONT7B3W2, factS3AIZMUUMANY, fact36XN7JGTDQPT, factXEYYIMRYDV7B, factTVFLFDUHKAD4, fact45DQ6BR6UJ3R, factKMUA2VKQQUHM, factKGE7ESAQSP3G, factGG5XJT7KMV57, factEP5C6EENMI5K, factVSKTOX4ZTFY2, factZAASKLH2XO62, factXYSK3DQPBJQQ, factE4GJCD72HUQX, factO3KZSQLBZT64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  Core.mk_realises 2118127616 (dec_false factXGCRHUCXXG33) (dec_false factMEWCIUETADTQ) (dec_false factGORX5ZFTWZD2) (dec_false factGK6YBUJIEQ5S) (dec_false factJ7W7V25DR53S) (dec_false factCYQ2V2SKQTTH) (dec_false fact42DPJ6R6CW3Q) (dec_false factM62DSG5NEIS4) (dec_false factRRYJWBI6DAK7) (dec_false factRRSKDN2BBHQQ) (dec_false factR6EUFHJVXVSM) (dec_false factZI5VLGFVC2PU) (dec_true factFZFNF4XB5UHX) (dec_false factSIMN3JA7ZFV6) (dec_false factG2HVVUYB3ROA) (dec_false factLLDGRSJIX57Q) (dec_false fact5IFFONT7B3W2) (dec_false factS3AIZMUUMANY) (dec_false fact36XN7JGTDQPT) (dec_false factXEYYIMRYDV7B) (dec_false factTVFLFDUHKAD4) (dec_false fact45DQ6BR6UJ3R) (dec_true factKMUA2VKQQUHM) (dec_false factKGE7ESAQSP3G) (dec_false factGG5XJT7KMV57) (dec_true factEP5C6EENMI5K) (dec_true factVSKTOX4ZTFY2) (dec_true factZAASKLH2XO62) (dec_true factXYSK3DQPBJQQ) (dec_true factE4GJCD72HUQX) (dec_true factO3KZSQLBZT64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2118127616 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨factDQBPICINCH6Y, factC4H426BMACZI⟩, realises176⟩
-- 0000011110011000001011110111111: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness186 : (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ))) ∧ (¬(LocallyConnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ℕ))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ)) ∧ (TotallyDisconnectedSpace (ℕ → ℕ)) ∧ (TotallySeparatedSpace (ℕ → ℕ)) ∧ (ZeroDimensionalSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ℕ))) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (TopologyByExample.PunctiformSpace (ℕ → ℕ)) ∧ (TopologyByExample.HasCountableDispersionSet (ℕ → ℕ)) ∧ (¬(ContractibleSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ℕ))) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(LocallyCompactSpace (ℕ → ℕ))) ∧ (¬(SigmaCompactSpace (ℕ → ℕ))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (∃ o : LinearOrder (ℕ → ℕ), @OrderTopology (ℕ → ℕ) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (ℕ → ℕ)) ∧ (TopologyByExample.DimAtMostOneSpace (ℕ → ℕ)) ∧ (TopologyByExample.FiniteDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDimensionalSpace (ℕ → ℕ)) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℕ)) := ⟨Shared01.factCSCEZPFMP6G3, Shared01.factOTZK2M43WBOQ, Shared01.factVKESGRVJNIVL, Shared01.factZ3XXR5DHP7OX, Shared01.factGLFXXHNCGOFN, Shared01.factNP27VFGVYMOH, Shared01.factV7XBV4C2KWCK, Shared01.factJBM57BVFZCP3, Shared01.factTIHFQXKXT73R, Shared01.fact2ONFMS7XFVY7, Shared01.factGSPCVKOYXBRA, Shared01.factEMKLXKW74JXR, Shared01.factRX3P67KREOVR, Shared01.factDUINIUEK3D2S, Shared01.factOSOOI27CLHLC, Shared01.factBA33FGCTH5EN, Shared01.factHT7FBYJWUBAC, Shared01.factBM7UF4J5AFFP, Shared01.factGDJQ7ZHE2WSR, Shared01.factA4WH2RFKMWJX, factSPOOHTDKURAY, fact6QLTETACSYGQ, factRHPS45AXKOVD, factSKJD3FISHEVW, Shared01.fact7AMDM4YOZFDW, factZCGJ5KHQKX53, factI6J5PHW6NQ4D, Shared01.fact37ECF7CLB6QH, Shared01.factFQWOGDOBUFFM, Shared01.factIVZVLOMIR6MT, Shared01.factODQBWEYKKRH5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises186 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  Core.mk_realises 2129926624 (dec_false Shared01.factCSCEZPFMP6G3) (dec_false Shared01.factOTZK2M43WBOQ) (dec_false Shared01.factVKESGRVJNIVL) (dec_false Shared01.factZ3XXR5DHP7OX) (dec_false Shared01.factGLFXXHNCGOFN) (dec_true Shared01.factNP27VFGVYMOH) (dec_true Shared01.factV7XBV4C2KWCK) (dec_true Shared01.factJBM57BVFZCP3) (dec_true Shared01.factTIHFQXKXT73R) (dec_false Shared01.fact2ONFMS7XFVY7) (dec_false Shared01.factGSPCVKOYXBRA) (dec_true Shared01.factEMKLXKW74JXR) (dec_true Shared01.factRX3P67KREOVR) (dec_false Shared01.factDUINIUEK3D2S) (dec_false Shared01.factOSOOI27CLHLC) (dec_false Shared01.factBA33FGCTH5EN) (dec_false Shared01.factHT7FBYJWUBAC) (dec_false Shared01.factBM7UF4J5AFFP) (dec_true Shared01.factGDJQ7ZHE2WSR) (dec_false Shared01.factA4WH2RFKMWJX) (dec_true factSPOOHTDKURAY) (dec_true fact6QLTETACSYGQ) (dec_true factRHPS45AXKOVD) (dec_true factSKJD3FISHEVW) (dec_false Shared01.fact7AMDM4YOZFDW) (dec_true factZCGJ5KHQKX53) (dec_true factI6J5PHW6NQ4D) (dec_true Shared01.fact37ECF7CLB6QH) (dec_true Shared01.factFQWOGDOBUFFM) (dec_true Shared01.factIVZVLOMIR6MT) (dec_true Shared01.factODQBWEYKKRH5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow186 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2129926624 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, ⟨Shared01.factBBYOC3E5WOK3, Shared01.factS3AVZIU5ZFIB⟩, realises186⟩
-- 1111111111111111110111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (PreconnectedSpace Unit) ∧ (TopologyByExample.PathPreconnectedSpace Unit) ∧ (LocallyConnectedSpace Unit) ∧ (TopologyByExample.BiconnectedSpace Unit) ∧ (TopologyByExample.HasDispersionPoint Unit) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Unit) ∧ (TotallyDisconnectedSpace Unit) ∧ (TotallySeparatedSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (DiscreteTopology Unit) ∧ (TopologyByExample.PunctiformSpace Unit) ∧ (TopologyByExample.HasCountableDispersionSet Unit) ∧ (ContractibleSpace Unit) ∧ (TopologyByExample.FixedPointProperty Unit) ∧ (CompactSpace Unit) ∧ (LocallyCompactSpace Unit) ∧ (SigmaCompactSpace Unit) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace Unit)) ∧ (TopologyByExample.HasIsolatedPoint Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (TopologyByExample.RigidSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine Unit) ∧ (TopologyByExample.DimAtMostOneSpace Unit) ∧ (TopologyByExample.FiniteDimensionalSpace Unit) ∧ (TopologyByExample.CountableDimensionalSpace Unit) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Unit) := ⟨factCBPUPQBNNFUG, factW5ZK6KKSPG67, factZQSFFM3NNBZF, fact5UZTWVOYYEPI, factV72QSFAMIOEP, fact3V76QXDFSYU7, fact6RO6MRN2JPXT, factUR6H37Z3Z72L, factNS6U67MGVQNJ, factY77Z3LVGWNOF, fact56263QZYBQ4A, factG36JZNA7RK5Y, factW5C6AGMQFP6V, factUYRWBBDOXHQU, factYRVPQ3QFTO2H, factUWJ5QALIGAHT, factPLUE6QZGIF57, factOWEHMMPA37ID, factS5CIHGBI63UB, fact5DGSR5KVH76M, factWHTWB7WWYXVA, factI2I5MRTH6M7O, factMX2RCWVFLGQL, factGEORFBCAEQOG, factXADWT2GUID4E, factIGEERP7P46NC, factCQRCTFN4WQS2, factT4ZJQN437INL, factUTGELA6WK3LE, factXBB3FB6T4XVQ, factP4XW25DR3NVD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow (Unit) = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  Core.mk_realises 2147221503 (dec_true factCBPUPQBNNFUG) (dec_true factW5ZK6KKSPG67) (dec_true factZQSFFM3NNBZF) (dec_true fact5UZTWVOYYEPI) (dec_true factV72QSFAMIOEP) (dec_true fact3V76QXDFSYU7) (dec_true fact6RO6MRN2JPXT) (dec_true factUR6H37Z3Z72L) (dec_true factNS6U67MGVQNJ) (dec_true factY77Z3LVGWNOF) (dec_true fact56263QZYBQ4A) (dec_true factG36JZNA7RK5Y) (dec_true factW5C6AGMQFP6V) (dec_true factUYRWBBDOXHQU) (dec_true factYRVPQ3QFTO2H) (dec_true factUWJ5QALIGAHT) (dec_true factPLUE6QZGIF57) (dec_true factOWEHMMPA37ID) (dec_false factS5CIHGBI63UB) (dec_true fact5DGSR5KVH76M) (dec_true factWHTWB7WWYXVA) (dec_true factI2I5MRTH6M7O) (dec_true factMX2RCWVFLGQL) (dec_true factGEORFBCAEQOG) (dec_true factXADWT2GUID4E) (dec_true factIGEERP7P46NC) (dec_true factCQRCTFN4WQS2) (dec_true factT4ZJQN437INL) (dec_true factUTGELA6WK3LE) (dec_true factXBB3FB6T4XVQ) (dec_true factP4XW25DR3NVD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2147221503 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨factCO53UPNO2S7E, factOJZBE3JPJAET⟩, realises190⟩
-- 0000010000001000000000000001111: sum(arcless-hereditarily-decomposable-continuum, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ))) := ⟨factOUTFWCWMTVW4, factWOL6Q7DXOEEO, fact7IKZWDUL45NY, factUEBDNCNKBLCV, factSRCBESVA5OSW, factO7TAIFTV6HZF, factG7OKMTUBWME2, fact44UFVLH3TK2B, factTSWMBUNEWYAC, factWLZGU7GNOW32, factEV5G7KTG5R4D, fact4P4MYILXIECF, factFZAJ2CVZ5RC4, factTP2D6TNGBR7E, factNRCDPXUANRKX, factW56MJ4QWVTYX, factGVCZ3OSPLELJ, factC4QG25FCSVFQ, factLJQAZGQHYMGU, factRJOPXWJK55SR, fact2JPAQU5SF4GV, factZQJQLPPIFTVS, factLSLUCJBXTWWF, factVGEV65YXAZFR, factUBVCP5FFYB33, factJBVRAN6FZEQS, factA4X7GB2URZ4A, fact25BNLG4A4QKT, fact5EGTGRPCUEX2, factDHSREKBAKEM7, fact4CR7IU3R6KRT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)) = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  Core.mk_realises 2013270048 (dec_false factOUTFWCWMTVW4) (dec_false factWOL6Q7DXOEEO) (dec_false fact7IKZWDUL45NY) (dec_false factUEBDNCNKBLCV) (dec_false factSRCBESVA5OSW) (dec_true factO7TAIFTV6HZF) (dec_false factG7OKMTUBWME2) (dec_false fact44UFVLH3TK2B) (dec_false factTSWMBUNEWYAC) (dec_false factWLZGU7GNOW32) (dec_false factEV5G7KTG5R4D) (dec_false fact4P4MYILXIECF) (dec_true factFZAJ2CVZ5RC4) (dec_false factTP2D6TNGBR7E) (dec_false factNRCDPXUANRKX) (dec_false factW56MJ4QWVTYX) (dec_false factGVCZ3OSPLELJ) (dec_false factC4QG25FCSVFQ) (dec_false factLJQAZGQHYMGU) (dec_false factRJOPXWJK55SR) (dec_false fact2JPAQU5SF4GV) (dec_false factZQJQLPPIFTVS) (dec_false factLSLUCJBXTWWF) (dec_false factVGEV65YXAZFR) (dec_false factUBVCP5FFYB33) (dec_false factJBVRAN6FZEQS) (dec_false factA4X7GB2URZ4A) (dec_true fact25BNLG4A4QKT) (dec_true fact5EGTGRPCUEX2) (dec_true factDHSREKBAKEM7) (dec_true fact4CR7IU3R6KRT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013270048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → ℕ)), inferInstance, ⟨factK75UI2RGTYTX, factGEVY5GXA57UX⟩, realises193⟩
-- 0000010000000001110000000000000: sum(arcless-hereditarily-decomposable-continuum, countable-power-pseudo-arc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness197 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)))) := ⟨factCH5NCQ2EEO27, factIN4N5JB5GMUQ, Shared01.factBVUJUCJXSSOE, factLTFNQQM6UA4R, factW2PZZI3ZANA7, Shared01.factOHI4BGY4XL5W, Shared01.factDFXPE4AGQNGW, Shared01.factEJA7KSAPQEBD, Shared01.fact5A2Z5BFR7IS2, Shared01.factMIH4CIYB3MGX, Shared01.factAEQDNVN7DDT6, Shared01.fact26D7UN6WN3LK, Shared01.fact532PHBPEK4DX, factZ7FV3JUZGSVN, factOLSVZSRNXZR7, factKYQLO3ISFM6N, Shared01.factIWNONRAG2U66, Shared01.factO64TNRVYHEWF, Shared01.factRA2HASKKN6O5, Shared01.factEL4MCK6OJYQP, factYRCDQ4GP5BRN, factNG4RI3VXZRYK, factC5ZUU7YP42BH, factN7G3ABN5CIJ3, Shared01.factQ6IZXP2KBWZG, factAIYVQIRNKXOC, Shared01.factNZAXD64O2M3O, Shared01.factIAXBQOACNC7Y, Shared01.fact7OX3YEC3RTVO, Shared01.factEDGQ5QKPN3FO, Shared01.factUCCM66X5KCIQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises197 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) = (fun i ↦ (229408 : Nat).testBit i.val) :=
  Core.mk_realises 229408 (dec_false factCH5NCQ2EEO27) (dec_false factIN4N5JB5GMUQ) (dec_false Shared01.factBVUJUCJXSSOE) (dec_false factLTFNQQM6UA4R) (dec_false factW2PZZI3ZANA7) (dec_true Shared01.factOHI4BGY4XL5W) (dec_false Shared01.factDFXPE4AGQNGW) (dec_false Shared01.factEJA7KSAPQEBD) (dec_false Shared01.fact5A2Z5BFR7IS2) (dec_false Shared01.factMIH4CIYB3MGX) (dec_false Shared01.factAEQDNVN7DDT6) (dec_false Shared01.fact26D7UN6WN3LK) (dec_false Shared01.fact532PHBPEK4DX) (dec_false factZ7FV3JUZGSVN) (dec_false factOLSVZSRNXZR7) (dec_true factKYQLO3ISFM6N) (dec_true Shared01.factIWNONRAG2U66) (dec_true Shared01.factO64TNRVYHEWF) (dec_false Shared01.factRA2HASKKN6O5) (dec_false Shared01.factEL4MCK6OJYQP) (dec_false factYRCDQ4GP5BRN) (dec_false factNG4RI3VXZRYK) (dec_false factC5ZUU7YP42BH) (dec_false factN7G3ABN5CIJ3) (dec_false Shared01.factQ6IZXP2KBWZG) (dec_false factAIYVQIRNKXOC) (dec_false Shared01.factNZAXD64O2M3O) (dec_false Shared01.factIAXBQOACNC7Y) (dec_false Shared01.fact7OX3YEC3RTVO) (dec_false Shared01.factEDGQ5QKPN3FO) (dec_false Shared01.factUCCM66X5KCIQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (229408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)), inferInstance, ⟨Shared01.factBHFD3GHSRCBB, Shared01.factHUTIVS2SNOZ4⟩, realises197⟩
-- 1001110000011010001000000000111: finite-erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (PreconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.FiniteErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.FiniteErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.FiniteErdosStar.Space, @OrderTopology TopologyByExample.FiniteErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.FiniteErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space)) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.FiniteErdosStar.Space) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space) := ⟨Shared01.factDCXJMQBQF64A, factNICORL4ZFPLJ, Shared01.factW42KB4X7ELN7, Shared01.factCPCYOJ55LJNT, Shared01.fact7CGQGI6HCLZU, Shared01.factX6PWE6IA6AF2, Shared01.factASDU3EXRFYQA, Shared01.fact2SZPQIRKX6WT, Shared01.fact66KNXGPLYJV6, Shared01.factPGTW7FUHVHIN, Shared01.factUHMMPZENPUYV, Shared01.factXH76HORJJVBB, Shared01.factHZNGNVDXYXCB, factQ2XALECC3NVA, Shared01.factWEQN6UUHX7MR, Shared01.fact5MEEPXJ76MXA, Shared01.factAT243JXJ5H5D, Shared01.factO5NCFLJJIQSD, Shared01.factCWRGVNO6YHIO, Shared01.fact7MEQLDPDK73G, Shared01.factDW456WKYOPP4, factWKQYJN4NMYEL, Shared01.factKOVFESONC5QQ, factXHXOCMNYXV6K, Shared01.factE67OWURPS2DQ, fact7HFLRH6LOIQ5, Shared01.factZW3QYSVWOWAB, Shared01.factTCBHTP2A6ZXP, Shared01.factYDDB7TX3EMPY, Shared01.factRDNBMO6YDZKK, Shared01.factF7ZVWSSOD6A3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow (TopologyByExample.FiniteErdosStar.Space) = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  Core.mk_realises 1879332921 (dec_true Shared01.factDCXJMQBQF64A) (dec_false factNICORL4ZFPLJ) (dec_false Shared01.factW42KB4X7ELN7) (dec_true Shared01.factCPCYOJ55LJNT) (dec_true Shared01.fact7CGQGI6HCLZU) (dec_true Shared01.factX6PWE6IA6AF2) (dec_false Shared01.factASDU3EXRFYQA) (dec_false Shared01.fact2SZPQIRKX6WT) (dec_false Shared01.fact66KNXGPLYJV6) (dec_false Shared01.factPGTW7FUHVHIN) (dec_false Shared01.factUHMMPZENPUYV) (dec_true Shared01.factXH76HORJJVBB) (dec_true Shared01.factHZNGNVDXYXCB) (dec_false factQ2XALECC3NVA) (dec_true Shared01.factWEQN6UUHX7MR) (dec_false Shared01.fact5MEEPXJ76MXA) (dec_false Shared01.factAT243JXJ5H5D) (dec_false Shared01.factO5NCFLJJIQSD) (dec_true Shared01.factCWRGVNO6YHIO) (dec_false Shared01.fact7MEQLDPDK73G) (dec_false Shared01.factDW456WKYOPP4) (dec_false factWKQYJN4NMYEL) (dec_false Shared01.factKOVFESONC5QQ) (dec_false factXHXOCMNYXV6K) (dec_false Shared01.factE67OWURPS2DQ) (dec_false fact7HFLRH6LOIQ5) (dec_false Shared01.factZW3QYSVWOWAB) (dec_false Shared01.factTCBHTP2A6ZXP) (dec_true Shared01.factYDDB7TX3EMPY) (dec_true Shared01.factRDNBMO6YDZKK) (dec_true Shared01.factF7ZVWSSOD6A3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879332921 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteErdosStar.Space), inferInstance, ⟨Shared01.factNVS6DRUNDKVS, Shared01.factU5X243DMUWUE⟩, realises236⟩
-- 0000000000000000001011010000000: countable-power(four-real-lines)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (¬(PreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyConnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.BiconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasDispersionPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallyDisconnectedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TotallySeparatedSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ZeroDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(DiscreteTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.PunctiformSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(ContractibleSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FixedPointProperty (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(CompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(LocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(SigmaCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ)))) ∧ (¬(TopologyByExample.RigidSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(∃ o : LinearOrder (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), @OrderTopology (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))))) := ⟨factAKJQENF372RF, factCYE2AQ2CVHBZ, factV5UGEVQKLMVI, factHMHANJC7GL7B, factJA6HI4ESLMHM, factW5Z2CQISRZAM, factHEYEDK2HI7CU, factMEMII6YLMOF5, factGS5XPSC3QY6A, factTWTPLM4NMS5R, fact6O5T3X6TYAAR, factKATVNJETRMKC, factLESGZSDTZHMQ, factXPMCHY3DU2IV, factPUBPCRJ4IYOK, factUOYVRLM3COE6, factYZTUY5ZOMVGF, factZE3TFZLVIZGW, factWZQD2W46HHGK, factKYHMGCNW7PQU, factZLCKCSNPV5QC, factOEX4LCDBYQHF, factPAX7VB3O5TNV, factP7Z5IOQXNIAO, factTBCH6LEY7X74, factOGGC42Y74M2I, factXPZX4WKYBOG3, factMUI4SWMQEKFG, factVZDAB6YY5GM3, fact3M5IQSI4H4LF, fact2FPDR3KTZD77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow (ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))) = (fun i ↦ (11796480 : Nat).testBit i.val) :=
  Core.mk_realises 11796480 (dec_false factAKJQENF372RF) (dec_false factCYE2AQ2CVHBZ) (dec_false factV5UGEVQKLMVI) (dec_false factHMHANJC7GL7B) (dec_false factJA6HI4ESLMHM) (dec_false factW5Z2CQISRZAM) (dec_false factHEYEDK2HI7CU) (dec_false factMEMII6YLMOF5) (dec_false factGS5XPSC3QY6A) (dec_false factTWTPLM4NMS5R) (dec_false fact6O5T3X6TYAAR) (dec_false factKATVNJETRMKC) (dec_false factLESGZSDTZHMQ) (dec_false factXPMCHY3DU2IV) (dec_false factPUBPCRJ4IYOK) (dec_false factUOYVRLM3COE6) (dec_false factYZTUY5ZOMVGF) (dec_false factZE3TFZLVIZGW) (dec_true factWZQD2W46HHGK) (dec_false factKYHMGCNW7PQU) (dec_true factZLCKCSNPV5QC) (dec_true factOEX4LCDBYQHF) (dec_false factPAX7VB3O5TNV) (dec_true factP7Z5IOQXNIAO) (dec_false factTBCH6LEY7X74) (dec_false factOGGC42Y74M2I) (dec_false factXPZX4WKYBOG3) (dec_false factMUI4SWMQEKFG) (dec_false factVZDAB6YY5GM3) (dec_false fact3M5IQSI4H4LF) (dec_false fact2FPDR3KTZD77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11796480 : Nat).testBit i.val) :=
  ⟨(ℕ → ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))), inferInstance, ⟨factEM6GTCQT43C7, factC4HRGVPAXQ4O⟩, realises238⟩
-- 0000000000001000000000000000111: sum(circle, finite-erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallyDisconnectedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (¬(ContractibleSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(CompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)), @OrderTopology ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)))) ∧ (TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space))) := ⟨factNJXRQTYEMV35, fact7EWURJJ3YGXP, factYLS22IBIWSKA, factTLPYYXQZRQKG, factPEZ3NG3MBJNH, factP7RO5TW4BDHM, factWOOYYHAQZVNV, factIANB4EYYOJXA, fact66LNM5VM4GWF, factVNUA4EPRM4UG, fact4YN66BIZTXAR, fact7Q7G4M4H4FRB, factBHY7JPB3GVWF, factO4QJ75HTOIVP, factHCWRZ6TNP5GH, factLHMHVL6O7SGR, factRVVTKM4QRXFQ, factWUA435W4QW67, factCEB6GTNTGOSY, factEUQ5VTQRV272, factMI7765SCFQ62, factURAHT2RT543R, factPZLONWI2VJP4, factQW2CNZO3ND2X, factMZGI4CXLB7A5, factYRL4D35SUQDT, fact2ADAABBCNV2Y, factPBDKM23OJU4P, factA6CJYMRHUNWX, fact2IYSAONHJKQ5, factRK3VBAGXXBEO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)) = (fun i ↦ (1879052288 : Nat).testBit i.val) :=
  Core.mk_realises 1879052288 (dec_false factNJXRQTYEMV35) (dec_false fact7EWURJJ3YGXP) (dec_false factYLS22IBIWSKA) (dec_false factTLPYYXQZRQKG) (dec_false factPEZ3NG3MBJNH) (dec_false factP7RO5TW4BDHM) (dec_false factWOOYYHAQZVNV) (dec_false factIANB4EYYOJXA) (dec_false fact66LNM5VM4GWF) (dec_false factVNUA4EPRM4UG) (dec_false fact4YN66BIZTXAR) (dec_false fact7Q7G4M4H4FRB) (dec_true factBHY7JPB3GVWF) (dec_false factO4QJ75HTOIVP) (dec_false factHCWRZ6TNP5GH) (dec_false factLHMHVL6O7SGR) (dec_false factRVVTKM4QRXFQ) (dec_false factWUA435W4QW67) (dec_false factCEB6GTNTGOSY) (dec_false factEUQ5VTQRV272) (dec_false factMI7765SCFQ62) (dec_false factURAHT2RT543R) (dec_false factPZLONWI2VJP4) (dec_false factQW2CNZO3ND2X) (dec_false factMZGI4CXLB7A5) (dec_false factYRL4D35SUQDT) (dec_false fact2ADAABBCNV2Y) (dec_false factPBDKM23OJU4P) (dec_true factA6CJYMRHUNWX) (dec_true fact2IYSAONHJKQ5) (dec_true factRK3VBAGXXBEO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1879052288 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.FiniteErdosStar.Space)), inferInstance, ⟨factVFVKEAQXQ55K, factJ54M4WLMG4OP⟩, realises243⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
