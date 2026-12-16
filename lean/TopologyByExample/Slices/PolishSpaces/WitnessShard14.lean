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
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWSums
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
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
import TopologyByExample.Theorems.EuclideanCharts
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
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic3
import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.Refinements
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev spKJJPNH2MK2HQ := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)
private noncomputable abbrev spYK6B3WSTVSZZ := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev spE7TNPIAH4NBH := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)
private noncomputable abbrev spQ4QBMCMJL6FL := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)
private noncomputable abbrev spIBNUMLD2ATPX := ((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev spP4VLBTDQSVPH := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)
private noncomputable abbrev spJMX6C2FKME5H := (TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)
private noncomputable abbrev spESMLXNY24S4X := (TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)
private noncomputable abbrev spKQGDTT45GFDB := (TopologyByExample.DisjointCubes) ⊕ (Bool)
private noncomputable abbrev spSUWBKVPVGM52 := (TopologyByExample.CombSpace) ⊕ (ℕ)
private theorem factKFNN6LRBN423 : PreconnectedSpace (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSJLG26TS5YOE Shared01.fact2B2YZ4FBU24H (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factE5J7LTOBBGG3 : TopologyByExample.PathPreconnectedSpace (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factT7BX5CTGDLA4 Shared01.factZBN6AVXZRLEP (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAMBQH76BDV23 : Nonempty (ℕ → unitInterval) := by
  have h7 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHVMGW7HRRZW2 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h9 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBAT5KXUJWGJF : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := by
  have h8 : Nonempty (ℕ → unitInterval) := conditionAMBQH76BDV23
  let : Nonempty (ℕ → unitInterval) := h8
  have h10 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  let : Nonempty TopologyByExample.RationalTangentDisc := h10
  have h6 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := inferInstance
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTK2L2AVUCAAR : Nonempty TopologyByExample.CombSpace := by
  have h12 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h12
private theorem factAUQHNI24KTRL : ¬(LocallyConnectedSpace (spKJJPNH2MK2HQ)) :=
  have _h11 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h13 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDZ6VV4LZVOMY («conditional_rule.product-locally-connected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact5RJRWTHUTMPZ : ¬(TopologyByExample.BiconnectedSpace (spKJJPNH2MK2HQ)) :=
  have _h16 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h17 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.factBWUKENG2DZLC («conditional_rule.product-biconnected-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact7F2OXVDGH3GA : ¬(TopologyByExample.HasDispersionPoint (spKJJPNH2MK2HQ)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factT5W5P7WMRTIE («conditional_rule.product-has-dispersion-point-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factUZUGZOKI7OJS : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spKJJPNH2MK2HQ)) :=
  have _h22 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h23 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4DEJJBYF3GYA («conditional_rule.product-totally-path-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factRXFL6LEJHFBK : ¬(TotallyDisconnectedSpace (spKJJPNH2MK2HQ)) :=
  have _h26 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h27 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZ5UWYR3SIGEA («conditional_rule.product-totally-disconnected» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factJNNEYY2CKTZW : ¬(TotallySeparatedSpace (spKJJPNH2MK2HQ)) :=
  have _h30 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h31 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4UW7C6AQJIKL («conditional_rule.product-totally-separated» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factPLY6N46EIUF2 : ¬(ZeroDimensionalSpace (spKJJPNH2MK2HQ)) :=
  have _h34 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h35 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQS6AUBSVE5MO («conditional_rule.product-zero-dimensional» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact5CUI36F3JUTJ : ¬(TopologyByExample.ScatteredSpace (spKJJPNH2MK2HQ)) :=
  have _h38 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h39 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUXBKG6CXA2ZR («conditional_rule.product-scattered» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factPFYIQYNXKWMI : ¬(DiscreteTopology (spKJJPNH2MK2HQ)) :=
  have _h42 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicFMFBO3QBI4TO _ _ Shared01.factKOYWHMN6GSDX («conditional_rule.product-discrete-first-factor» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factN25DCYBHR5GG : ¬(TopologyByExample.PunctiformSpace (spKJJPNH2MK2HQ)) :=
  have _h45 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h46 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.factEZSX6IJH7QXB («conditional_rule.product-punctiform-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factMGGTLMJFSGRX : ¬(TopologyByExample.HasCountableDispersionSet (spKJJPNH2MK2HQ)) :=
  have _h49 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h50 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSBHXNWAZXRRZ («conditional_rule.product-has-countable-dispersion-set-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factAWXGFRIB2NGM : ContractibleSpace (spKJJPNH2MK2HQ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factILXVSJHL4WWW Shared01.factDYWTJPNPX6NG («conditional_rule.product-contractible» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factZNEV2THCJ77L : ¬(TopologyByExample.FixedPointProperty (spKJJPNH2MK2HQ)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factPBVP5XFRIUH6 («conditional_rule.product-not-fixed-point-property-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factOO3272YRD6YT : ¬(CompactSpace (spKJJPNH2MK2HQ)) :=
  have _h57 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h58 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTMA5YXBVYUJZ («conditional_rule.product-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factHYVYQE4F2DV3 : ¬(LocallyCompactSpace (spKJJPNH2MK2HQ)) :=
  have _h61 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h62 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factEIJ2DJ74UAWH («conditional_rule.product-locally-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact62GISCDS4H2L : SigmaCompactSpace (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact5WNBKGRVZXCZ Shared01.factLKYMJGTJ3BH2 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact5TEJKHGZ5SD2 : ¬(TopologyByExample.NowhereLocallyCompactSpace (spKJJPNH2MK2HQ)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factFVXMEBFS2ICB Shared01.factK2UO2IWZZCW6 («conditional_rule.product-nowhere-locally-compact-clauses» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factTEOOMIEAPS5H : ¬(TopologyByExample.HasIsolatedPoint (spKJJPNH2MK2HQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAASJN4OWOGP5 («conditional_rule.product-has-isolated-point» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact4FBYY7ZKNM4O : ¬(WeaklyLocallyCompactSpace (spKJJPNH2MK2HQ)) :=
  have _h72 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h73 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXVWYKYBW2HVL («conditional_rule.product-weakly-locally-compact» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factWK63A7J6GQFT : ¬(TopologyByExample.HomogeneousSpace (spKJJPNH2MK2HQ)) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact4FBYY7ZKNM4O fact5TEJKHGZ5SD2 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (spKJJPNH2MK2HQ)) (h2 := h2))
private theorem fact5YJP2ORB7GXV : ¬(TopologyByExample.BihomogeneousSpace (spKJJPNH2MK2HQ)) :=
  propLogicHSOW4744KAQM _ _ factWK63A7J6GQFT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spKJJPNH2MK2HQ)))
private theorem factP5UEVKTBBNYJ : SecondCountableTopology (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIYIDMNLJPXLY Shared01.fact6NLSTDJXRVRT (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factXZBZF355TQDS : T2Space (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factSG6OVWARWEIJ Shared01.factJODATFTY4GTQ (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factDOLEKRQMLZB4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKJJPNH2MK2HQ)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ fact62GISCDS4H2L factP5UEVKTBBNYJ factXZBZF355TQDS factHYVYQE4F2DV3 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spKJJPNH2MK2HQ)))
private theorem factZO3MFMNKV5GM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKJJPNH2MK2HQ)) :=
  propLogicHSOW4744KAQM _ _ fact5YJP2ORB7GXV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spKJJPNH2MK2HQ)))
private theorem factT6BVMASH4ST7 : ¬(TopologyByExample.RigidSpace (spKJJPNH2MK2HQ)) :=
  have _h87 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h88 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact2Z52AN6GOSPH («conditional_rule.product-rigid-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factUX2IT3BXZJIC : ¬(∃ o : LinearOrder (spKJJPNH2MK2HQ), @OrderTopology (spKJJPNH2MK2HQ) _ o.toPreorder) :=
  have _h91 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h92 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared01.factQYXZBQYYA5PO Shared01.factJHDUQGS74DS6 («conditional_rule.product-linearly-orderable-compact-factors» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factFVRBSSMDCIIH : ¬(TopologyByExample.EmbeddableInRealLine (spKJJPNH2MK2HQ)) :=
  have _h95 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h96 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factILCBUHKY26W5 Shared01.fact4DEJJBYF3GYA («conditional_rule.product-not-tpd-not-embeddable-in-real-line» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factOJC5KNG763FY : ¬(TopologyByExample.DimAtMostOneSpace (spKJJPNH2MK2HQ)) :=
  have _h99 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h100 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factNW5OFE5Z7ZJJ («conditional_rule.product-dim-at-most-one-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factELVJWMUEVWF4 : ¬(TopologyByExample.FiniteDimensionalSpace (spKJJPNH2MK2HQ)) :=
  have _h103 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h104 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIN2RS5PTNDN7 («conditional_rule.product-finite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact5LYWEYWMRKIZ : ¬(TopologyByExample.CountableDimensionalSpace (spKJJPNH2MK2HQ)) :=
  have _h107 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h108 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factHPGBIBNDS6MO («conditional_rule.product-countable-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factOY27DV7NEMJ3 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spKJJPNH2MK2HQ)) :=
  have _h111 : Nonempty ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) := conditionBAT5KXUJWGJF
  have _h112 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  propLogicNACS6WE5I6RT _ _ _ Shared01.factSWZU4OHN2FJX («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem factKLKAVNXB4CQ6 : TopologicalSpace.IsCompletelyMetrizableSpace (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factIIKCK2F3BDKF Shared01.fact2TC6EJBQUBTF (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
private theorem fact5Y3VBGSWFOZM : TopologicalSpace.SeparableSpace (spKJJPNH2MK2HQ) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact6DTYSPBH7H5Q Shared01.factRAFJHQKEUDSR (fun _ _ ↦ «conditional_rule.product-separable» (X := ((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc))) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSE34FIIAQID4 : Nonempty TopologyByExample.DisjointCubes := by
  have h119 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMRPAHX75OA4W : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h121 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h121
private theorem factNYPKFLRR45XR : ¬(PreconnectedSpace (spP4VLBTDQSVPH)) :=
  have _h120 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h122 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact4BFZTJBYWEQK : ¬(TopologyByExample.PathPreconnectedSpace (spP4VLBTDQSVPH)) :=
  have _h125 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h126 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factTSXODFRPZPY2 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
private theorem factWXDHSAJFEMQU : LocallyConnectedSpace (spP4VLBTDQSVPH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTSXODFRPZPY2 Shared01.factNDFQ6DZMFJTG («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factRT6RV5Y2AK27 : ¬(TopologyByExample.BiconnectedSpace (spP4VLBTDQSVPH)) :=
  propLogicHSOW4744KAQM _ _ factNYPKFLRR45XR (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spP4VLBTDQSVPH)))
private theorem factW47MI7WB5INN : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
private theorem factPMANYXTZMBM4 : ¬(TopologyByExample.HasCountableDispersionSet (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factW47MI7WB5INN («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factAXRFNWZ6HNYO : ¬(TopologyByExample.HasDispersionPoint (spP4VLBTDQSVPH)) :=
  propLogicBTI3WTX5LYSO _ _ factPMANYXTZMBM4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spP4VLBTDQSVPH)))
private theorem factQXIZFXQCSVD2 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
private theorem factMKVZN72VBGCT : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogicVXPYTCAQVOBL _ _ _ factQXIZFXQCSVD2 factTSXODFRPZPY2 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem factJWJYYD42FMSO : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
private theorem factYDNLSLNBEIYL : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factJWJYYD42FMSO (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem factXLJ3L2467J5X : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMKVZN72VBGCT factYDNLSLNBEIYL (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
private theorem factTIZWCBHI7FNG : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXLJ3L2467J5X («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factXUYJ7VII3Y5L : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factW47MI7WB5INN (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5S2RCK3GLRR2 : ¬(TotallyDisconnectedSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXUYJ7VII3Y5L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factHKBVUC6DAICI : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factXUYJ7VII3Y5L (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
private theorem factZKBTLLRC4WSR : ¬(TotallySeparatedSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHKBVUC6DAICI («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factSIITL33SLH53 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
private theorem factU6VU4CGG4V4S : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factSIITL33SLH53 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
private theorem factAHIGN36GEVGX : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
private theorem factPIDSWR7QTTBQ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogicHSOW4744KAQM _ _ factAHIGN36GEVGX (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
private theorem factRRR6LTGC7CET : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogicHXGCY2TARWSJ _ _ _ factU6VU4CGG4V4S factPIDSWR7QTTBQ (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
private theorem factQVHQQFGFRHFV : ¬(ZeroDimensionalSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRRR6LTGC7CET («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factY5K5JATVQ4FI : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
private theorem factET4ESBMPFT6G : T1Space TopologyByExample.DisjointCubes :=
  propLogicOVQ5B3QYRHE2 _ _ factY5K5JATVQ4FI (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
private theorem factM7XKETGJGVRD : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogicPO62FX7M2V75 _ _ _ factET4ESBMPFT6G factXUYJ7VII3Y5L (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
private theorem factPQBJ7OG5S245 : ¬(TopologyByExample.ScatteredSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM7XKETGJGVRD («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factA5QHMTAFWSK5 : ¬(DiscreteTopology (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYDNLSLNBEIYL («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factJSCTRSV455DV : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
private theorem factOZTTZ4NLS43Y : ¬(TopologyByExample.PunctiformSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJSCTRSV455DV («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factMUJYIS5RHT5T : ¬(ContractibleSpace (spP4VLBTDQSVPH)) :=
  propLogicHSOW4744KAQM _ _ fact4BFZTJBYWEQK (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spP4VLBTDQSVPH)))
private theorem fact3PJRBOAPQ3HM : ¬(TopologyByExample.FixedPointProperty (spP4VLBTDQSVPH)) :=
  propLogicBTI3WTX5LYSO _ _ factNYPKFLRR45XR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spP4VLBTDQSVPH)))
private theorem factDELHFTICEYPB : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
private theorem factUQ4KTB3JWTDI : ¬(CompactSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDELHFTICEYPB («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact3FCRC4J3CGW2 : ¬(LocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicHSOW4744KAQM _ _ Shared01.factUFQLOPNHA7T2 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact5MSWHLURGXG4 : ¬(LocallyCompactSpace (spP4VLBTDQSVPH)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3FCRC4J3CGW2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact5H7P7LBJ22A3 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
private theorem factRDJCCJ6TF7JV : ¬(SigmaCompactSpace (spP4VLBTDQSVPH)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact5H7P7LBJ22A3 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factCKTQB42TYS54 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
private theorem factHGZS5ZZBXIUJ : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic2ONNXVYZFURY _ _ factCKTQB42TYS54 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
private theorem factBN4SIB7LAATO : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  have _h186 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  propLogic27A7SAUGIGCQ _ _ factHGZS5ZZBXIUJ (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)))
private theorem factYKM5T35MEDMI : ¬(TopologyByExample.NowhereLocallyCompactSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBN4SIB7LAATO («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factRQIO7XJEUXHS : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
private theorem factAUCM3UK2CVAY : ¬(TopologyByExample.HasIsolatedPoint (spP4VLBTDQSVPH)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factRQIO7XJEUXHS Shared01.factLIL2HYB5KA52 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factVPW3DRRJTP2B : ¬(TopologyByExample.HomogeneousSpace (spP4VLBTDQSVPH)) :=
  have _h192 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h193 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicVSCBQ75JP7AR _ _ _ _ _ factCKTQB42TYS54 fact3FCRC4J3CGW2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factATDMOCCJN64W : ¬(TopologyByExample.BihomogeneousSpace (spP4VLBTDQSVPH)) :=
  propLogicHSOW4744KAQM _ _ factVPW3DRRJTP2B (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spP4VLBTDQSVPH)))
private theorem factJE2JI3SF5VPB : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic2ONNXVYZFURY _ _ factSIITL33SLH53 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
private theorem factEJFK2SYRTLZK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spP4VLBTDQSVPH)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ factJE2JI3SF5VPB Shared01.factGXI33XMOHIRK factCKTQB42TYS54 Shared01.factMHW7TSDRPKK3 factJWJYYD42FMSO («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factGUNWXIHZ7D75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spP4VLBTDQSVPH)) :=
  propLogicHSOW4744KAQM _ _ factATDMOCCJN64W (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spP4VLBTDQSVPH)))
private theorem fact3L2QA5STF3QH : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
private theorem factPO3A2MCZJEO5 : ¬(TopologyByExample.RigidSpace (spP4VLBTDQSVPH)) :=
  propLogicNACS6WE5I6RT _ _ _ fact3L2QA5STF3QH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFWZJIJ4SKKBW : ¬(∃ o : LinearOrder (spP4VLBTDQSVPH), @OrderTopology (spP4VLBTDQSVPH) _ o.toPreorder) := by
  have h206 : (LocallyConnectedSpace (spP4VLBTDQSVPH)) → (∃ o : LinearOrder (spP4VLBTDQSVPH), @OrderTopology (spP4VLBTDQSVPH) _ o.toPreorder) → (LocallyCompactSpace (spP4VLBTDQSVPH)) := by
    clear * -
    let X : Type _ := spP4VLBTDQSVPH
    intro h1 h2
    let : LocallyConnectedSpace (spP4VLBTDQSVPH) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spP4VLBTDQSVPH))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spP4VLBTDQSVPH))
  have h205 : ¬(∃ o : LinearOrder (spP4VLBTDQSVPH), @OrderTopology (spP4VLBTDQSVPH) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spP4VLBTDQSVPH), @OrderTopology (spP4VLBTDQSVPH) _ o.toPreorder) (LocallyCompactSpace (spP4VLBTDQSVPH)) (LocallyConnectedSpace (spP4VLBTDQSVPH)) factWXDHSAJFEMQU fact5MSWHLURGXG4 h206
  exact h205
private theorem factJ4J7R2CM7GK4 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
private theorem factNY2XYIV7XBAU : ¬(TopologyByExample.EmbeddableInRealLine (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJ4J7R2CM7GK4 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact32AA4ST7E7SN : ¬(TopologyByExample.DimAtMostOneSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPIDSWR7QTTBQ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factGXSFZQ336UPG : ¬(TopologyByExample.FiniteDimensionalSpace (spP4VLBTDQSVPH)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAHIGN36GEVGX («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factVDR4Q6OH43UO : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
private theorem factYVC4DQ4O6Y6D : TopologyByExample.CountableDimensionalSpace (spP4VLBTDQSVPH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVDR4Q6OH43UO Shared01.factDFLXRORPN6G7 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factQHVCWAWG2YID : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes := TopologyByExample.CWComplexes.disjointCubes_cw
private theorem factK6QTLWC3AFYS : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic2ONNXVYZFURY _ _ factQHVCWAWG2YID (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
private theorem factQZH3XB6AJP6T : TopologyByExample.WeaklyInfiniteDimensionalSpace (spP4VLBTDQSVPH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factK6QTLWC3AFYS Shared01.factBU7PLKDXPHI5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factTU7G7PI4HRUL : TopologicalSpace.IsCompletelyMetrizableSpace (spP4VLBTDQSVPH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQXIZFXQCSVD2 Shared01.fact6QALYVFFZBPI («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact5R62WWTO45FE : TopologicalSpace.SeparableSpace (spP4VLBTDQSVPH) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJE2JI3SF5VPB Shared01.factGXI33XMOHIRK («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factFNOTE4ODQUZU : ¬(PreconnectedSpace (spJMX6C2FKME5H)) :=
  have _h224 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h225 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factTREHUVXWP2RF : ¬(TopologyByExample.PathPreconnectedSpace (spJMX6C2FKME5H)) :=
  have _h228 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h229 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factJKU53FC4ODVI : LocallyConnectedSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTSXODFRPZPY2 Shared01.factFNHJBOSI7ZSB («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factOQOLBT2AKU7Y : ¬(TopologyByExample.BiconnectedSpace (spJMX6C2FKME5H)) :=
  propLogicHSOW4744KAQM _ _ factFNOTE4ODQUZU (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spJMX6C2FKME5H)))
private theorem factHIE27ZP53DZT : ¬(TopologyByExample.HasCountableDispersionSet (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factW47MI7WB5INN («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factHGREKNCS2SKD : ¬(TopologyByExample.HasDispersionPoint (spJMX6C2FKME5H)) :=
  propLogicBTI3WTX5LYSO _ _ factHIE27ZP53DZT (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spJMX6C2FKME5H)))
private theorem factYH6TSGXIBWDV : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXLJ3L2467J5X («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factSEMCKEP3ZUZA : ¬(TotallyDisconnectedSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXUYJ7VII3Y5L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factBU4KWFJAETXL : ¬(TotallySeparatedSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factHKBVUC6DAICI («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQQD4LRV44BDQ : ¬(ZeroDimensionalSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factRRR6LTGC7CET («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factX4J4ZC3PQBVM : ¬(TopologyByExample.ScatteredSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factM7XKETGJGVRD («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factYDJUNG4QLEUA : ¬(DiscreteTopology (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factYDNLSLNBEIYL («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factJZ6RUAEWZSUQ : ¬(TopologyByExample.PunctiformSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJSCTRSV455DV («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factMLELNSI4MM7Z : ¬(ContractibleSpace (spJMX6C2FKME5H)) :=
  propLogicHSOW4744KAQM _ _ factTREHUVXWP2RF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spJMX6C2FKME5H)))
private theorem fact5D4H4KM2SCOM : ¬(TopologyByExample.FixedPointProperty (spJMX6C2FKME5H)) :=
  propLogicBTI3WTX5LYSO _ _ factFNOTE4ODQUZU (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spJMX6C2FKME5H)))
private theorem fact3DCA4O6ZV6HC : ¬(CompactSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factDELHFTICEYPB («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factMZYEEAQUGD3B : ¬(LocallyCompactSpace (spJMX6C2FKME5H)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXATF7TALS4N2 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogicB6XQEAJICZUX _ _ _ factU6VU4CGG4V4S factHGZS5ZZBXIUJ (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
private theorem factR2D3563BUURY : SigmaCompactSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factXATF7TALS4N2 Shared01.factHNUYFAOXK2NX («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factJOS3FDLVDQ7N : ¬(TopologyByExample.NowhereLocallyCompactSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBN4SIB7LAATO («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factVPBZ556DZLSD : ¬(TopologyByExample.HasIsolatedPoint (spJMX6C2FKME5H)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factRQIO7XJEUXHS Shared01.factFWZMXDXEEJ67 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factVUZ5X7TQR56U : ¬(TopologyByExample.HomogeneousSpace (spJMX6C2FKME5H)) :=
  have _h270 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h271 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicVSCBQ75JP7AR _ _ _ _ _ factCKTQB42TYS54 Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factRF4QUVEI2RUA : ¬(TopologyByExample.BihomogeneousSpace (spJMX6C2FKME5H)) :=
  propLogicHSOW4744KAQM _ _ factVUZ5X7TQR56U (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJMX6C2FKME5H)))
private theorem factNKWZ6M5THGAN : SecondCountableTopology (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSIITL33SLH53 Shared01.factBO3QIG6P7HFA («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factIWJTV66PX3EV : T2Space (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factY5K5JATVQ4FI Shared01.fact3AYRRJ7BMCJE («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factJLHK7VPEJGUL : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJMX6C2FKME5H)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factR2D3563BUURY factNKWZ6M5THGAN factIWJTV66PX3EV factMZYEEAQUGD3B (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spJMX6C2FKME5H)))
private theorem factHUZMWTORHL2X : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJMX6C2FKME5H)) :=
  propLogicHSOW4744KAQM _ _ factRF4QUVEI2RUA (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJMX6C2FKME5H)))
private theorem factXTT7PIWYD7IQ : ¬(TopologyByExample.RigidSpace (spJMX6C2FKME5H)) :=
  propLogicNACS6WE5I6RT _ _ _ fact3L2QA5STF3QH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIVH4KU6ILMUN : ¬(∃ o : LinearOrder (spJMX6C2FKME5H), @OrderTopology (spJMX6C2FKME5H) _ o.toPreorder) := by
  have h286 : (LocallyConnectedSpace (spJMX6C2FKME5H)) → (∃ o : LinearOrder (spJMX6C2FKME5H), @OrderTopology (spJMX6C2FKME5H) _ o.toPreorder) → (LocallyCompactSpace (spJMX6C2FKME5H)) := by
    clear * -
    let X : Type _ := spJMX6C2FKME5H
    intro h1 h2
    let : LocallyConnectedSpace (spJMX6C2FKME5H) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spJMX6C2FKME5H))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spJMX6C2FKME5H))
  have h285 : ¬(∃ o : LinearOrder (spJMX6C2FKME5H), @OrderTopology (spJMX6C2FKME5H) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spJMX6C2FKME5H), @OrderTopology (spJMX6C2FKME5H) _ o.toPreorder) (LocallyCompactSpace (spJMX6C2FKME5H)) (LocallyConnectedSpace (spJMX6C2FKME5H)) factJKU53FC4ODVI factMZYEEAQUGD3B h286
  exact h285
private theorem factAYCVHSUK7WU3 : ¬(TopologyByExample.EmbeddableInRealLine (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJ4J7R2CM7GK4 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factBLR2ZPAPR46U : ¬(TopologyByExample.DimAtMostOneSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPIDSWR7QTTBQ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factHI7AZY5M6YAM : ¬(TopologyByExample.FiniteDimensionalSpace (spJMX6C2FKME5H)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAHIGN36GEVGX («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact4DGLGRPCZ63N : TopologyByExample.CountableDimensionalSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factVDR4Q6OH43UO Shared01.factDZPNGJMGLCH4 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact4EH24BX3WGSY : TopologyByExample.WeaklyInfiniteDimensionalSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factK6QTLWC3AFYS Shared01.fact7FAW6DORYLAG («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQ7AHXLPHKXAQ : TopologicalSpace.IsCompletelyMetrizableSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQXIZFXQCSVD2 Shared01.factZMDOVVQSZ3CC («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factUGCI6RCKOBJK : TopologicalSpace.SeparableSpace (spJMX6C2FKME5H) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factJE2JI3SF5VPB Shared01.factRTCWSLZF2LIL («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factFKMFTUCON76R : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_preconnectedSpace
private theorem fact4UI7TFB4A3BD : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factFKMFTUCON76R (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem factXRAE7RCFKFQS : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogicHSOW4744KAQM _ _ factFKMFTUCON76R (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem fact5LEFOIIOINSU : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factW47MI7WB5INN (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
private theorem factU3IEZ25KF57P : ¬(ContractibleSpace TopologyByExample.DisjointCubes) :=
  propLogicHSOW4744KAQM _ _ fact4UI7TFB4A3BD (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem factZZUWYNKJUK56 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes) :=
  propLogicBTI3WTX5LYSO _ _ factFKMFTUCON76R (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.DisjointCubes)))
private theorem factOOTWKO7POM5D : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_homogeneousSpace
private theorem factDE4SIM6NSLPH : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes) :=
  propLogicHSOW4744KAQM _ _ factOOTWKO7POM5D (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DisjointCubes)))
private theorem factY2WBFIPMFMWB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes) :=
  propLogicHSOW4744KAQM _ _ factDE4SIM6NSLPH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7ZUVUA57HQF3 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := by
  have h316 : (SecondCountableTopology TopologyByExample.DisjointCubes) → (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.DisjointCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.DisjointCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)
  have h315 : ¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) (∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.DisjointCubes) factSIITL33SLH53 factJ4J7R2CM7GK4 h316
  exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLIANKH72PHSX : Nonempty (spKQGDTT45GFDB) := by
  have h319 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  let : Nonempty TopologyByExample.DisjointCubes := h319
  have h318 : Nonempty (spKQGDTT45GFDB) := inferInstance
  exact h318
private theorem factUUQ6GM7FZE7D : ¬(PreconnectedSpace (spYK6B3WSTVSZZ)) :=
  have _h320 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h321 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factRUF7NROZJCUF : ¬(TopologyByExample.PathPreconnectedSpace (spYK6B3WSTVSZZ)) :=
  have _h324 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h325 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factP4KW7IC4J5UW : LocallyConnectedSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factTSXODFRPZPY2 Shared01.factJIKAH2LTSILV («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factPY4MSP4P7G4J : LocallyConnectedSpace (spYK6B3WSTVSZZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP4KW7IC4J5UW Shared01.factNDFQ6DZMFJTG («conditional_rule.sum-locally-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact6ARGB3QJTPYJ : ¬(TopologyByExample.BiconnectedSpace (spYK6B3WSTVSZZ)) :=
  propLogicHSOW4744KAQM _ _ factUUQ6GM7FZE7D (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spYK6B3WSTVSZZ)))
private theorem fact24CCCUI24WAW : ¬(TopologyByExample.HasCountableDispersionSet (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZNDV625VWTK2 («conditional_rule.sum-has-countable-dispersion-set» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factHVG6I5TBSFY4 : ¬(TopologyByExample.HasDispersionPoint (spYK6B3WSTVSZZ)) :=
  propLogicBTI3WTX5LYSO _ _ fact24CCCUI24WAW (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spYK6B3WSTVSZZ)))
private theorem fact7IQOZPUSIA5Z : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ2ASWCQ643KO («conditional_rule.sum-totally-path-disconnected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factTIYADJGYB5J4 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factZNDV625VWTK2 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factON2KXT2MJF5L : ¬(TotallyDisconnectedSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factTIYADJGYB5J4 («conditional_rule.sum-totally-disconnected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factFAHMXWO4MPXE : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicBTI3WTX5LYSO _ _ factTIYADJGYB5J4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact4KT7QCRUHR72 : ¬(TotallySeparatedSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factFAHMXWO4MPXE («conditional_rule.sum-totally-separated» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact6TN4FT7OZOKQ : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factGFWPRTPLKDPA (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factBCQVDOOG3NRM : ¬(TopologyByExample.UltraparacompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared01.fact6QALYVFFZBPI factTIYADJGYB5J4 (fun _ _ ↦ «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factI2QS5N5V77R4 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicCEAWPNL42FWE _ _ _ fact6TN4FT7OZOKQ factBCQVDOOG3NRM (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factL63ND25WK3VL : ¬(ZeroDimensionalSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factI2QS5N5V77R4 («conditional_rule.sum-zero-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factSWWPIUNPHGKP : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.factGFWPRTPLKDPA fact5H7P7LBJ22A3 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact2YE2QLV6YCYK : ¬(TopologyByExample.ScatteredSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSWWPIUNPHGKP («conditional_rule.sum-scattered» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factZPJLGAB4UKOS : ¬(DiscreteTopology (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHIN4SHMQZFOX («conditional_rule.sum-discrete» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact5FRTLI7A426B : ¬(TopologyByExample.PunctiformSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDUVGR3ORX5GR («conditional_rule.sum-punctiform» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem fact2I3YE4PL6DEH : ¬(ContractibleSpace (spYK6B3WSTVSZZ)) :=
  propLogicHSOW4744KAQM _ _ factRUF7NROZJCUF (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spYK6B3WSTVSZZ)))
private theorem fact3HRG4JWOTDGE : ¬(TopologyByExample.FixedPointProperty (spYK6B3WSTVSZZ)) :=
  propLogicBTI3WTX5LYSO _ _ factUUQ6GM7FZE7D (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spYK6B3WSTVSZZ)))
private theorem factSPLNZ26X6NKS : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogicHSOW4744KAQM _ _ fact5H7P7LBJ22A3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factD6CR37YUFN4Z : ¬(CompactSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSPLNZ26X6NKS («conditional_rule.sum-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factG7KNZS6JXRI6 : ¬(LocallyCompactSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact3FCRC4J3CGW2 («conditional_rule.sum-locally-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factC7G2DBX42E4W : ¬(SigmaCompactSpace (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact5H7P7LBJ22A3 («conditional_rule.sum-sigma-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factAD5BAUZYTVDG : ¬(TopologyByExample.NowhereLocallyCompactSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBN4SIB7LAATO («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact5Z4MDEPRRQ3C : ¬(TopologyByExample.NowhereLocallyCompactSpace (spYK6B3WSTVSZZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAD5BAUZYTVDG («conditional_rule.sum-nowhere-locally-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factVZIG3OCGYD6H : TopologyByExample.HasIsolatedPoint (spKQGDTT45GFDB) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factNF4BQVHN22EV : TopologyByExample.HasIsolatedPoint (spYK6B3WSTVSZZ) :=
  propLogicVQRFM6QVM4GF _ _ _ factVZIG3OCGYD6H («conditional_rule.sum-has-isolated-point-clauses» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factCJ2DWVTASYT4 : LocallyCompactSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factCKTQB42TYS54 Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factMZQASZIRVWTA : ¬(TopologyByExample.HomogeneousSpace (spYK6B3WSTVSZZ)) :=
  have _h386 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h387 : Nonempty TopologyByExample.IrrationalCoordinatePlane := conditionMRPAHX75OA4W
  propLogicVSCBQ75JP7AR _ _ _ _ _ factCJ2DWVTASYT4 fact3FCRC4J3CGW2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factYAHNNDANVAC7 : ¬(TopologyByExample.BihomogeneousSpace (spYK6B3WSTVSZZ)) :=
  propLogicHSOW4744KAQM _ _ factMZQASZIRVWTA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYK6B3WSTVSZZ)))
private theorem factANFSSFQBHETQ : TopologicalSpace.SeparableSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factJE2JI3SF5VPB Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact5PFFE2FH2AC2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKQGDTT45GFDB)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ factJE2JI3SF5VPB Shared01.factHBQD4VHIGSBB factRQIO7XJEUXHS Shared01.fact7MBE5QM3AHDX factJWJYYD42FMSO («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factAFA5CBDYBA2Y : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYK6B3WSTVSZZ)) :=
  propLogicAETY2KOWLZNH _ _ _ _ _ _ _ _ _ _ factANFSSFQBHETQ Shared01.factGXI33XMOHIRK factCJ2DWVTASYT4 Shared01.factMHW7TSDRPKK3 fact5PFFE2FH2AC2 («conditional_rule.sum-lc-nlc-symmetry» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factJG5IX42J2QCF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYK6B3WSTVSZZ)) :=
  propLogicHSOW4744KAQM _ _ factYAHNNDANVAC7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYK6B3WSTVSZZ)))
private theorem factN6RTBWLUJ4E4 : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
private theorem factSIIKUJE2BIPQ : ¬(TopologyByExample.RigidSpace (spYK6B3WSTVSZZ)) :=
  propLogicJTINVRQPEKBV _ _ _ factN6RTBWLUJ4E4 («conditional_rule.sum-not-rigid-clauses» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYVGYWJYTVMHM : ¬(∃ o : LinearOrder (spYK6B3WSTVSZZ), @OrderTopology (spYK6B3WSTVSZZ) _ o.toPreorder) := by
  have h402 : (LocallyConnectedSpace (spYK6B3WSTVSZZ)) → (∃ o : LinearOrder (spYK6B3WSTVSZZ), @OrderTopology (spYK6B3WSTVSZZ) _ o.toPreorder) → (LocallyCompactSpace (spYK6B3WSTVSZZ)) := by
    clear * -
    let X : Type _ := spYK6B3WSTVSZZ
    intro h1 h2
    let : LocallyConnectedSpace (spYK6B3WSTVSZZ) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spYK6B3WSTVSZZ))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spYK6B3WSTVSZZ))
  have h401 : ¬(∃ o : LinearOrder (spYK6B3WSTVSZZ), @OrderTopology (spYK6B3WSTVSZZ) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spYK6B3WSTVSZZ), @OrderTopology (spYK6B3WSTVSZZ) _ o.toPreorder) (LocallyCompactSpace (spYK6B3WSTVSZZ)) (LocallyConnectedSpace (spYK6B3WSTVSZZ)) factPY4MSP4P7G4J factG7KNZS6JXRI6 h402
  exact h401
private theorem factNRQO26QWTOKE : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
private theorem factU3V5C2GHFU5S : ¬(TopologyByExample.EmbeddableInRealLine (spYK6B3WSTVSZZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ factNRQO26QWTOKE («conditional_rule.sum-embeddable-in-real-line» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factUOETRSBTGNBJ : ¬(TopologyByExample.DimAtMostOneSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPIDSWR7QTTBQ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factNQ6DJGO3RAPT : ¬(TopologyByExample.DimAtMostOneSpace (spYK6B3WSTVSZZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUOETRSBTGNBJ («conditional_rule.sum-dim-at-most-one» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factSLTHKJDRBDXQ : ¬(TopologyByExample.FiniteDimensionalSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factAHIGN36GEVGX («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact4XNIMUPVMZJC : ¬(TopologyByExample.FiniteDimensionalSpace (spYK6B3WSTVSZZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSLTHKJDRBDXQ («conditional_rule.sum-finite-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factUTW3O3PHFRSW : TopologyByExample.CountableDimensionalSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factVDR4Q6OH43UO Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact76N3RCLKXBQK : TopologyByExample.CountableDimensionalSpace (spYK6B3WSTVSZZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUTW3O3PHFRSW Shared01.factDFLXRORPN6G7 («conditional_rule.sum-countable-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factRIPAPHSGKFAY : TopologyByExample.WeaklyInfiniteDimensionalSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factK6QTLWC3AFYS Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factQMPBSH7CAYUN : TopologyByExample.WeaklyInfiniteDimensionalSpace (spYK6B3WSTVSZZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRIPAPHSGKFAY Shared01.factBU7PLKDXPHI5 («conditional_rule.sum-weakly-infinite-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factAIHNPKNP4HRU : TopologicalSpace.IsCompletelyMetrizableSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factQXIZFXQCSVD2 Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factSRGWE7NF3DQK : TopologicalSpace.IsCompletelyMetrizableSpace (spYK6B3WSTVSZZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAIHNPKNP4HRU Shared01.fact6QALYVFFZBPI («conditional_rule.sum-completely-metrizable» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factLKEWID2UFF3F : TopologicalSpace.SeparableSpace (spYK6B3WSTVSZZ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factANFSSFQBHETQ Shared01.factGXI33XMOHIRK («conditional_rule.sum-separable» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.IrrationalCoordinatePlane)))
private theorem factQBZU5OW2T5MO : ¬(PreconnectedSpace (spIBNUMLD2ATPX)) :=
  have _h428 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h429 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact3S7LJ3FZXRR5 : ¬(TopologyByExample.PathPreconnectedSpace (spIBNUMLD2ATPX)) :=
  have _h432 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h433 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factEZKAWP6ZMH5V : LocallyConnectedSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP4KW7IC4J5UW Shared01.factFNHJBOSI7ZSB («conditional_rule.sum-locally-connected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factGBDIKSF73EKN : ¬(TopologyByExample.BiconnectedSpace (spIBNUMLD2ATPX)) :=
  propLogicHSOW4744KAQM _ _ factQBZU5OW2T5MO (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spIBNUMLD2ATPX)))
private theorem factFRHJP3TV6QEY : ¬(TopologyByExample.HasCountableDispersionSet (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMVTGDX4P5YN5 («conditional_rule.sum-has-countable-dispersion-set» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factGXDGOJU4EK3V : ¬(TopologyByExample.HasDispersionPoint (spIBNUMLD2ATPX)) :=
  propLogicBTI3WTX5LYSO _ _ factFRHJP3TV6QEY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spIBNUMLD2ATPX)))
private theorem factXEN5XRHAR25J : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTZNJFNT7F7TV («conditional_rule.sum-totally-path-disconnected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factCH3U4QTQM5CA : ¬(TotallyDisconnectedSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factECCVJXVBOJER («conditional_rule.sum-totally-disconnected» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact6ZJNOKP5JFTY : ¬(TotallySeparatedSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNODZFUVFPAAS («conditional_rule.sum-totally-separated» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factXABQUIAYHLB3 : ¬(ZeroDimensionalSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRJ7DZ2GFN7CZ («conditional_rule.sum-zero-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factSCABIZVZBP2N : ¬(TopologyByExample.ScatteredSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHPVLAIN35LIB («conditional_rule.sum-scattered» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factNXOQQDQP5UUM : ¬(DiscreteTopology (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSYKP65UA33FC («conditional_rule.sum-discrete» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factZKQBZRG5RGUQ : ¬(TopologyByExample.PunctiformSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3OKXSJJBENZ3 («conditional_rule.sum-punctiform» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2YFIE7SH3EYP : ¬(ContractibleSpace (spIBNUMLD2ATPX)) :=
  propLogicHSOW4744KAQM _ _ fact3S7LJ3FZXRR5 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spIBNUMLD2ATPX)))
private theorem factZN74UHYLB664 : ¬(TopologyByExample.FixedPointProperty (spIBNUMLD2ATPX)) :=
  propLogicBTI3WTX5LYSO _ _ factQBZU5OW2T5MO (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spIBNUMLD2ATPX)))
private theorem factE6VL4EXM5U2I : ¬(CompactSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRJVTSSNZHFCN («conditional_rule.sum-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQ744D6LUQ6GV : ¬(LocallyCompactSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-locally-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact2KPEDI2XYZD7 : SigmaCompactSpace (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factXATF7TALS4N2 Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factCTOIKIHFTJA6 : SigmaCompactSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact2KPEDI2XYZD7 Shared01.factHNUYFAOXK2NX («conditional_rule.sum-sigma-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact27WUZMXKDR3H : ¬(TopologyByExample.NowhereLocallyCompactSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBDMEZ25ALTAI («conditional_rule.sum-nowhere-locally-compact» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPDBCIYBCSZ6V : TopologyByExample.HasIsolatedPoint (spIBNUMLD2ATPX) :=
  propLogicVQRFM6QVM4GF _ _ _ factVZIG3OCGYD6H («conditional_rule.sum-has-isolated-point-clauses» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact7XIMXYZTEDET : ¬(TopologyByExample.HomogeneousSpace (spIBNUMLD2ATPX)) :=
  have _h474 : Nonempty (spKQGDTT45GFDB) := conditionLIANKH72PHSX
  have _h475 : Nonempty TopologyByExample.RationalTangentDisc := conditionHVMGW7HRRZW2
  propLogicVSCBQ75JP7AR _ _ _ _ _ factCJ2DWVTASYT4 Shared01.factMX3ZUIDF2KM2 («conditional_rule.sum-mismatch-not-homogeneous» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem fact6YXALK2RSNNU : ¬(TopologyByExample.BihomogeneousSpace (spIBNUMLD2ATPX)) :=
  propLogicHSOW4744KAQM _ _ fact7XIMXYZTEDET (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spIBNUMLD2ATPX)))
private theorem factHKM66G53BWPJ : SecondCountableTopology (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factSIITL33SLH53 Shared01.factXPUREMU64WBM («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factRAG5UTDY4A4R : SecondCountableTopology (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factHKM66G53BWPJ Shared01.factBO3QIG6P7HFA («conditional_rule.sum-second-countable» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQN4SSHFWVOBY : T2Space (spKQGDTT45GFDB) :=
  propLogicWZFWVUAVDWQS _ _ _ factY5K5JATVQ4FI Shared01.factLKYBW25C66W2 («conditional_rule.sum-t2» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factI767YLSXXDCF : T2Space (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQN4SSHFWVOBY Shared01.fact3AYRRJ7BMCJE («conditional_rule.sum-t2» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factRW6YQ3UWBONG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spIBNUMLD2ATPX)) :=
  propLogicR5T3LPDKEU4T _ _ _ _ _ factCTOIKIHFTJA6 factRAG5UTDY4A4R factI767YLSXXDCF factQ744D6LUQ6GV (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := (spIBNUMLD2ATPX)))
private theorem factRNFUVKFK4DEX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spIBNUMLD2ATPX)) :=
  propLogicHSOW4744KAQM _ _ fact6YXALK2RSNNU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spIBNUMLD2ATPX)))
private theorem factLS27XZDX3QI6 : ¬(TopologyByExample.RigidSpace (spIBNUMLD2ATPX)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.fact77DK2KHT22JN («conditional_rule.sum-not-rigid-clauses» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLGZKSHXCTRE3 : ¬(∃ o : LinearOrder (spIBNUMLD2ATPX), @OrderTopology (spIBNUMLD2ATPX) _ o.toPreorder) := by
  have h494 : (LocallyConnectedSpace (spIBNUMLD2ATPX)) → (∃ o : LinearOrder (spIBNUMLD2ATPX), @OrderTopology (spIBNUMLD2ATPX) _ o.toPreorder) → (LocallyCompactSpace (spIBNUMLD2ATPX)) := by
    clear * -
    let X : Type _ := spIBNUMLD2ATPX
    intro h1 h2
    let : LocallyConnectedSpace (spIBNUMLD2ATPX) := h1
    first
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := h2) : LocallyCompactSpace (spIBNUMLD2ATPX))
    | exact («conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : LocallyCompactSpace (spIBNUMLD2ATPX))
  have h493 : ¬(∃ o : LinearOrder (spIBNUMLD2ATPX), @OrderTopology (spIBNUMLD2ATPX) _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder (spIBNUMLD2ATPX), @OrderTopology (spIBNUMLD2ATPX) _ o.toPreorder) (LocallyCompactSpace (spIBNUMLD2ATPX)) (LocallyConnectedSpace (spIBNUMLD2ATPX)) factEZKAWP6ZMH5V factQ744D6LUQ6GV h494
  exact h493
private theorem factLF27FQTHFMLC : ¬(TopologyByExample.EmbeddableInRealLine (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKCFVGGSSRM6R («conditional_rule.sum-embeddable-in-real-line» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factTQ47DC4LKUDU : ¬(TopologyByExample.DimAtMostOneSpace (spIBNUMLD2ATPX)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPSJR4VSVAZUK («conditional_rule.sum-dim-at-most-one» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factF7JSYXFFRVPZ : ¬(TopologyByExample.FiniteDimensionalSpace (spIBNUMLD2ATPX)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSLTHKJDRBDXQ («conditional_rule.sum-finite-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factISFT5BFDEVIX : TopologyByExample.CountableDimensionalSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factUTW3O3PHFRSW Shared01.factDZPNGJMGLCH4 («conditional_rule.sum-countable-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factQQ5VEMWTTR4H : TopologyByExample.WeaklyInfiniteDimensionalSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRIPAPHSGKFAY Shared01.fact7FAW6DORYLAG («conditional_rule.sum-weakly-infinite-dimensional» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factPDA6K2XSW4GY : TopologicalSpace.IsCompletelyMetrizableSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAIHNPKNP4HRU Shared01.factZMDOVVQSZ3CC («conditional_rule.sum-completely-metrizable» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
private theorem factFGHBJI527AI3 : TopologicalSpace.SeparableSpace (spIBNUMLD2ATPX) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factANFSSFQBHETQ Shared01.factRTCWSLZF2LIL («conditional_rule.sum-separable» (X := (spKQGDTT45GFDB)) (Y := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h512 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h512
  have h511 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h512
    exact (inferInstance))
  exact h511
private theorem factZXDHTQ7AQDWG : ¬(PreconnectedSpace (spKQGDTT45GFDB)) :=
  have _h510 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h513 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem fact5O4ZZJ7C5M4K : ¬(TopologyByExample.PathPreconnectedSpace (spKQGDTT45GFDB)) :=
  have _h516 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h517 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factHDSVRWBKMTKY : ¬(TopologyByExample.BiconnectedSpace (spKQGDTT45GFDB)) :=
  propLogicHSOW4744KAQM _ _ factZXDHTQ7AQDWG (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spKQGDTT45GFDB)))
private theorem factJFCIPY6DWXHN : ¬(TopologyByExample.HasCountableDispersionSet (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factW47MI7WB5INN («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factXXCG2WK2UBX6 : ¬(TopologyByExample.HasDispersionPoint (spKQGDTT45GFDB)) :=
  propLogicBTI3WTX5LYSO _ _ factJFCIPY6DWXHN (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spKQGDTT45GFDB)))
private theorem factRKJ5FFQDCN6H : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXLJ3L2467J5X («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factFP67PO7CQHJ7 : ¬(TotallyDisconnectedSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXUYJ7VII3Y5L («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factE46ZYPRE2RFC : ¬(TotallySeparatedSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHKBVUC6DAICI («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factJKBCAKN56BXP : ¬(ZeroDimensionalSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factRRR6LTGC7CET («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factMYIY2KZ2IMWX : ¬(TopologyByExample.ScatteredSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factM7XKETGJGVRD («conditional_rule.sum-scattered» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factU3TJLSMKTYUL : ¬(DiscreteTopology (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYDNLSLNBEIYL («conditional_rule.sum-discrete» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factGBMBJVOKXTOL : ¬(TopologyByExample.PunctiformSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJSCTRSV455DV («conditional_rule.sum-punctiform» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factWR4CFEOBQQEU : ¬(ContractibleSpace (spKQGDTT45GFDB)) :=
  propLogicHSOW4744KAQM _ _ fact5O4ZZJ7C5M4K (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spKQGDTT45GFDB)))
private theorem factJDQHUSNSQWUH : ¬(TopologyByExample.FixedPointProperty (spKQGDTT45GFDB)) :=
  propLogicBTI3WTX5LYSO _ _ factZXDHTQ7AQDWG (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spKQGDTT45GFDB)))
private theorem factUWM2BKN6HKT3 : ¬(CompactSpace (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDELHFTICEYPB («conditional_rule.sum-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factJOULVTESTGDH : ¬(TopologyByExample.HomogeneousSpace (spKQGDTT45GFDB)) :=
  have _h546 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  have _h547 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMZQVVX55HZD _ _ _ _ _ factXUYJ7VII3Y5L Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factT2OTT5VDRVZG : ¬(TopologyByExample.BihomogeneousSpace (spKQGDTT45GFDB)) :=
  propLogicHSOW4744KAQM _ _ factJOULVTESTGDH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spKQGDTT45GFDB)))
private theorem factICBYLLYUGFHW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKQGDTT45GFDB)) :=
  propLogicHSOW4744KAQM _ _ factT2OTT5VDRVZG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spKQGDTT45GFDB)))
private theorem factTN74GZENGVUO : ¬(TopologyByExample.RigidSpace (spKQGDTT45GFDB)) :=
  propLogicAQEP42RROULG _ _ _ fact3L2QA5STF3QH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
private theorem factAGZBZD3PRUA2 : ¬(TopologyByExample.EmbeddableInRealLine (spKQGDTT45GFDB)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factJ4J7R2CM7GK4 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUNL7CHDBGOLZ : ¬(∃ o : LinearOrder (spKQGDTT45GFDB), @OrderTopology (spKQGDTT45GFDB) _ o.toPreorder) := by
  have h558 : (SecondCountableTopology (spKQGDTT45GFDB)) → (∃ o : LinearOrder (spKQGDTT45GFDB), @OrderTopology (spKQGDTT45GFDB) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spKQGDTT45GFDB)) := by
    clear * -
    let X : Type _ := spKQGDTT45GFDB
    intro h1 h2
    let : SecondCountableTopology (spKQGDTT45GFDB) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spKQGDTT45GFDB))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spKQGDTT45GFDB))
  have h555 : ¬(∃ o : LinearOrder (spKQGDTT45GFDB), @OrderTopology (spKQGDTT45GFDB) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spKQGDTT45GFDB)) (∃ o : LinearOrder (spKQGDTT45GFDB), @OrderTopology (spKQGDTT45GFDB) _ o.toPreorder) (SecondCountableTopology (spKQGDTT45GFDB)) factHKM66G53BWPJ factAGZBZD3PRUA2 h558
  exact h555
private theorem factS7KS5KMT2HMH : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ Shared01.factJU6ORPKVGYHM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
private theorem fact7XCY5DW4GZJM : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ Shared01.fact2TC6EJBQUBTF Shared01.factRAFJHQKEUDSR Shared01.fact2B2YZ4FBU24H Shared01.factAHCI5FDWO6DS Shared01.factDZ6VV4LZVOMY (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
private theorem fact7K3GYRYUTX2T : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace) :=
  propLogicHSOW4744KAQM _ _ factS7KS5KMT2HMH (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CombSpace)))
private theorem factSXZZWI3MCDUN : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.fact2DYDEHNRKHO4 Shared01.factJK32BAIFUFZJ (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h570 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h570
  have h569 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h570
    exact (inferInstance))
  exact h569
private theorem factYE5O45F7PGX5 : ¬(PreconnectedSpace (spSUWBKVPVGM52)) :=
  have _h568 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h571 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factR725ONY7KGSQ : ¬(TopologyByExample.PathPreconnectedSpace (spSUWBKVPVGM52)) :=
  have _h574 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h575 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factAEDFB7LQU4Z2 : ¬(LocallyConnectedSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDZ6VV4LZVOMY («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factHWVSWTJD7NXY : ¬(TopologyByExample.BiconnectedSpace (spSUWBKVPVGM52)) :=
  propLogicHSOW4744KAQM _ _ factYE5O45F7PGX5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spSUWBKVPVGM52)))
private theorem factIXAN3Q3JJZGV : T1Space (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXJ4R3HF4XLE3 Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factACUY6KADF2PO : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4DEJJBYF3GYA («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factLXSJ3C5SEWL4 : ¬(TopologyByExample.HasDispersionPoint (spSUWBKVPVGM52)) :=
  propLogicNXLAYIACK4BU _ _ _ factIXAN3Q3JJZGV factACUY6KADF2PO (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (spSUWBKVPVGM52)))
private theorem factTRUHSKLNCWBZ : ¬(TotallyDisconnectedSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZ5UWYR3SIGEA («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factLNFXRMBTQ44B : ¬(TotallySeparatedSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4UW7C6AQJIKL («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factZ7ZQ5E34OEJI : ¬(ZeroDimensionalSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQS6AUBSVE5MO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factMYMXOO45DIPR : ¬(TopologyByExample.ScatteredSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUXBKG6CXA2ZR («conditional_rule.sum-scattered» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact5QTWU2E2X7RV : ¬(DiscreteTopology (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factU4LOY3RJIWU3 («conditional_rule.sum-discrete» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact3V4L7VPNA76S : ¬(TopologyByExample.PunctiformSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEZSX6IJH7QXB («conditional_rule.sum-punctiform» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factOEOTQUOBIPIT : TopologyByExample.HasCountableDispersionSet (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKKKO7XUVCIYP Shared01.factMFQIINNMXBMT («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factAKLI2R4RHEFS : ¬(ContractibleSpace (spSUWBKVPVGM52)) :=
  propLogicHSOW4744KAQM _ _ factR725ONY7KGSQ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spSUWBKVPVGM52)))
private theorem factWAB2BFYFY32V : ¬(TopologyByExample.FixedPointProperty (spSUWBKVPVGM52)) :=
  propLogicBTI3WTX5LYSO _ _ factYE5O45F7PGX5 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spSUWBKVPVGM52)))
private theorem factZ6SYNXZVIV2Z : ¬(CompactSpace (spSUWBKVPVGM52)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact4CM2P2IUXGBT : LocallyCompactSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAHCI5FDWO6DS Shared01.factD6VHW4RVWGLK («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factWW3N6ISKNISM : SigmaCompactSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLKYMJGTJ3BH2 Shared01.factSEID3ZHK6EUD («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factVDYARQPJ6EUX : ¬(TopologyByExample.NowhereLocallyCompactSpace (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factK2UO2IWZZCW6 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact6TVXYS3KYRZE : TopologyByExample.HasIsolatedPoint (spSUWBKVPVGM52) :=
  propLogicJLNDTZPK3LVZ _ _ _ Shared01.fact3S65DDYYO3GP («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factISENLCD3MS7Q : ¬(TopologyByExample.HomogeneousSpace (spSUWBKVPVGM52)) :=
  have _h616 : Nonempty TopologyByExample.CombSpace := conditionTK2L2AVUCAAR
  have _h617 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicTFPEMK7M3Q2Y _ _ _ Shared01.factDZ6VV4LZVOMY Shared01.fact276S4DMEXZMQ («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factCDFKBN6FW2G7 : ¬(TopologyByExample.BihomogeneousSpace (spSUWBKVPVGM52)) :=
  propLogicHSOW4744KAQM _ _ factISENLCD3MS7Q (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spSUWBKVPVGM52)))
private theorem factJJX4X3RIKRBD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spSUWBKVPVGM52)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared01.factRAFJHQKEUDSR Shared01.factDA5EWWZ2Q4L7 Shared01.factAASJN4OWOGP5 Shared01.factRSWT63ZE73VV fact7XCY5DW4GZJM («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact6GMMP3YKUADI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spSUWBKVPVGM52)) :=
  propLogicHSOW4744KAQM _ _ factCDFKBN6FW2G7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spSUWBKVPVGM52)))
private theorem factXFXHLMPRDVCO : ¬(TopologyByExample.RigidSpace (spSUWBKVPVGM52)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2Z52AN6GOSPH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factZVPDUV3WSNNE : SecondCountableTopology (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6NLSTDJXRVRT Shared01.factQKYQHGSQS6WJ («conditional_rule.sum-second-countable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factGFVWQPMVAYQH : ¬(TopologyByExample.EmbeddableInRealLine (spSUWBKVPVGM52)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYFH4NIZ2WQP3 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5JL2TWUUDZVR : ¬(∃ o : LinearOrder (spSUWBKVPVGM52), @OrderTopology (spSUWBKVPVGM52) _ o.toPreorder) := by
  have h632 : (SecondCountableTopology (spSUWBKVPVGM52)) → (∃ o : LinearOrder (spSUWBKVPVGM52), @OrderTopology (spSUWBKVPVGM52) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spSUWBKVPVGM52)) := by
    clear * -
    let X : Type _ := spSUWBKVPVGM52
    intro h1 h2
    let : SecondCountableTopology (spSUWBKVPVGM52) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spSUWBKVPVGM52))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spSUWBKVPVGM52))
  have h627 : ¬(∃ o : LinearOrder (spSUWBKVPVGM52), @OrderTopology (spSUWBKVPVGM52) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spSUWBKVPVGM52)) (∃ o : LinearOrder (spSUWBKVPVGM52), @OrderTopology (spSUWBKVPVGM52) _ o.toPreorder) (SecondCountableTopology (spSUWBKVPVGM52)) factZVPDUV3WSNNE factGFVWQPMVAYQH h632
  exact h627
private theorem factCYYK7WT66ICM : TopologyByExample.DimAtMostOneSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKVJTNGSLP4CB Shared01.factGVG62FCSBBWY («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factENQS3JBCVMDC : TopologyByExample.FiniteDimensionalSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJK32BAIFUFZJ Shared01.factKKXKMMLHL6XY («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factFHHXLJI6I7TA : TopologyByExample.CountableDimensionalSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLKU56JW3M7VW Shared01.factVHFYU5U3RL45 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factMAEANOWUKHSS : TopologyByExample.WeaklyInfiniteDimensionalSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSXZZWI3MCDUN Shared01.factZSJIJK5E2GUL («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factU25QN5JAIXR6 : TopologicalSpace.IsCompletelyMetrizableSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2TC6EJBQUBTF Shared01.factAYT723KE6FN7 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem factR3JWZF4AQTVS : TopologicalSpace.SeparableSpace (spSUWBKVPVGM52) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRAFJHQKEUDSR Shared01.factDA5EWWZ2Q4L7 («conditional_rule.sum-separable» (X := (TopologyByExample.CombSpace)) (Y := (ℕ)))
private theorem fact2GLRY2KALHGM : ¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factOSRRHYEQXR2J Shared01.fact7LYMPPBU43T3 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem fact66ZGM7ZY4V3B : TopologyByExample.LocalModels.Manifold false ℕ :=
  propLogicVXPYTCAQVOBL _ _ _ Shared01.factHOXYCXMPGV2K Shared01.factRSWT63ZE73VV (fun _ _ ↦ «conditional_rule.countable-discrete-implies-topological-manifold» (X := (ℕ)))
private theorem factHYCVWLLJRNH3 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact66ZGM7ZY4V3B Shared01.fact5LENA632WBRE (fun _ h2 ↦ «conditional_rule.strongly-connected-topological-manifold-implies-subsingleton» (X := (ℕ)) (h2 := h2))
private theorem factTGBDP6Y3S65X : ¬(TopologyByExample.StronglyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ factHYCVWLLJRNH3 («conditional_rule.sum-strongly-connected-summands» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factJKZBLNHGH6FZ : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.factAWDVYZ2Y7CAJ factTGBDP6Y3S65X (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factR7XMXHCQBXY4 : ¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.factAWDVYZ2Y7CAJ factTGBDP6Y3S65X (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factDO6HJWHH2TP7 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem factMAMG6PV54DBP : ParacompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
private theorem factBAEFOMECOV6L : ParacompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDO6HJWHH2TP7 factMAMG6PV54DBP («conditional_rule.sum-paracompact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factBF5IFNSHOOQV : ¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factBAEFOMECOV6L Shared01.factAWDVYZ2Y7CAJ Shared01.factDLIWOIMEYZOJ (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factNMX4NEEN7CGC : ¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factJKZBLNHGH6FZ (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factIJ7IG4OONF23 : ¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factZCA32737QEF6 Shared01.factDLIWOIMEYZOJ (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factXZF65KBQRIWT : ¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic7QSVW6JGK3EI _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factPN2FTHQXD7NN Shared01.fact3S65DDYYO3GP («conditional_rule.sum-discrete-crowded-symmetry» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factDA5WFXKDZEXX : ¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factXZF65KBQRIWT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factSKDJJUIUTXK5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factYVTRC3FWFYOI Shared01.factQKYQHGSQS6WJ Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
private theorem factQUN7E52KQ6RY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factDA5WFXKDZEXX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((OnePoint (ℕ)) ⊕ (ℕ))))
private theorem factPQCAVLLXETQS : ¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUJNPCPBCRKO5 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h680 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h679 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic2LR5MIIPGYPF (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) Shared01.factWDRCGIPUCJBF Shared01.factKBEQPFTFIFYF Shared01.fact7KL3QTTS64OP h680
    exact h679
private theorem fact5YUDBDNX7RN6 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factARFJEBTB6GZC Shared01.factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem factCUSIPY3ZYUYN : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact2NOGPH557VSM (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (OnePoint (ℕ))))
private theorem factG75YWITOGRFG : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factPN2FTHQXD7NN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem factN2IAFPAEFA6X : ¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ))) :=
  propLogicYIQJGPURAYZR _ _ _ _ Shared01.factTLLITFECCQSB Shared01.factGFJEFCLCHGM3 factG75YWITOGRFG (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (OnePoint (ℕ))))
private theorem factVGZMSQGGPGW7 : ¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factN2IAFPAEFA6X (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (OnePoint (ℕ))))
private theorem factGBZQVQWD4ABW : ¬(ContractibleSpace (OnePoint (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factCUSIPY3ZYUYN (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (OnePoint (ℕ))))
private theorem fact2TOBSAD5GCWQ : ¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ fact5YUDBDNX7RN6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (OnePoint (ℕ))))
private theorem factCC6BOWIER5WT : ¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ))) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factMFLQE2HNUPBX Shared01.factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact4RDKNYC3M7JH : ¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ))) :=
  propLogicHSOW4744KAQM _ _ factCC6BOWIER5WT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint (ℕ))))
private theorem factNLLSDMDMDYHE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ))) :=
  propLogicIILMPSK7RW6E _ _ _ Shared01.factNVYIPQICL32K Shared01.factPN2FTHQXD7NN (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact3MP3YI4O2VXT : TopologyByExample.AlmostDiscreteSpace (OnePoint (ℕ)) :=
  propLogicIQ732YAP4WTM _ _ _ Shared01.factRSWT63ZE73VV Shared01.fact4Z7JRZS7IMMT («conditional_rule.one-point-compactification-almost-discrete» (X := (ℕ)))
private theorem factHJGXSMVU53QK : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ fact3MP3YI4O2VXT (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (OnePoint (ℕ))))
private theorem factM6SNEO3MX4FY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ))) :=
  propLogicPO62FX7M2V75 _ _ _ factHJGXSMVU53QK factG75YWITOGRFG (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMCTCSG7SBOVM : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h708 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h708
private theorem fact4ZOLCIXNFMLQ : ¬(PreconnectedSpace (spESMLXNY24S4X)) :=
  have _h709 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h710 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factKEXJ3LQEVEJR : ¬(TopologyByExample.PathPreconnectedSpace (spESMLXNY24S4X)) :=
  have _h713 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h714 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factVQBN2G43KH7I : ¬(LocallyConnectedSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factM6SSXBQCQSMV : ¬(TopologyByExample.BiconnectedSpace (spESMLXNY24S4X)) :=
  propLogicHSOW4744KAQM _ _ fact4ZOLCIXNFMLQ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spESMLXNY24S4X)))
private theorem factWH5FMEWIBUR7 : ¬(TopologyByExample.HasDispersionPoint (spESMLXNY24S4X)) :=
  propLogicBTI3WTX5LYSO _ _ factM6SSXBQCQSMV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spESMLXNY24S4X)))
private theorem fact2LIIJB5ZYY4F : TopologyByExample.TotallyPathDisconnectedSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR Shared01.factV6SRVIS74AII («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factK7TMXUN6LZDM : ¬(TotallyDisconnectedSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact57KZT5RNBZF3 : ¬(TotallySeparatedSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factRDQC43STZSJ7 : ¬(ZeroDimensionalSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factODIIDN7NLFRL : ¬(TopologyByExample.ScatteredSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factEDIFDTS26HSX : ¬(DiscreteTopology (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factIR6ZG3ZSIAA3 : ¬(TopologyByExample.PunctiformSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factRBCHILA5IKYQ : TopologyByExample.HasCountableDispersionSet (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH Shared01.factHIGK3ZGWBAPV («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact2ZOZHWH2R4JG : ¬(ContractibleSpace (spESMLXNY24S4X)) :=
  propLogicHSOW4744KAQM _ _ factKEXJ3LQEVEJR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spESMLXNY24S4X)))
private theorem factZBONECHAS4EX : ¬(TopologyByExample.FixedPointProperty (spESMLXNY24S4X)) :=
  propLogicBTI3WTX5LYSO _ _ fact4ZOLCIXNFMLQ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spESMLXNY24S4X)))
private theorem factWQJKPTINC7EL : CompactSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factU7327HKGUHSV Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact4LVX5DVCDBDN : LocallyCompactSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXMTYVT6CG4BP Shared01.factVMBVCLNHS643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factPG4WRKF4PNBX : SigmaCompactSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQNTH2ULRXWBF Shared01.fact7IHJAARVWI4J («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factRBQNFUVBBDNY : ¬(TopologyByExample.NowhereLocallyCompactSpace (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factUJ6QETUU3ZMP : TopologyByExample.HasIsolatedPoint (spESMLXNY24S4X) :=
  propLogic6HVVHUFGWDES _ _ _ Shared01.factODWB56WWDZOA («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNDK3JCD7CCY : Nontrivial TopologyByExample.SineInsertionConstruction.Space := by
  have h753 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h753
private theorem factQEPCDKKASXOH : ¬(TopologyByExample.HomogeneousSpace (spESMLXNY24S4X)) :=
  have _h754 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h755 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factUV4KA7RV6MZG Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factST6XKC5MP2BF : ¬(TopologyByExample.BihomogeneousSpace (spESMLXNY24S4X)) :=
  propLogicHSOW4744KAQM _ _ factQEPCDKKASXOH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spESMLXNY24S4X)))
private theorem factEFX63MIMWJCK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spESMLXNY24S4X)) :=
  have _h760 : Nontrivial TopologyByExample.SineInsertionConstruction.Space := conditionWNDK3JCD7CCY
  have _h761 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicPAVYAJCRGYYI _ _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factHBQD4VHIGSBB Shared01.factUV4KA7RV6MZG Shared01.factZ3ROQCLJ63DT Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factRQJPCCW3DTM2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spESMLXNY24S4X)) :=
  propLogicHSOW4744KAQM _ _ factST6XKC5MP2BF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spESMLXNY24S4X)))
private theorem factJ6JDM2JGUZA3 : ¬(TopologyByExample.RigidSpace (spESMLXNY24S4X)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factWUC73AI5XDK7 : ¬(∃ o : LinearOrder (spESMLXNY24S4X), @OrderTopology (spESMLXNY24S4X) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.factU7327HKGUHSV Shared01.factDQORMFDCDOSA Shared01.factMVCELT3VKN66 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact3FKPP2OGLZAS : ¬(TopologyByExample.EmbeddableInRealLine (spESMLXNY24S4X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact7DZA7KDLBZFL : TopologyByExample.DimAtMostOneSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHOOOQU6SHXDD Shared01.fact5GHANZSUCI62 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factPR4UIAQGAYD4 : TopologyByExample.FiniteDimensionalSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYFHLBKVWAXRK Shared01.factJWC7VIN4CLB2 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factVPLK6OM5B7AQ : TopologyByExample.CountableDimensionalSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L Shared01.factXX2IP5AIBPUC («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact65YMOALMETPK : TopologyByExample.WeaklyInfiniteDimensionalSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 Shared01.factS7ZCFE72PA3K («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem fact4PG3CDGHL5TJ : TopologicalSpace.IsCompletelyMetrizableSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 Shared01.fact4NCCQX6AJKOT («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factCU53EVRZWJTP : TopologicalSpace.SeparableSpace (spESMLXNY24S4X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 Shared01.factHBQD4VHIGSBB («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (Bool)))
private theorem factOLJML4NKX7WX : ¬(PreconnectedSpace (spQ4QBMCMJL6FL)) :=
  have _h784 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h785 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factVCSCDN64CAYI : ¬(TopologyByExample.PathPreconnectedSpace (spQ4QBMCMJL6FL)) :=
  have _h788 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h789 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact7P6PEL7CPS5M : ¬(LocallyConnectedSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factQDLNG72KVBQU : ¬(TopologyByExample.BiconnectedSpace (spQ4QBMCMJL6FL)) :=
  propLogicHSOW4744KAQM _ _ factOLJML4NKX7WX (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spQ4QBMCMJL6FL)))
private theorem factKRLUVOHQVCGL : ¬(TopologyByExample.HasCountableDispersionSet (spQ4QBMCMJL6FL)) :=
  propLogicEORSNBC7IGRK _ _ _ factW47MI7WB5INN («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factCNOVZYYOVKEP : ¬(TopologyByExample.HasDispersionPoint (spQ4QBMCMJL6FL)) :=
  propLogicBTI3WTX5LYSO _ _ factKRLUVOHQVCGL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (spQ4QBMCMJL6FL)))
private theorem factRUFY2L3IF76Y : ¬(TopologyByExample.TotallyPathDisconnectedSpace (spQ4QBMCMJL6FL)) :=
  propLogicEORSNBC7IGRK _ _ _ factXLJ3L2467J5X («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact3V2YHTZ7B4Q4 : ¬(TotallyDisconnectedSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factRPIO77OZKGRY : ¬(TotallySeparatedSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact2YYKV5OYG3RK : ¬(ZeroDimensionalSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factU3TGUF2YTLOY : ¬(TopologyByExample.ScatteredSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factIXJ5IEZTV4QE : ¬(DiscreteTopology (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factS7T4RRPSBNTT : ¬(TopologyByExample.PunctiformSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factPJPERUEN2X4Q : ¬(ContractibleSpace (spQ4QBMCMJL6FL)) :=
  propLogicHSOW4744KAQM _ _ factVCSCDN64CAYI (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spQ4QBMCMJL6FL)))
private theorem factATT4MM37NZ6U : ¬(TopologyByExample.FixedPointProperty (spQ4QBMCMJL6FL)) :=
  propLogicBTI3WTX5LYSO _ _ factOLJML4NKX7WX (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spQ4QBMCMJL6FL)))
private theorem factQB23QDHZW7JV : ¬(CompactSpace (spQ4QBMCMJL6FL)) :=
  propLogicEORSNBC7IGRK _ _ _ factDELHFTICEYPB («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factQE6TRAQ4AN67 : LocallyCompactSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXMTYVT6CG4BP factCKTQB42TYS54 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factW6E25UWWWKFV : SigmaCompactSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQNTH2ULRXWBF factXATF7TALS4N2 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact26TUPUN2TAGF : ¬(TopologyByExample.NowhereLocallyCompactSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact2T2T3H7LUJJB : ¬(TopologyByExample.HasIsolatedPoint (spQ4QBMCMJL6FL)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factIPLULKJNM5WK factRQIO7XJEUXHS («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factLCQXCPMOIYM2 : ¬(TopologyByExample.HomogeneousSpace (spQ4QBMCMJL6FL)) :=
  have _h828 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h829 : Nonempty TopologyByExample.DisjointCubes := conditionSE34FIIAQID4
  propLogicQWYIEXF7PNPU _ _ _ Shared01.factKKRTZSTH62TP factTSXODFRPZPY2 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factPGDTYNCWBFUU : ¬(TopologyByExample.BihomogeneousSpace (spQ4QBMCMJL6FL)) :=
  propLogicHSOW4744KAQM _ _ factLCQXCPMOIYM2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQ4QBMCMJL6FL)))
private theorem factQJ5NUUGN374E : SecondCountableTopology (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP factSIITL33SLH53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factCO6I656V2RHC : ¬(TopologyByExample.OpenOrbitsSpace (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXTLI3Y5VMMOC («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact5WBZGR2TJBVE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQ4QBMCMJL6FL)) :=
  propLogicNDFIW4KYMVYV _ _ _ factQJ5NUUGN374E factCO6I656V2RHC (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spQ4QBMCMJL6FL)))
private theorem fact7ABM4HHTF4AT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQ4QBMCMJL6FL)) :=
  propLogicHSOW4744KAQM _ _ factPGDTYNCWBFUU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQ4QBMCMJL6FL)))
private theorem factYFLWW4RIEYFY : ¬(TopologyByExample.RigidSpace (spQ4QBMCMJL6FL)) :=
  propLogicYVBQRYXDBRBZ _ _ _ fact3L2QA5STF3QH («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factJVZL6VZ7PGNU : ¬(TopologyByExample.EmbeddableInRealLine (spQ4QBMCMJL6FL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ5HV37UYADWX : ¬(∃ o : LinearOrder (spQ4QBMCMJL6FL), @OrderTopology (spQ4QBMCMJL6FL) _ o.toPreorder) := by
  have h846 : (SecondCountableTopology (spQ4QBMCMJL6FL)) → (∃ o : LinearOrder (spQ4QBMCMJL6FL), @OrderTopology (spQ4QBMCMJL6FL) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spQ4QBMCMJL6FL)) := by
    clear * -
    let X : Type _ := spQ4QBMCMJL6FL
    intro h1 h2
    let : SecondCountableTopology (spQ4QBMCMJL6FL) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spQ4QBMCMJL6FL))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spQ4QBMCMJL6FL))
  have h843 : ¬(∃ o : LinearOrder (spQ4QBMCMJL6FL), @OrderTopology (spQ4QBMCMJL6FL) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spQ4QBMCMJL6FL)) (∃ o : LinearOrder (spQ4QBMCMJL6FL), @OrderTopology (spQ4QBMCMJL6FL) _ o.toPreorder) (SecondCountableTopology (spQ4QBMCMJL6FL)) factQJ5NUUGN374E factJVZL6VZ7PGNU h846
  exact h843
private theorem factH547IZRVK5QB : ¬(TopologyByExample.DimAtMostOneSpace (spQ4QBMCMJL6FL)) :=
  propLogicEORSNBC7IGRK _ _ _ factPIDSWR7QTTBQ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factFYX3NRYCILYA : ¬(TopologyByExample.FiniteDimensionalSpace (spQ4QBMCMJL6FL)) :=
  propLogicEORSNBC7IGRK _ _ _ factAHIGN36GEVGX («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factMHL5AFQYQT34 : TopologyByExample.CountableDimensionalSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJZN4CXPUAN5L factVDR4Q6OH43UO («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factQ4HSLGYO4WYC : TopologyByExample.WeaklyInfiniteDimensionalSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7B72PTGQDJF6 factK6QTLWC3AFYS («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factAGS4MSM5GNOL : TopologicalSpace.IsCompletelyMetrizableSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 factQXIZFXQCSVD2 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem factMLYERFRTJ4S3 : TopologicalSpace.SeparableSpace (spQ4QBMCMJL6FL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 factJE2JI3SF5VPB («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.DisjointCubes)))
private theorem fact75ZXBBDPLJV6 : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.fixedPointProperty
private theorem factKQNQL4FUIZ4E : PreconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact75ZXBBDPLJV6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factVYDDA2YADYYW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.isCompletelyMetrizableSpace
private theorem factJBLQRYRZNZW2 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factVYDDA2YADYYW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factDP7CR3IN4OOU : T2Space TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factJBLQRYRZNZW2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factEB2DJ2RXEE7Q : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.hasDispersionPoint
private theorem factY32SD5LD6UAK : TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEB2DJ2RXEE7Q (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factYVKK2PIKVZ5E : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_rigid
private theorem factKU5Q7UHN7EXC : ¬(Subsingleton TopologyByExample.ErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factYVKK2PIKVZ5E (fun _ ↦ «conditional_rule.subsingleton-implies-rigid» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factVQYO56SFI4O4 : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factY32SD5LD6UAK factKU5Q7UHN7EXC (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factLAJ2ZGDFRGLR : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factDP7CR3IN4OOU factVQYO56SFI4O4 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factM3FYSUVTPGJ3 : ¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factY32SD5LD6UAK factDP7CR3IN4OOU factKU5Q7UHN7EXC (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factOYFZKTLYPRJJ : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factY32SD5LD6UAK factDP7CR3IN4OOU (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factIXQGQE3VCZGW : ¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factKQNQL4FUIZ4E factKU5Q7UHN7EXC (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factGIPRB5FWSLUK : ¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIXQGQE3VCZGW (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factXMOWHRE3HPZV : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space := TopologyByExample.ErdosStar.separableSpace
private theorem factVQEOIOEXJKJG : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space ∧ TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factXMOWHRE3HPZV factVYDDA2YADYYW (fun _ _ ↦ «conditional_rule.conditions-imply-polish» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factECCVWTMKASHR : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) := TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
private theorem factTEEOJGG5QGBK : ¬(TopologyByExample.UltranormalSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factECCVWTMKASHR (fun _ ↦ «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factOE2T2MQ36JPK : ¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factVQEOIOEXJKJG factTEEOJGG5QGBK (fun h1 _ ↦ «conditional_rule.polish-zero-dimensional-implies-ultranormal» (X := (TopologyByExample.ErdosStar.Space)) (h1 := h1))
private theorem factHPKFHHFNQTFJ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factJBLQRYRZNZW2 factOE2T2MQ36JPK (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factFPKREL2CV2D7 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factECCVWTMKASHR (fun _ ↦ «conditional_rule.cw-complex-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factLNF4SVF7IKJR : ¬(DiscreteTopology TopologyByExample.ErdosStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFPKREL2CV2D7 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact7QJ2UU44KKCO : TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factDP7CR3IN4OOU factY32SD5LD6UAK (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factCPBQJXJ5KWTJ : TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEB2DJ2RXEE7Q (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact6NL4QZM4EQOU : ¬(ContractibleSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factLAJ2ZGDFRGLR (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factAYZJWQWQL22A : ¬(CompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factDP7CR3IN4OOU factY32SD5LD6UAK factKU5Q7UHN7EXC (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factBDVLRIQQOJVI : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogicVRXQJ3DJSTRX _ _ _ _ factDP7CR3IN4OOU factY32SD5LD6UAK factKU5Q7UHN7EXC (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factQOHQAVHLPGWG : ¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factBDVLRIQQOJVI (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factVEFRE7E76V6E : RegularSpace TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factJBLQRYRZNZW2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factW7GR3VWU5ILV : T1Space TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factDP7CR3IN4OOU (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factLECVXHE2AVHW : ¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space) :=
  propLogicW22LHGFPTENF _ _ _ _ _ factVEFRE7E76V6E factW7GR3VWU5ILV fact7QJ2UU44KKCO factOE2T2MQ36JPK (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factSAMQVJSQTMU2 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space :=
  propLogicVWKSLQRFF7X5 _ _ _ _ _ factKQNQL4FUIZ4E factDP7CR3IN4OOU fact7QJ2UU44KKCO factKU5Q7UHN7EXC (fun _ _ _ h4 ↦ «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)) (h4 := h4))
private theorem factX3KRZJEIISFV : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factKQNQL4FUIZ4E factW7GR3VWU5ILV factKU5Q7UHN7EXC (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact672ZOF4I63DW : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogicD64B6PB763CN _ _ _ _ factEB2DJ2RXEE7Q factW7GR3VWU5ILV factKU5Q7UHN7EXC (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factZYHHF4MHE6KB : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ fact672ZOF4I63DW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factUAEUZ2ZX6MIH : SecondCountableTopology TopologyByExample.ErdosStar.Space :=
  propLogicB6XQEAJICZUX _ _ _ factJBLQRYRZNZW2 factXMOWHRE3HPZV (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact75J35GEVU6S3 : BaireSpace TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVYDDA2YADYYW (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factBN3QNDTJ4HEQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space) :=
  propLogicQOILV35227B2 _ _ _ _ _ factKQNQL4FUIZ4E factUAEUZ2ZX6MIH fact75J35GEVU6S3 fact672ZOF4I63DW (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factT2CR6BP6JC5T : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact75ZXBBDPLJV6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factH3MCCTMOO32W : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factT2CR6BP6JC5T factKU5Q7UHN7EXC (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factWOINO362ZL3F : ¬(TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factECCVWTMKASHR (fun _ ↦ «conditional_rule.go-space-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIBTRJ33VKQ26 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := by
  have h932 : (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ErdosStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ErdosStar.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ErdosStar.Space)
    | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ErdosStar.Space)
  have h929 : ¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.ErdosStar.Space) (∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder) factWOINO362ZL3F h932
  exact h929
private theorem factXDOONONWQSRY : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factWOINO362ZL3F (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-go-space» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factCJLDZFCIEVG3 : ParacompactSpace TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factJBLQRYRZNZW2 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factSNXXAQASB4X3 : NormalSpace TopologyByExample.ErdosStar.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factCJLDZFCIEVG3 factDP7CR3IN4OOU (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factZVBYGNKF2AH3 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factSNXXAQASB4X3 factECCVWTMKASHR (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factVEH75ZFU2CBZ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space) :=
  propLogicHSOW4744KAQM _ _ factZVBYGNKF2AH3 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factONJUT3SUHRII : PerfectlyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogic2ONNXVYZFURY _ _ factJBLQRYRZNZW2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem factYXH6J4QDPJDV : CompletelyNormalSpace TopologyByExample.ErdosStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factONJUT3SUHRII (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosStar.Space)))
private theorem fact6WOJXJX7CPGN : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space) :=
  propLogicAWLGMXG4S3EI _ _ _ _ factUAEUZ2ZX6MIH factYXH6J4QDPJDV factECCVWTMKASHR (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2C6UM27ZPREQ : Nonempty TopologyByExample.ErdosStar.Space := by
  have h951 : Nonempty TopologyByExample.ErdosStar.Space := ⟨TopologyByExample.ErdosStar.tip⟩
  exact h951
private theorem fact53NOSVLW2DMA : ¬(PreconnectedSpace (spE7TNPIAH4NBH)) :=
  have _h950 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h952 : Nonempty TopologyByExample.ErdosStar.Space := condition2C6UM27ZPREQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factW7R54A7LQRBH : ¬(TopologyByExample.PathPreconnectedSpace (spE7TNPIAH4NBH)) :=
  have _h955 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h956 : Nonempty TopologyByExample.ErdosStar.Space := condition2C6UM27ZPREQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factGBYQMN677WL6 : ¬(LocallyConnectedSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKKRTZSTH62TP («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factITWGBM5TWL2H : ¬(TopologyByExample.BiconnectedSpace (spE7TNPIAH4NBH)) :=
  propLogicHSOW4744KAQM _ _ fact53NOSVLW2DMA (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (spE7TNPIAH4NBH)))
private theorem factWA5Z5QQCEADX : ¬(TopologyByExample.HasDispersionPoint (spE7TNPIAH4NBH)) :=
  propLogicBTI3WTX5LYSO _ _ factITWGBM5TWL2H (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (spE7TNPIAH4NBH)))
private theorem factYPAJHF4PPTVH : TopologyByExample.TotallyPathDisconnectedSpace (spE7TNPIAH4NBH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCW2LSKM4JQHR factOYFZKTLYPRJJ («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact6F4PN2FXKSAK : ¬(TotallyDisconnectedSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJIUE7I6OIGDZ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact6WEFGUZIRPEQ : ¬(TotallySeparatedSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAWRYIDTPCTX7 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factXW6APDASNS22 : ¬(ZeroDimensionalSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSFOY7CFT7Z7L («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factOJGBHSOXE3OO : ¬(TopologyByExample.ScatteredSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEUAVOGUMJNTK («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact23BIZMHLL2WC : ¬(DiscreteTopology (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact622PVBA4SBBF («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factMIDU2PWJPLCQ : ¬(TopologyByExample.PunctiformSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSEMMC6QQEHLR («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factTODSOYPHVMU7 : TopologyByExample.HasCountableDispersionSet (spE7TNPIAH4NBH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBL5ONLQSMEH factCPBQJXJ5KWTJ («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factFIRMUEQKQJIW : ¬(ContractibleSpace (spE7TNPIAH4NBH)) :=
  propLogicHSOW4744KAQM _ _ factW7R54A7LQRBH (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (spE7TNPIAH4NBH)))
private theorem factORDKFV6LZGRZ : ¬(TopologyByExample.FixedPointProperty (spE7TNPIAH4NBH)) :=
  propLogicBTI3WTX5LYSO _ _ fact53NOSVLW2DMA (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (spE7TNPIAH4NBH)))
private theorem factZY3X324G7G25 : ¬(CompactSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factAYZJWQWQL22A («conditional_rule.sum-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factL6OL7HTMIDRC : ¬(LocallyCompactSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factQOHQAVHLPGWG («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factLIU2DRCL3CTT : ¬(SigmaCompactSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factLECVXHE2AVHW («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem fact7U5MAN4IMQBD : ¬(TopologyByExample.NowhereLocallyCompactSpace (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJL2QIJHVGCFW («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factZEQMV24UD7YP : ¬(TopologyByExample.HasIsolatedPoint (spE7TNPIAH4NBH)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factIPLULKJNM5WK factX3KRZJEIISFV («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factGL2GYEE6THFM : ¬(TopologyByExample.HomogeneousSpace (spE7TNPIAH4NBH)) :=
  have _h995 : Nonempty TopologyByExample.SineInsertionConstruction.Space := conditionMCTCSG7SBOVM
  have _h996 : Nonempty TopologyByExample.ErdosStar.Space := condition2C6UM27ZPREQ
  propLogic2LQKFKYZ43WA _ _ _ _ _ Shared01.factXMTYVT6CG4BP factQOHQAVHLPGWG («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factSBDB3TJPAUPT : ¬(TopologyByExample.BihomogeneousSpace (spE7TNPIAH4NBH)) :=
  propLogicHSOW4744KAQM _ _ factGL2GYEE6THFM (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spE7TNPIAH4NBH)))
private theorem factS5XYMI67G4NF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spE7TNPIAH4NBH)) :=
  propLogicFFEJ52WUFNNL _ _ _ _ _ _ _ _ _ _ Shared01.factZUY77FSDSHP3 factXMOWHRE3HPZV Shared01.factXMTYVT6CG4BP factSAMQVJSQTMU2 Shared01.factBXU7VZ65J2CQ («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factKRIHTBB6UNN6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spE7TNPIAH4NBH)) :=
  propLogicHSOW4744KAQM _ _ factSBDB3TJPAUPT (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spE7TNPIAH4NBH)))
private theorem factSY3CCBGAY2M2 : ¬(TopologyByExample.RigidSpace (spE7TNPIAH4NBH)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factYVKK2PIKVZ5E («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factJQB3QFNQKACO : SecondCountableTopology (spE7TNPIAH4NBH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAUU37Q44PXNP factUAEUZ2ZX6MIH («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factEP2PCWAPHZCN : ¬(TopologyByExample.EmbeddableInRealLine (spE7TNPIAH4NBH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTPWDQDKYGIOL («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSJ4A4TOOHLLE : ¬(∃ o : LinearOrder (spE7TNPIAH4NBH), @OrderTopology (spE7TNPIAH4NBH) _ o.toPreorder) := by
  have h1011 : (SecondCountableTopology (spE7TNPIAH4NBH)) → (∃ o : LinearOrder (spE7TNPIAH4NBH), @OrderTopology (spE7TNPIAH4NBH) _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine (spE7TNPIAH4NBH)) := by
    clear * -
    let X : Type _ := spE7TNPIAH4NBH
    intro h1 h2
    let : SecondCountableTopology (spE7TNPIAH4NBH) := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine (spE7TNPIAH4NBH))
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine (spE7TNPIAH4NBH))
  have h1006 : ¬(∃ o : LinearOrder (spE7TNPIAH4NBH), @OrderTopology (spE7TNPIAH4NBH) _ o.toPreorder) := propLogic7P4VMALEVM6E (TopologyByExample.EmbeddableInRealLine (spE7TNPIAH4NBH)) (∃ o : LinearOrder (spE7TNPIAH4NBH), @OrderTopology (spE7TNPIAH4NBH) _ o.toPreorder) (SecondCountableTopology (spE7TNPIAH4NBH)) factJQB3QFNQKACO factEP2PCWAPHZCN h1011
  exact h1006
private theorem factB2GWXUVMDXCS : ¬(TopologyByExample.DimAtMostOneSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factVEH75ZFU2CBZ («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factQ6PTZCISGE3S : ¬(TopologyByExample.FiniteDimensionalSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factZVBYGNKF2AH3 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factR6NFLH23ZW6T : ¬(TopologyByExample.CountableDimensionalSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ fact6WOJXJX7CPGN («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factCFJBE2YNZCPX : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (spE7TNPIAH4NBH)) :=
  propLogicEORSNBC7IGRK _ _ _ factECCVWTMKASHR («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factCU3336MFBOC4 : TopologicalSpace.IsCompletelyMetrizableSpace (spE7TNPIAH4NBH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDWUIPDWQWU43 factVYDDA2YADYYW («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
private theorem factVC36OU42MROH : TopologicalSpace.SeparableSpace (spE7TNPIAH4NBH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZUY77FSDSHP3 factXMOWHRE3HPZV («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.ErdosStar.Space)))
-- 1100000000000100010000000000000: product(product(hilbert-cube, rational-tangent-disc), comb-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (PreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (TopologyByExample.PathPreconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(LocallyConnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BiconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallyDisconnectedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TotallySeparatedSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(DiscreteTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.PunctiformSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (ContractibleSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.FixedPointProperty (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(CompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(LocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (SigmaCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HasIsolatedPoint (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.RigidSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(∃ o : LinearOrder (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), @OrderTopology (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)))) := ⟨factKFNN6LRBN423, factE5J7LTOBBGG3, factAUQHNI24KTRL, fact5RJRWTHUTMPZ, fact7F2OXVDGH3GA, factUZUGZOKI7OJS, factRXFL6LEJHFBK, factJNNEYY2CKTZW, factPLY6N46EIUF2, fact5CUI36F3JUTJ, factPFYIQYNXKWMI, factN25DCYBHR5GG, factMGGTLMJFSGRX, factAWXGFRIB2NGM, factZNEV2THCJ77L, factOO3272YRD6YT, factHYVYQE4F2DV3, fact62GISCDS4H2L, fact5TEJKHGZ5SD2, factTEOOMIEAPS5H, factWK63A7J6GQFT, fact5YJP2ORB7GXV, factDOLEKRQMLZB4, factZO3MFMNKV5GM, factT6BVMASH4ST7, factUX2IT3BXZJIC, factFVRBSSMDCIIH, factOJC5KNG763FY, factELVJWMUEVWF4, fact5LYWEYWMRKIZ, factOY27DV7NEMJ3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)) = (fun i ↦ (139267 : Nat).testBit i.val) :=
  Core.mk_realises 139267 (dec_true factKFNN6LRBN423) (dec_true factE5J7LTOBBGG3) (dec_false factAUQHNI24KTRL) (dec_false fact5RJRWTHUTMPZ) (dec_false fact7F2OXVDGH3GA) (dec_false factUZUGZOKI7OJS) (dec_false factRXFL6LEJHFBK) (dec_false factJNNEYY2CKTZW) (dec_false factPLY6N46EIUF2) (dec_false fact5CUI36F3JUTJ) (dec_false factPFYIQYNXKWMI) (dec_false factN25DCYBHR5GG) (dec_false factMGGTLMJFSGRX) (dec_true factAWXGFRIB2NGM) (dec_false factZNEV2THCJ77L) (dec_false factOO3272YRD6YT) (dec_false factHYVYQE4F2DV3) (dec_true fact62GISCDS4H2L) (dec_false fact5TEJKHGZ5SD2) (dec_false factTEOOMIEAPS5H) (dec_false factWK63A7J6GQFT) (dec_false fact5YJP2ORB7GXV) (dec_false factDOLEKRQMLZB4) (dec_false factZO3MFMNKV5GM) (dec_false factT6BVMASH4ST7) (dec_false factUX2IT3BXZJIC) (dec_false factFVRBSSMDCIIH) (dec_false factOJC5KNG763FY) (dec_false factELVJWMUEVWF4) (dec_false fact5LYWEYWMRKIZ) (dec_false factOY27DV7NEMJ3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (139267 : Nat).testBit i.val) :=
  ⟨(((ℕ → unitInterval) × (TopologyByExample.RationalTangentDisc)) × (TopologyByExample.CombSpace)), inferInstance, ⟨factKLKAVNXB4CQ6, fact5Y3VBGSWFOZM⟩, realises14⟩
-- 0010000000000000000000000000011: sum(disjoint-cubes, irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨factNYPKFLRR45XR, fact4BFZTJBYWEQK, factWXDHSAJFEMQU, factRT6RV5Y2AK27, factAXRFNWZ6HNYO, factTIZWCBHI7FNG, fact5S2RCK3GLRR2, factZKBTLLRC4WSR, factQVHQQFGFRHFV, factPQBJ7OG5S245, factA5QHMTAFWSK5, factOZTTZ4NLS43Y, factPMANYXTZMBM4, factMUJYIS5RHT5T, fact3PJRBOAPQ3HM, factUQ4KTB3JWTDI, fact5MSWHLURGXG4, factRDJCCJ6TF7JV, factYKM5T35MEDMI, factAUCM3UK2CVAY, factVPW3DRRJTP2B, factATDMOCCJN64W, factEJFK2SYRTLZK, factGUNWXIHZ7D75, factPO3A2MCZJEO5, factFWZJIJ4SKKBW, factNY2XYIV7XBAU, fact32AA4ST7E7SN, factGXSFZQ336UPG, factYVC4DQ4O6Y6D, factQZH3XB6AJP6T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  Core.mk_realises 1610612740 (dec_false factNYPKFLRR45XR) (dec_false fact4BFZTJBYWEQK) (dec_true factWXDHSAJFEMQU) (dec_false factRT6RV5Y2AK27) (dec_false factAXRFNWZ6HNYO) (dec_false factTIZWCBHI7FNG) (dec_false fact5S2RCK3GLRR2) (dec_false factZKBTLLRC4WSR) (dec_false factQVHQQFGFRHFV) (dec_false factPQBJ7OG5S245) (dec_false factA5QHMTAFWSK5) (dec_false factOZTTZ4NLS43Y) (dec_false factPMANYXTZMBM4) (dec_false factMUJYIS5RHT5T) (dec_false fact3PJRBOAPQ3HM) (dec_false factUQ4KTB3JWTDI) (dec_false fact5MSWHLURGXG4) (dec_false factRDJCCJ6TF7JV) (dec_false factYKM5T35MEDMI) (dec_false factAUCM3UK2CVAY) (dec_false factVPW3DRRJTP2B) (dec_false factATDMOCCJN64W) (dec_false factEJFK2SYRTLZK) (dec_false factGUNWXIHZ7D75) (dec_false factPO3A2MCZJEO5) (dec_false factFWZJIJ4SKKBW) (dec_false factNY2XYIV7XBAU) (dec_false fact32AA4ST7E7SN) (dec_false factGXSFZQ336UPG) (dec_true factYVC4DQ4O6Y6D) (dec_true factQZH3XB6AJP6T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610612740 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨factTU7G7PI4HRUL, fact5R62WWTO45FE⟩, realises58⟩
-- 0010000000000000010000000000011: sum(disjoint-cubes, rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨factFNOTE4ODQUZU, factTREHUVXWP2RF, factJKU53FC4ODVI, factOQOLBT2AKU7Y, factHGREKNCS2SKD, factYH6TSGXIBWDV, factSEMCKEP3ZUZA, factBU4KWFJAETXL, factQQD4LRV44BDQ, factX4J4ZC3PQBVM, factYDJUNG4QLEUA, factJZ6RUAEWZSUQ, factHIE27ZP53DZT, factMLELNSI4MM7Z, fact5D4H4KM2SCOM, fact3DCA4O6ZV6HC, factMZYEEAQUGD3B, factR2D3563BUURY, factJOS3FDLVDQ7N, factVPBZ556DZLSD, factVUZ5X7TQR56U, factRF4QUVEI2RUA, factJLHK7VPEJGUL, factHUZMWTORHL2X, factXTT7PIWYD7IQ, factIVH4KU6ILMUN, factAYCVHSUK7WU3, factBLR2ZPAPR46U, factHI7AZY5M6YAM, fact4DGLGRPCZ63N, fact4EH24BX3WGSY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  Core.mk_realises 1610743812 (dec_false factFNOTE4ODQUZU) (dec_false factTREHUVXWP2RF) (dec_true factJKU53FC4ODVI) (dec_false factOQOLBT2AKU7Y) (dec_false factHGREKNCS2SKD) (dec_false factYH6TSGXIBWDV) (dec_false factSEMCKEP3ZUZA) (dec_false factBU4KWFJAETXL) (dec_false factQQD4LRV44BDQ) (dec_false factX4J4ZC3PQBVM) (dec_false factYDJUNG4QLEUA) (dec_false factJZ6RUAEWZSUQ) (dec_false factHIE27ZP53DZT) (dec_false factMLELNSI4MM7Z) (dec_false fact5D4H4KM2SCOM) (dec_false fact3DCA4O6ZV6HC) (dec_false factMZYEEAQUGD3B) (dec_true factR2D3563BUURY) (dec_false factJOS3FDLVDQ7N) (dec_false factVPBZ556DZLSD) (dec_false factVUZ5X7TQR56U) (dec_false factRF4QUVEI2RUA) (dec_false factJLHK7VPEJGUL) (dec_false factHUZMWTORHL2X) (dec_false factXTT7PIWYD7IQ) (dec_false factIVH4KU6ILMUN) (dec_false factAYCVHSUK7WU3) (dec_false factBLR2ZPAPR46U) (dec_false factHI7AZY5M6YAM) (dec_true fact4DGLGRPCZ63N) (dec_true fact4EH24BX3WGSY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610743812 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨factQ7AHXLPHKXAQ, factUGCI6RCKOBJK⟩, realises60⟩
-- 0010000000000000110000000000011: disjoint-cubes
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(PreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DisjointCubes)) ∧ (LocallyConnectedSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes)) ∧ (¬(TotallySeparatedSpace TopologyByExample.DisjointCubes)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes)) ∧ (¬(DiscreteTopology TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes)) ∧ (¬(ContractibleSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.DisjointCubes)) ∧ (¬(CompactSpace TopologyByExample.DisjointCubes)) ∧ (LocallyCompactSpace TopologyByExample.DisjointCubes) ∧ (SigmaCompactSpace TopologyByExample.DisjointCubes) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes)) ∧ (¬(∃ o : LinearOrder TopologyByExample.DisjointCubes, @OrderTopology TopologyByExample.DisjointCubes _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes)) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes) := ⟨factFKMFTUCON76R, fact4UI7TFB4A3BD, factTSXODFRPZPY2, factXRAE7RCFKFQS, fact5LEFOIIOINSU, factXLJ3L2467J5X, factXUYJ7VII3Y5L, factHKBVUC6DAICI, factRRR6LTGC7CET, factM7XKETGJGVRD, factYDNLSLNBEIYL, factJSCTRSV455DV, factW47MI7WB5INN, factU3IEZ25KF57P, factZZUWYNKJUK56, factDELHFTICEYPB, factCKTQB42TYS54, factXATF7TALS4N2, factBN4SIB7LAATO, factRQIO7XJEUXHS, factOOTWKO7POM5D, factDE4SIM6NSLPH, factJWJYYD42FMSO, factY2WBFIPMFMWB, fact3L2QA5STF3QH, fact7ZUVUA57HQF3, factJ4J7R2CM7GK4, factPIDSWR7QTTBQ, factAHIGN36GEVGX, factVDR4Q6OH43UO, factK6QTLWC3AFYS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.DisjointCubes) = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  Core.mk_realises 1610809348 (dec_false factFKMFTUCON76R) (dec_false fact4UI7TFB4A3BD) (dec_true factTSXODFRPZPY2) (dec_false factXRAE7RCFKFQS) (dec_false fact5LEFOIIOINSU) (dec_false factXLJ3L2467J5X) (dec_false factXUYJ7VII3Y5L) (dec_false factHKBVUC6DAICI) (dec_false factRRR6LTGC7CET) (dec_false factM7XKETGJGVRD) (dec_false factYDNLSLNBEIYL) (dec_false factJSCTRSV455DV) (dec_false factW47MI7WB5INN) (dec_false factU3IEZ25KF57P) (dec_false factZZUWYNKJUK56) (dec_false factDELHFTICEYPB) (dec_true factCKTQB42TYS54) (dec_true factXATF7TALS4N2) (dec_false factBN4SIB7LAATO) (dec_false factRQIO7XJEUXHS) (dec_false factOOTWKO7POM5D) (dec_false factDE4SIM6NSLPH) (dec_false factJWJYYD42FMSO) (dec_false factY2WBFIPMFMWB) (dec_false fact3L2QA5STF3QH) (dec_false fact7ZUVUA57HQF3) (dec_false factJ4J7R2CM7GK4) (dec_false factPIDSWR7QTTBQ) (dec_false factAHIGN36GEVGX) (dec_true factVDR4Q6OH43UO) (dec_true factK6QTLWC3AFYS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809348 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DisjointCubes), inferInstance, ⟨factQXIZFXQCSVD2, factJE2JI3SF5VPB⟩, realises61⟩
-- 0010000000000000000100000000011: sum(sum(disjoint-cubes, finite-discrete), irrational-coordinate-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane))) := ⟨factUUQ6GM7FZE7D, factRUF7NROZJCUF, factPY4MSP4P7G4J, fact6ARGB3QJTPYJ, factHVG6I5TBSFY4, fact7IQOZPUSIA5Z, factON2KXT2MJF5L, fact4KT7QCRUHR72, factL63ND25WK3VL, fact2YE2QLV6YCYK, factZPJLGAB4UKOS, fact5FRTLI7A426B, fact24CCCUI24WAW, fact2I3YE4PL6DEH, fact3HRG4JWOTDGE, factD6CR37YUFN4Z, factG7KNZS6JXRI6, factC7G2DBX42E4W, fact5Z4MDEPRRQ3C, factNF4BQVHN22EV, factMZQASZIRVWTA, factYAHNNDANVAC7, factAFA5CBDYBA2Y, factJG5IX42J2QCF, factSIIKUJE2BIPQ, factYVGYWJYTVMHM, factU3V5C2GHFU5S, factNQ6DJGO3RAPT, fact4XNIMUPVMZJC, fact76N3RCLKXBQK, factQMPBSH7CAYUN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)) = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  Core.mk_realises 1611137028 (dec_false factUUQ6GM7FZE7D) (dec_false factRUF7NROZJCUF) (dec_true factPY4MSP4P7G4J) (dec_false fact6ARGB3QJTPYJ) (dec_false factHVG6I5TBSFY4) (dec_false fact7IQOZPUSIA5Z) (dec_false factON2KXT2MJF5L) (dec_false fact4KT7QCRUHR72) (dec_false factL63ND25WK3VL) (dec_false fact2YE2QLV6YCYK) (dec_false factZPJLGAB4UKOS) (dec_false fact5FRTLI7A426B) (dec_false fact24CCCUI24WAW) (dec_false fact2I3YE4PL6DEH) (dec_false fact3HRG4JWOTDGE) (dec_false factD6CR37YUFN4Z) (dec_false factG7KNZS6JXRI6) (dec_false factC7G2DBX42E4W) (dec_false fact5Z4MDEPRRQ3C) (dec_true factNF4BQVHN22EV) (dec_false factMZQASZIRVWTA) (dec_false factYAHNNDANVAC7) (dec_false factAFA5CBDYBA2Y) (dec_false factJG5IX42J2QCF) (dec_false factSIIKUJE2BIPQ) (dec_false factYVGYWJYTVMHM) (dec_false factU3V5C2GHFU5S) (dec_false factNQ6DJGO3RAPT) (dec_false fact4XNIMUPVMZJC) (dec_true fact76N3RCLKXBQK) (dec_true factQMPBSH7CAYUN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611137028 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.IrrationalCoordinatePlane)), inferInstance, ⟨factSRGWE7NF3DQK, factLKEWID2UFF3F⟩, realises64⟩
-- 0010000000000000010100000000011: sum(sum(disjoint-cubes, finite-discrete), rational-tangent-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(PreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (LocallyConnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.BiconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasDispersionPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(DiscreteTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.PunctiformSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(ContractibleSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FixedPointProperty (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(CompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (SigmaCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.HasIsolatedPoint (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.RigidSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), @OrderTopology (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)))) ∧ (TopologyByExample.CountableDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc))) := ⟨factQBZU5OW2T5MO, fact3S7LJ3FZXRR5, factEZKAWP6ZMH5V, factGBDIKSF73EKN, factGXDGOJU4EK3V, factXEN5XRHAR25J, factCH3U4QTQM5CA, fact6ZJNOKP5JFTY, factXABQUIAYHLB3, factSCABIZVZBP2N, factNXOQQDQP5UUM, factZKQBZRG5RGUQ, factFRHJP3TV6QEY, fact2YFIE7SH3EYP, factZN74UHYLB664, factE6VL4EXM5U2I, factQ744D6LUQ6GV, factCTOIKIHFTJA6, fact27WUZMXKDR3H, factPDBCIYBCSZ6V, fact7XIMXYZTEDET, fact6YXALK2RSNNU, factRW6YQ3UWBONG, factRNFUVKFK4DEX, factLS27XZDX3QI6, factLGZKSHXCTRE3, factLF27FQTHFMLC, factTQ47DC4LKUDU, factF7JSYXFFRVPZ, factISFT5BFDEVIX, factQQ5VEMWTTR4H⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)) = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  Core.mk_realises 1611268100 (dec_false factQBZU5OW2T5MO) (dec_false fact3S7LJ3FZXRR5) (dec_true factEZKAWP6ZMH5V) (dec_false factGBDIKSF73EKN) (dec_false factGXDGOJU4EK3V) (dec_false factXEN5XRHAR25J) (dec_false factCH3U4QTQM5CA) (dec_false fact6ZJNOKP5JFTY) (dec_false factXABQUIAYHLB3) (dec_false factSCABIZVZBP2N) (dec_false factNXOQQDQP5UUM) (dec_false factZKQBZRG5RGUQ) (dec_false factFRHJP3TV6QEY) (dec_false fact2YFIE7SH3EYP) (dec_false factZN74UHYLB664) (dec_false factE6VL4EXM5U2I) (dec_false factQ744D6LUQ6GV) (dec_true factCTOIKIHFTJA6) (dec_false fact27WUZMXKDR3H) (dec_true factPDBCIYBCSZ6V) (dec_false fact7XIMXYZTEDET) (dec_false fact6YXALK2RSNNU) (dec_false factRW6YQ3UWBONG) (dec_false factRNFUVKFK4DEX) (dec_false factLS27XZDX3QI6) (dec_false factLGZKSHXCTRE3) (dec_false factLF27FQTHFMLC) (dec_false factTQ47DC4LKUDU) (dec_false factF7JSYXFFRVPZ) (dec_true factISFT5BFDEVIX) (dec_true factQQ5VEMWTTR4H)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611268100 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DisjointCubes) ⊕ (Bool)) ⊕ (TopologyByExample.RationalTangentDisc)), inferInstance, ⟨factPDA6K2XSW4GY, factFGHBJI527AI3⟩, realises66⟩
-- 0010000000000000110100000000011: sum(disjoint-cubes, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(PreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(ContractibleSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DisjointCubes) ⊕ (Bool)), @OrderTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) := ⟨factZXDHTQ7AQDWG, fact5O4ZZJ7C5M4K, factP4KW7IC4J5UW, factHDSVRWBKMTKY, factXXCG2WK2UBX6, factRKJ5FFQDCN6H, factFP67PO7CQHJ7, factE46ZYPRE2RFC, factJKBCAKN56BXP, factMYIY2KZ2IMWX, factU3TJLSMKTYUL, factGBMBJVOKXTOL, factJFCIPY6DWXHN, factWR4CFEOBQQEU, factJDQHUSNSQWUH, factUWM2BKN6HKT3, factCJ2DWVTASYT4, fact2KPEDI2XYZD7, factAD5BAUZYTVDG, factVZIG3OCGYD6H, factJOULVTESTGDH, factT2OTT5VDRVZG, fact5PFFE2FH2AC2, factICBYLLYUGFHW, factTN74GZENGVUO, factUNL7CHDBGOLZ, factAGZBZD3PRUA2, factUOETRSBTGNBJ, factSLTHKJDRBDXQ, factUTW3O3PHFRSW, factRIPAPHSGKFAY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.DisjointCubes) ⊕ (Bool)) = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  Core.mk_realises 1611333636 (dec_false factZXDHTQ7AQDWG) (dec_false fact5O4ZZJ7C5M4K) (dec_true factP4KW7IC4J5UW) (dec_false factHDSVRWBKMTKY) (dec_false factXXCG2WK2UBX6) (dec_false factRKJ5FFQDCN6H) (dec_false factFP67PO7CQHJ7) (dec_false factE46ZYPRE2RFC) (dec_false factJKBCAKN56BXP) (dec_false factMYIY2KZ2IMWX) (dec_false factU3TJLSMKTYUL) (dec_false factGBMBJVOKXTOL) (dec_false factJFCIPY6DWXHN) (dec_false factWR4CFEOBQQEU) (dec_false factJDQHUSNSQWUH) (dec_false factUWM2BKN6HKT3) (dec_true factCJ2DWVTASYT4) (dec_true fact2KPEDI2XYZD7) (dec_false factAD5BAUZYTVDG) (dec_true factVZIG3OCGYD6H) (dec_false factJOULVTESTGDH) (dec_false factT2OTT5VDRVZG) (dec_false fact5PFFE2FH2AC2) (dec_false factICBYLLYUGFHW) (dec_false factTN74GZENGVUO) (dec_false factUNL7CHDBGOLZ) (dec_false factAGZBZD3PRUA2) (dec_false factUOETRSBTGNBJ) (dec_false factSLTHKJDRBDXQ) (dec_true factUTW3O3PHFRSW) (dec_true factRIPAPHSGKFAY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1611333636 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DisjointCubes) ⊕ (Bool)), inferInstance, ⟨factAIHNPKNP4HRU, factANFSSFQBHETQ⟩, realises68⟩
-- 1100000000001111110000000001111: comb-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (PreconnectedSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace) ∧ (¬(LocallyConnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BiconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasDispersionPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.CombSpace)) ∧ (¬(TotallySeparatedSpace TopologyByExample.CombSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace)) ∧ (¬(DiscreteTopology TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace)) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace) ∧ (ContractibleSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.CombSpace) ∧ (CompactSpace TopologyByExample.CombSpace) ∧ (LocallyCompactSpace TopologyByExample.CombSpace) ∧ (SigmaCompactSpace TopologyByExample.CombSpace) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CombSpace)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace) := ⟨Shared01.fact2B2YZ4FBU24H, Shared01.factZBN6AVXZRLEP, Shared01.factDZ6VV4LZVOMY, Shared01.factBWUKENG2DZLC, Shared01.factT5W5P7WMRTIE, Shared01.fact4DEJJBYF3GYA, Shared01.factZ5UWYR3SIGEA, Shared01.fact4UW7C6AQJIKL, Shared01.factQS6AUBSVE5MO, Shared01.factUXBKG6CXA2ZR, Shared01.factU4LOY3RJIWU3, Shared01.factEZSX6IJH7QXB, Shared01.factKKKO7XUVCIYP, Shared01.factDYWTJPNPX6NG, Shared01.factSYZGJNJHQAX7, Shared01.factQYXZBQYYA5PO, Shared01.factAHCI5FDWO6DS, Shared01.factLKYMJGTJ3BH2, Shared01.factK2UO2IWZZCW6, Shared01.factAASJN4OWOGP5, Shared01.factJU6ORPKVGYHM, factS7KS5KMT2HMH, fact7XCY5DW4GZJM, fact7K3GYRYUTX2T, Shared01.fact2Z52AN6GOSPH, Shared01.factJHDUQGS74DS6, Shared01.factYFH4NIZ2WQP3, Shared01.factKVJTNGSLP4CB, Shared01.factJK32BAIFUFZJ, Shared01.factLKU56JW3M7VW, factSXZZWI3MCDUN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.CombSpace) = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  Core.mk_realises 2013523971 (dec_true Shared01.fact2B2YZ4FBU24H) (dec_true Shared01.factZBN6AVXZRLEP) (dec_false Shared01.factDZ6VV4LZVOMY) (dec_false Shared01.factBWUKENG2DZLC) (dec_false Shared01.factT5W5P7WMRTIE) (dec_false Shared01.fact4DEJJBYF3GYA) (dec_false Shared01.factZ5UWYR3SIGEA) (dec_false Shared01.fact4UW7C6AQJIKL) (dec_false Shared01.factQS6AUBSVE5MO) (dec_false Shared01.factUXBKG6CXA2ZR) (dec_false Shared01.factU4LOY3RJIWU3) (dec_false Shared01.factEZSX6IJH7QXB) (dec_true Shared01.factKKKO7XUVCIYP) (dec_true Shared01.factDYWTJPNPX6NG) (dec_true Shared01.factSYZGJNJHQAX7) (dec_true Shared01.factQYXZBQYYA5PO) (dec_true Shared01.factAHCI5FDWO6DS) (dec_true Shared01.factLKYMJGTJ3BH2) (dec_false Shared01.factK2UO2IWZZCW6) (dec_false Shared01.factAASJN4OWOGP5) (dec_false Shared01.factJU6ORPKVGYHM) (dec_false factS7KS5KMT2HMH) (dec_false fact7XCY5DW4GZJM) (dec_false fact7K3GYRYUTX2T) (dec_false Shared01.fact2Z52AN6GOSPH) (dec_false Shared01.factJHDUQGS74DS6) (dec_false Shared01.factYFH4NIZ2WQP3) (dec_true Shared01.factKVJTNGSLP4CB) (dec_true Shared01.factJK32BAIFUFZJ) (dec_true Shared01.factLKU56JW3M7VW) (dec_true factSXZZWI3MCDUN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013523971 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CombSpace), inferInstance, ⟨Shared01.fact2TC6EJBQUBTF, Shared01.factRAFJHQKEUDSR⟩, realises124⟩
-- 0000000000001000110100000001111: sum(comb-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(PreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CombSpace) ⊕ (ℕ)), @OrderTopology ((TopologyByExample.CombSpace) ⊕ (ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.CombSpace) ⊕ (ℕ)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.CombSpace) ⊕ (ℕ))) := ⟨factYE5O45F7PGX5, factR725ONY7KGSQ, factAEDFB7LQU4Z2, factHWVSWTJD7NXY, factLXSJ3C5SEWL4, factACUY6KADF2PO, factTRUHSKLNCWBZ, factLNFXRMBTQ44B, factZ7ZQ5E34OEJI, factMYMXOO45DIPR, fact5QTWU2E2X7RV, fact3V4L7VPNA76S, factOEOTQUOBIPIT, factAKLI2R4RHEFS, factWAB2BFYFY32V, factZ6SYNXZVIV2Z, fact4CM2P2IUXGBT, factWW3N6ISKNISM, factVDYARQPJ6EUX, fact6TVXYS3KYRZE, factISENLCD3MS7Q, factCDFKBN6FW2G7, factJJX4X3RIKRBD, fact6GMMP3YKUADI, factXFXHLMPRDVCO, fact5JL2TWUUDZVR, factGFVWQPMVAYQH, factCYYK7WT66ICM, factENQS3JBCVMDC, factFHHXLJI6I7TA, factMAEANOWUKHSS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.CombSpace) ⊕ (ℕ)) = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  Core.mk_realises 2013990912 (dec_false factYE5O45F7PGX5) (dec_false factR725ONY7KGSQ) (dec_false factAEDFB7LQU4Z2) (dec_false factHWVSWTJD7NXY) (dec_false factLXSJ3C5SEWL4) (dec_false factACUY6KADF2PO) (dec_false factTRUHSKLNCWBZ) (dec_false factLNFXRMBTQ44B) (dec_false factZ7ZQ5E34OEJI) (dec_false factMYMXOO45DIPR) (dec_false fact5QTWU2E2X7RV) (dec_false fact3V4L7VPNA76S) (dec_true factOEOTQUOBIPIT) (dec_false factAKLI2R4RHEFS) (dec_false factWAB2BFYFY32V) (dec_false factZ6SYNXZVIV2Z) (dec_true fact4CM2P2IUXGBT) (dec_true factWW3N6ISKNISM) (dec_false factVDYARQPJ6EUX) (dec_true fact6TVXYS3KYRZE) (dec_false factISENLCD3MS7Q) (dec_false factCDFKBN6FW2G7) (dec_false factJJX4X3RIKRBD) (dec_false fact6GMMP3YKUADI) (dec_false factXFXHLMPRDVCO) (dec_false fact5JL2TWUUDZVR) (dec_false factGFVWQPMVAYQH) (dec_true factCYYK7WT66ICM) (dec_true factENQS3JBCVMDC) (dec_true factFHHXLJI6I7TA) (dec_true factMAEANOWUKHSS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2013990912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CombSpace) ⊕ (ℕ)), inferInstance, ⟨factU25QN5JAIXR6, factR3JWZF4AQTVS⟩, realises136⟩
-- 0000011111011000110100000111111: sum(one-point-compactification(discrete-naturals), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(PreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(ContractibleSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace ((OnePoint (ℕ)) ⊕ (ℕ)))) ∧ (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) := ⟨fact2GLRY2KALHGM, factJKZBLNHGH6FZ, Shared01.fact3YB4BDHPK7TU, factR7XMXHCQBXY4, factBF5IFNSHOOQV, Shared01.factVWOYLOAGXUM6, Shared01.factOSRRHYEQXR2J, Shared01.factCBQ7TFXV7OEG, Shared01.factWDRCGIPUCJBF, Shared01.factAWDVYZ2Y7CAJ, Shared01.fact7LYMPPBU43T3, Shared01.fact6EMHM6R5ADSH, Shared01.factY2IOVTKXEIDO, factNMX4NEEN7CGC, factIJ7IG4OONF23, Shared01.factDLIWOIMEYZOJ, Shared01.factTWZUSZ2CBNCQ, Shared01.factAQ6LS4BNMSKJ, Shared01.factKAOLUCBXMVRF, Shared01.fact3GBY52X4JPVK, factXZF65KBQRIWT, factDA5WFXKDZEXX, factSKDJJUIUTXK5, factQUN7E52KQ6RY, factPQCAVLLXETQS, factUJNPCPBCRKO5, Shared01.factZCA32737QEF6, Shared01.factX6PKPOXCCO2Y, Shared01.factXLQGURAMWDRZ, Shared01.factR5AVA5LCXQYV, Shared01.factVRYZNRSDMI34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((OnePoint (ℕ)) ⊕ (ℕ)) = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  Core.mk_realises 2114657248 (dec_false fact2GLRY2KALHGM) (dec_false factJKZBLNHGH6FZ) (dec_false Shared01.fact3YB4BDHPK7TU) (dec_false factR7XMXHCQBXY4) (dec_false factBF5IFNSHOOQV) (dec_true Shared01.factVWOYLOAGXUM6) (dec_true Shared01.factOSRRHYEQXR2J) (dec_true Shared01.factCBQ7TFXV7OEG) (dec_true Shared01.factWDRCGIPUCJBF) (dec_true Shared01.factAWDVYZ2Y7CAJ) (dec_false Shared01.fact7LYMPPBU43T3) (dec_true Shared01.fact6EMHM6R5ADSH) (dec_true Shared01.factY2IOVTKXEIDO) (dec_false factNMX4NEEN7CGC) (dec_false factIJ7IG4OONF23) (dec_false Shared01.factDLIWOIMEYZOJ) (dec_true Shared01.factTWZUSZ2CBNCQ) (dec_true Shared01.factAQ6LS4BNMSKJ) (dec_false Shared01.factKAOLUCBXMVRF) (dec_true Shared01.fact3GBY52X4JPVK) (dec_false factXZF65KBQRIWT) (dec_false factDA5WFXKDZEXX) (dec_false factSKDJJUIUTXK5) (dec_false factQUN7E52KQ6RY) (dec_false factPQCAVLLXETQS) (dec_true factUJNPCPBCRKO5) (dec_true Shared01.factZCA32737QEF6) (dec_true Shared01.factX6PKPOXCCO2Y) (dec_true Shared01.factXLQGURAMWDRZ) (dec_true Shared01.factR5AVA5LCXQYV) (dec_true Shared01.factVRYZNRSDMI34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114657248 : Nat).testBit i.val) :=
  ⟨((OnePoint (ℕ)) ⊕ (ℕ)), inferInstance, ⟨Shared01.factXPFJ3HT7GN76, Shared01.fact2D6PAETS5VQN⟩, realises171⟩
-- 0000011111011001110100000111111: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(PreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (OnePoint (ℕ)))) ∧ (¬(LocallyConnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BiconnectedSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.HasDispersionPoint (OnePoint (ℕ)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallyDisconnectedSpace (OnePoint (ℕ))) ∧ (TotallySeparatedSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (¬(DiscreteTopology (OnePoint (ℕ)))) ∧ (TopologyByExample.PunctiformSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ))) ∧ (¬(ContractibleSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FixedPointProperty (OnePoint (ℕ)))) ∧ (CompactSpace (OnePoint (ℕ))) ∧ (LocallyCompactSpace (OnePoint (ℕ))) ∧ (SigmaCompactSpace (OnePoint (ℕ))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ)))) ∧ (TopologyByExample.HasIsolatedPoint (OnePoint (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.RigidSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ))) ∧ (TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ))) ∧ (TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ))) := ⟨fact5YUDBDNX7RN6, factCUSIPY3ZYUYN, Shared01.factIEUOMISJKKDM, factN2IAFPAEFA6X, factVGZMSQGGPGW7, Shared01.factTLHBEMTC7YVR, Shared01.factARFJEBTB6GZC, Shared01.factYXF56QD6F3VE, Shared01.factMKPW5XQMTYOX, Shared01.factMFLQE2HNUPBX, Shared01.factPN2FTHQXD7NN, Shared01.factNKLMP4BJLK7Z, Shared01.factPEULGKFQDCFQ, factGBZQVQWD4ABW, fact2TOBSAD5GCWQ, Shared01.factTLLITFECCQSB, Shared01.factH7343SK6NUTW, Shared01.factA3X2JY4JT74H, Shared01.factJH233TVO7HYH, Shared01.factH77ULC77DMHQ, factCC6BOWIER5WT, fact4RDKNYC3M7JH, factNLLSDMDMDYHE, factM6SNEO3MX4FY, Shared01.factSYRQ2SVY3MWV, Shared01.factLOMBIWWD4ENB, Shared01.factIGRGQUIEWV2Y, Shared01.factTQ6OAF7PQ67I, Shared01.factAGRDPTRTZ7RO, Shared01.factKJGLG433DHP4, Shared01.factYXYGYFNYPN64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  Core.mk_realises 2114690016 (dec_false fact5YUDBDNX7RN6) (dec_false factCUSIPY3ZYUYN) (dec_false Shared01.factIEUOMISJKKDM) (dec_false factN2IAFPAEFA6X) (dec_false factVGZMSQGGPGW7) (dec_true Shared01.factTLHBEMTC7YVR) (dec_true Shared01.factARFJEBTB6GZC) (dec_true Shared01.factYXF56QD6F3VE) (dec_true Shared01.factMKPW5XQMTYOX) (dec_true Shared01.factMFLQE2HNUPBX) (dec_false Shared01.factPN2FTHQXD7NN) (dec_true Shared01.factNKLMP4BJLK7Z) (dec_true Shared01.factPEULGKFQDCFQ) (dec_false factGBZQVQWD4ABW) (dec_false fact2TOBSAD5GCWQ) (dec_true Shared01.factTLLITFECCQSB) (dec_true Shared01.factH7343SK6NUTW) (dec_true Shared01.factA3X2JY4JT74H) (dec_false Shared01.factJH233TVO7HYH) (dec_true Shared01.factH77ULC77DMHQ) (dec_false factCC6BOWIER5WT) (dec_false fact4RDKNYC3M7JH) (dec_false factNLLSDMDMDYHE) (dec_false factM6SNEO3MX4FY) (dec_false Shared01.factSYRQ2SVY3MWV) (dec_true Shared01.factLOMBIWWD4ENB) (dec_true Shared01.factIGRGQUIEWV2Y) (dec_true Shared01.factTQ6OAF7PQ67I) (dec_true Shared01.factAGRDPTRTZ7RO) (dec_true Shared01.factKJGLG433DHP4) (dec_true Shared01.factYXYGYFNYPN64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2114690016 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨Shared01.factLN4MM4DWQVO4, Shared01.fact233J6M3KDARZ⟩, realises175⟩
-- 0000010000001001110100000001111: sum(arcless-hereditarily-decomposable-continuum, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)))) ∧ (TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool))) := ⟨fact4ZOLCIXNFMLQ, factKEXJ3LQEVEJR, factVQBN2G43KH7I, factM6SSXBQCQSMV, factWH5FMEWIBUR7, fact2LIIJB5ZYY4F, factK7TMXUN6LZDM, fact57KZT5RNBZF3, factRDQC43STZSJ7, factODIIDN7NLFRL, factEDIFDTS26HSX, factIR6ZG3ZSIAA3, factRBCHILA5IKYQ, fact2ZOZHWH2R4JG, factZBONECHAS4EX, factWQJKPTINC7EL, fact4LVX5DVCDBDN, factPG4WRKF4PNBX, factRBQNFUVBBDNY, factUJ6QETUU3ZMP, factQEPCDKKASXOH, factST6XKC5MP2BF, factEFX63MIMWJCK, factRQJPCCW3DTM2, factJ6JDM2JGUZA3, factWUC73AI5XDK7, fact3FKPP2OGLZAS, fact7DZA7KDLBZFL, factPR4UIAQGAYD4, factVPLK6OM5B7AQ, fact65YMOALMETPK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)) = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  Core.mk_realises 2014023712 (dec_false fact4ZOLCIXNFMLQ) (dec_false factKEXJ3LQEVEJR) (dec_false factVQBN2G43KH7I) (dec_false factM6SSXBQCQSMV) (dec_false factWH5FMEWIBUR7) (dec_true fact2LIIJB5ZYY4F) (dec_false factK7TMXUN6LZDM) (dec_false fact57KZT5RNBZF3) (dec_false factRDQC43STZSJ7) (dec_false factODIIDN7NLFRL) (dec_false factEDIFDTS26HSX) (dec_false factIR6ZG3ZSIAA3) (dec_true factRBCHILA5IKYQ) (dec_false fact2ZOZHWH2R4JG) (dec_false factZBONECHAS4EX) (dec_true factWQJKPTINC7EL) (dec_true fact4LVX5DVCDBDN) (dec_true factPG4WRKF4PNBX) (dec_false factRBQNFUVBBDNY) (dec_true factUJ6QETUU3ZMP) (dec_false factQEPCDKKASXOH) (dec_false factST6XKC5MP2BF) (dec_false factEFX63MIMWJCK) (dec_false factRQJPCCW3DTM2) (dec_false factJ6JDM2JGUZA3) (dec_false factWUC73AI5XDK7) (dec_false fact3FKPP2OGLZAS) (dec_true fact7DZA7KDLBZFL) (dec_true factPR4UIAQGAYD4) (dec_true factVPLK6OM5B7AQ) (dec_true fact65YMOALMETPK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2014023712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (Bool)), inferInstance, ⟨fact4PG3CDGHL5TJ, factCU53EVRZWJTP⟩, realises198⟩
-- 0000000000000000110000000000011: sum(arcless-hereditarily-decomposable-continuum, disjoint-cubes)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)))) ∧ (TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes))) := ⟨factOLJML4NKX7WX, factVCSCDN64CAYI, fact7P6PEL7CPS5M, factQDLNG72KVBQU, factCNOVZYYOVKEP, factRUFY2L3IF76Y, fact3V2YHTZ7B4Q4, factRPIO77OZKGRY, fact2YYKV5OYG3RK, factU3TGUF2YTLOY, factIXJ5IEZTV4QE, factS7T4RRPSBNTT, factKRLUVOHQVCGL, factPJPERUEN2X4Q, factATT4MM37NZ6U, factQB23QDHZW7JV, factQE6TRAQ4AN67, factW6E25UWWWKFV, fact26TUPUN2TAGF, fact2T2T3H7LUJJB, factLCQXCPMOIYM2, factPGDTYNCWBFUU, fact5WBZGR2TJBVE, fact7ABM4HHTF4AT, factYFLWW4RIEYFY, factQ5HV37UYADWX, factJVZL6VZ7PGNU, factH547IZRVK5QB, factFYX3NRYCILYA, factMHL5AFQYQT34, factQ4HSLGYO4WYC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)) = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  Core.mk_realises 1610809344 (dec_false factOLJML4NKX7WX) (dec_false factVCSCDN64CAYI) (dec_false fact7P6PEL7CPS5M) (dec_false factQDLNG72KVBQU) (dec_false factCNOVZYYOVKEP) (dec_false factRUFY2L3IF76Y) (dec_false fact3V2YHTZ7B4Q4) (dec_false factRPIO77OZKGRY) (dec_false fact2YYKV5OYG3RK) (dec_false factU3TGUF2YTLOY) (dec_false factIXJ5IEZTV4QE) (dec_false factS7T4RRPSBNTT) (dec_false factKRLUVOHQVCGL) (dec_false factPJPERUEN2X4Q) (dec_false factATT4MM37NZ6U) (dec_false factQB23QDHZW7JV) (dec_true factQE6TRAQ4AN67) (dec_true factW6E25UWWWKFV) (dec_false fact26TUPUN2TAGF) (dec_false fact2T2T3H7LUJJB) (dec_false factLCQXCPMOIYM2) (dec_false factPGDTYNCWBFUU) (dec_false fact5WBZGR2TJBVE) (dec_false fact7ABM4HHTF4AT) (dec_false factYFLWW4RIEYFY) (dec_false factQ5HV37UYADWX) (dec_false factJVZL6VZ7PGNU) (dec_false factH547IZRVK5QB) (dec_false factFYX3NRYCILYA) (dec_true factMHL5AFQYQT34) (dec_true factQ4HSLGYO4WYC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1610809344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.DisjointCubes)), inferInstance, ⟨factAGS4MSM5GNOL, factMLYERFRTJ4S3⟩, realises200⟩
-- 1001110000011010001000000000000: erdos-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (PreconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyConnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.BiconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TotallyDisconnectedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TotallySeparatedSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(DiscreteTopology TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.PunctiformSpace TopologyByExample.ErdosStar.Space) ∧ (TopologyByExample.HasCountableDispersionSet TopologyByExample.ErdosStar.Space) ∧ (¬(ContractibleSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space) ∧ (¬(CompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(SigmaCompactSpace TopologyByExample.ErdosStar.Space)) ∧ (TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ErdosStar.Space) ∧ (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ErdosStar.Space, @OrderTopology TopologyByExample.ErdosStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosStar.Space)) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space)) := ⟨factKQNQL4FUIZ4E, factLAJ2ZGDFRGLR, factM3FYSUVTPGJ3, factY32SD5LD6UAK, factEB2DJ2RXEE7Q, factOYFZKTLYPRJJ, factIXQGQE3VCZGW, factGIPRB5FWSLUK, factOE2T2MQ36JPK, factHPKFHHFNQTFJ, factLNF4SVF7IKJR, fact7QJ2UU44KKCO, factCPBQJXJ5KWTJ, fact6NL4QZM4EQOU, fact75ZXBBDPLJV6, factAYZJWQWQL22A, factQOHQAVHLPGWG, factLECVXHE2AVHW, factSAMQVJSQTMU2, factX3KRZJEIISFV, fact672ZOF4I63DW, factZYHHF4MHE6KB, factBN3QNDTJ4HEQ, factH3MCCTMOO32W, factYVKK2PIKVZ5E, factIBTRJ33VKQ26, factXDOONONWQSRY, factVEH75ZFU2CBZ, factZVBYGNKF2AH3, fact6WOJXJX7CPGN, factECCVWTMKASHR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.ErdosStar.Space) = (fun i ↦ (284729 : Nat).testBit i.val) :=
  Core.mk_realises 284729 (dec_true factKQNQL4FUIZ4E) (dec_false factLAJ2ZGDFRGLR) (dec_false factM3FYSUVTPGJ3) (dec_true factY32SD5LD6UAK) (dec_true factEB2DJ2RXEE7Q) (dec_true factOYFZKTLYPRJJ) (dec_false factIXQGQE3VCZGW) (dec_false factGIPRB5FWSLUK) (dec_false factOE2T2MQ36JPK) (dec_false factHPKFHHFNQTFJ) (dec_false factLNF4SVF7IKJR) (dec_true fact7QJ2UU44KKCO) (dec_true factCPBQJXJ5KWTJ) (dec_false fact6NL4QZM4EQOU) (dec_true fact75ZXBBDPLJV6) (dec_false factAYZJWQWQL22A) (dec_false factQOHQAVHLPGWG) (dec_false factLECVXHE2AVHW) (dec_true factSAMQVJSQTMU2) (dec_false factX3KRZJEIISFV) (dec_false fact672ZOF4I63DW) (dec_false factZYHHF4MHE6KB) (dec_false factBN3QNDTJ4HEQ) (dec_false factH3MCCTMOO32W) (dec_false factYVKK2PIKVZ5E) (dec_false factIBTRJ33VKQ26) (dec_false factXDOONONWQSRY) (dec_false factVEH75ZFU2CBZ) (dec_false factZVBYGNKF2AH3) (dec_false fact6WOJXJX7CPGN) (dec_false factECCVWTMKASHR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (284729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosStar.Space), inferInstance, ⟨factVYDDA2YADYYW, factXMOWHRE3HPZV⟩, realises235⟩
-- 0000010000001000000000000000000: sum(arcless-hereditarily-decomposable-continuum, erdos-star)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(PreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.BiconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HasDispersionPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space))) ∧ (¬(ContractibleSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)), @OrderTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) ∧ (¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)))) := ⟨fact53NOSVLW2DMA, factW7R54A7LQRBH, factGBYQMN677WL6, factITWGBM5TWL2H, factWA5Z5QQCEADX, factYPAJHF4PPTVH, fact6F4PN2FXKSAK, fact6WEFGUZIRPEQ, factXW6APDASNS22, factOJGBHSOXE3OO, fact23BIZMHLL2WC, factMIDU2PWJPLCQ, factTODSOYPHVMU7, factFIRMUEQKQJIW, factORDKFV6LZGRZ, factZY3X324G7G25, factL6OL7HTMIDRC, factLIU2DRCL3CTT, fact7U5MAN4IMQBD, factZEQMV24UD7YP, factGL2GYEE6THFM, factSBDB3TJPAUPT, factS5XYMI67G4NF, factKRIHTBB6UNN6, factSY3CCBGAY2M2, factSJ4A4TOOHLLE, factEP2PCWAPHZCN, factB2GWXUVMDXCS, factQ6PTZCISGE3S, factR6NFLH23ZW6T, factCFJBE2YNZCPX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false fact53NOSVLW2DMA) (dec_false factW7R54A7LQRBH) (dec_false factGBYQMN677WL6) (dec_false factITWGBM5TWL2H) (dec_false factWA5Z5QQCEADX) (dec_true factYPAJHF4PPTVH) (dec_false fact6F4PN2FXKSAK) (dec_false fact6WEFGUZIRPEQ) (dec_false factXW6APDASNS22) (dec_false factOJGBHSOXE3OO) (dec_false fact23BIZMHLL2WC) (dec_false factMIDU2PWJPLCQ) (dec_true factTODSOYPHVMU7) (dec_false factFIRMUEQKQJIW) (dec_false factORDKFV6LZGRZ) (dec_false factZY3X324G7G25) (dec_false factL6OL7HTMIDRC) (dec_false factLIU2DRCL3CTT) (dec_false fact7U5MAN4IMQBD) (dec_false factZEQMV24UD7YP) (dec_false factGL2GYEE6THFM) (dec_false factSBDB3TJPAUPT) (dec_false factS5XYMI67G4NF) (dec_false factKRIHTBB6UNN6) (dec_false factSY3CCBGAY2M2) (dec_false factSJ4A4TOOHLLE) (dec_false factEP2PCWAPHZCN) (dec_false factB2GWXUVMDXCS) (dec_false factQ6PTZCISGE3S) (dec_false factR6NFLH23ZW6T) (dec_false factCFJBE2YNZCPX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SineInsertionConstruction.Space) ⊕ (TopologyByExample.ErdosStar.Space)), inferInstance, ⟨factCU3336MFBOC4, factVC36OU42MROH⟩, realises248⟩
end TopologyByExample.Slices.PolishSpaces.Witnesses
