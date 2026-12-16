/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Bases
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardCubeValues
import TopologyByExample.Cardinals.StandardProducts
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
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityOnlyMainClosures
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CozeroComplements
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PowerGroups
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 13 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spNDDZU6HLF4RL := (ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))
private noncomputable abbrev spAY3PAKRXPY7Z := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev spN7S2X4ENSZ7X := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev spA4FWBCTC777V := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)
private noncomputable abbrev spHW7DMOUQZ34B := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spZ3XAA6INL26A := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev spYJLSRBWGIRQ2 := TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp5RW5WBUUN5QC := (TopologyByExample.FortTwoToC.Space) × (Circle × Circle)
private noncomputable abbrev spFDLGQ5EFXHPT := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev spOIGZXUV4XO5H := (ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNZYWXCMMEWBN : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h4 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h4
private theorem factTSADKTPZPLDG : ¬(Finite (spOIGZXUV4XO5H)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h5 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factMT23OTBMR23R : ¬(Countable (spOIGZXUV4XO5H)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factJBQ354MC2JTQ : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem factNFJEIV4FL3DE : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factJBQ354MC2JTQ (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem factHP2GIV53O3EJ : Cardinal.mk (spOIGZXUV4XO5H) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZAWA42PZE7XQ factNFJEIV4FL3DE (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem factLEZGJUTPU5RL : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem factSTZ2TY3C7PXN : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factLEZGJUTPU5RL factNFJEIV4FL3DE (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem factZCUJ7HMDWALP : TopologyByExample.WeightAtMostContinuum (spOIGZXUV4XO5H) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4QQPIY6UIRTA factSTZ2TY3C7PXN (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact6ESMR4ZZB3A4 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem factG4L2PA3CEEAO : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ fact6ESMR4ZZB3A4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factZVTYKAK4BPUG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factG4L2PA3CEEAO (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factWRKU4QAOQZYV : ¬(TopologicalSpace.MetrizableSpace (spOIGZXUV4XO5H)) :=
  have _h24 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h25 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicEORSNBC7IGRK _ _ _ factZVTYKAK4BPUG («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25L45DGMX2DC : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem factRQWWNN64G6XQ : ¬(TopologicalSpace.SeparableSpace (spOIGZXUV4XO5H)) :=
  have _h28 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ fact25L45DGMX2DC («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factTO7ACK5Q5NNA : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact7AEU4P6ZA7XE : ¬(∀ S : Set (Set (spOIGZXUV4XO5H)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h31 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factTO7ACK5Q5NNA («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact75D5P5ATGIPP : FirstCountableTopology (spOIGZXUV4XO5H) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factRNSTAMWE3J3H factLEZGJUTPU5RL (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact264FXS2SSN5J : FrechetUrysohnSpace (spOIGZXUV4XO5H) :=
  propLogic2ONNXVYZFURY _ _ fact75D5P5ATGIPP (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spOIGZXUV4XO5H)))
private theorem factZM5NWOKWOZWT : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factLEZGJUTPU5RL (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factO3XMAKSM6N3D : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factZM5NWOKWOZWT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factJ34LEBWGSMP3 : SequentialSpace (spOIGZXUV4XO5H) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factRNSTAMWE3J3H factO3XMAKSM6N3D («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factGX4TWQBOZW6L : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factO3XMAKSM6N3D (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factXIGNBARM4E2D : TopologyByExample.CountablyTightSpace (spOIGZXUV4XO5H) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factUUCO5DOJGJFC factGX4TWQBOZW6L («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factJSLKMOQMDVCT : TopologyByExample.RadialSpace (spOIGZXUV4XO5H) :=
  propLogic2ONNXVYZFURY _ _ fact264FXS2SSN5J (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spOIGZXUV4XO5H)))
private theorem fact6A2IRNCT4F4Q : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem factZ6TIRKDOXGSC : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ fact6A2IRNCT4F4Q (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact7M4W5W6XZLV4 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factO3XMAKSM6N3D factZ6TIRKDOXGSC (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factIK7QTAZMKSM3 : SeqCompactSpace (spOIGZXUV4XO5H) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factFMHGCWFU3HG5 fact7M4W5W6XZLV4 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factYGWT3UKEEKSN : TopologyByExample.HasNontrivialConvergentSequence (spOIGZXUV4XO5H) :=
  have _h56 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h57 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factMCDGN2AYAOXJ : ¬(TopologyByExample.ContainsBetaNat (spOIGZXUV4XO5H)) :=
  propLogic2LID34P6SCUI _ _ factXIGNBARM4E2D (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spOIGZXUV4XO5H)))
private theorem fact6NI22PRXXQAV : ¬(PerfectlyNormalSpace (spOIGZXUV4XO5H)) :=
  have _h62 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factG4L2PA3CEEAO («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factSE2LEDIWO5IX : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem factHR3LNOVQXF4Z : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSE2LEDIWO5IX fact6ESMR4ZZB3A4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factP5GW6XYV6XF3 : ¬(TopologyByExample.HereditarilyParacompactSpace (spOIGZXUV4XO5H)) :=
  have _h67 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h68 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicYVBQRYXDBRBZ _ _ _ factHR3LNOVQXF4Z («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factYZ57ZZ7XK2E5 : ¬(CompletelyNormalSpace (spOIGZXUV4XO5H)) :=
  have _h71 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ fact6ESMR4ZZB3A4 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factY7Y5AQYP67FP : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ fact25L45DGMX2DC (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factP43MNHHMW4GL : ¬(TopologyByExample.HereditarilySeparableSpace (spOIGZXUV4XO5H)) :=
  have _h76 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h77 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicYVBQRYXDBRBZ _ _ _ factY7Y5AQYP67FP («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factNFXQWJSHIFZD : ¬(TopologyByExample.ScatteredSpace (spOIGZXUV4XO5H)) :=
  have _h80 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h81 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact2XXSTUQYTEVW : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem factJ7VEWPZC4DNL : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem factC3HTPCC2CR5R : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2XXSTUQYTEVW factJ7VEWPZC4DNL (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factKMH4MF24VNJB : ¬(ZeroDimensionalSpace (spOIGZXUV4XO5H)) :=
  have _h86 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h87 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicEORSNBC7IGRK _ _ _ factC3HTPCC2CR5R («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factP5ZAV6X5MVGV : ¬(ExtremallyDisconnected (spOIGZXUV4XO5H)) :=
  have _h90 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factMCOCMRDUM6R4 : ¬(TopologyByExample.FSpace (spOIGZXUV4XO5H)) :=
  have _h93 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h94 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMM2MMYTDM4FU : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h98 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h97 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact6ESMR4ZZB3A4 h98
  exact h97
private theorem factNGEM2UL6TR6P : ¬(∃ o : LinearOrder (spOIGZXUV4XO5H), @OrderTopology (spOIGZXUV4XO5H) _ o.toPreorder) :=
  have _h99 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h100 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicR6F25WCI4NXW _ _ _ _ _ fact6A2IRNCT4F4Q factMM2MMYTDM4FU («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factFEJ23636XISQ : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factTO7ACK5Q5NNA (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factGRYDXGZRTMKG : ¬(TopologyByExample.DyadicSpace (spOIGZXUV4XO5H)) :=
  have _h105 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h106 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicEORSNBC7IGRK _ _ _ factFEJ23636XISQ («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factO6UHTDKZZ5RV : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact37H53COEKIZS : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factO6UHTDKZZ5RV (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem factETWAXDX7JBKF : ¬(TopologyByExample.EberleinCompactSpace (spOIGZXUV4XO5H)) :=
  have _h111 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h112 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicEORSNBC7IGRK _ _ _ fact37H53COEKIZS («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factEZQN2TTIYFJS : ¬(TopologyByExample.CorsonCompactSpace (spOIGZXUV4XO5H)) :=
  have _h115 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h116 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicEORSNBC7IGRK _ _ _ factO6UHTDKZZ5RV («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factTYAFISLH4VDL : ¬(PreconnectedSpace (spOIGZXUV4XO5H)) :=
  have _h119 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h120 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factVI5W3L2FZS7E : CompactSpace (spOIGZXUV4XO5H) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV fact6A2IRNCT4F4Q (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factKBQJPNE7QQIL : T2Space (spOIGZXUV4XO5H) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST factSE2LEDIWO5IX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem factAZNMDPVMWOGN : ¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factREZOY6WGP7EC : ¬(Finite (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAZNMDPVMWOGN («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factO33SHRL6DN7D : ¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factXTORCMMAH47P : ¬(Countable (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factO33SHRL6DN7D («conditional_rule.sum-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factKOVPRFOR4KDD : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic42THJ6MRAORO _ _ Shared01.fact4OMJWGQB52JK Shared01.fact4OMJWGQB52JK (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
private theorem factCYGEF24FOZHU : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factM3H5PIHFB7P2 factKOVPRFOR4KDD («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factBNBXNEIPGHXX : Cardinal.mk (spA4FWBCTC777V) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ factCYGEF24FOZHU factKOVPRFOR4KDD («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factCXEEVLUD353C : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact35X5PUNVS27S Shared01.factHHU6G7QOPSUU («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factK3SGTTHIY5G5 : TopologyByExample.WeightAtMostContinuum (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factCXEEVLUD353C Shared01.factHHU6G7QOPSUU («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact7RGVJ4DYQS2D : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factKHA6OPQV2B6F : ¬(TopologicalSpace.MetrizableSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7RGVJ4DYQS2D («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factJD2OTRVZU7KU : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factTGINRJEPPBZW Shared01.factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
private theorem factCJBCYW36A2PX : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNGROP5SNKD6D factJD2OTRVZU7KU («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factLNDH7JFUMZGI : TopologicalSpace.SeparableSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factCJBCYW36A2PX factJD2OTRVZU7KU («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factA6ONBHORNXQS : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factJD2OTRVZU7KU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
private theorem fact3F3RJPXCZRHT : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV5VTJHSSN3P3 factA6ONBHORNXQS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factETSGOBYLCCA7 : ∀ S : Set (Set (spA4FWBCTC777V)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3F3RJPXCZRHT factA6ONBHORNXQS («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factA6JNWXPNA5SC : FirstCountableTopology (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factKYHRFZJUFH7A Shared01.factKYHRFZJUFH7A (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem factQQGU6IX4NZSF : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHEXU44SQF4N3 factA6JNWXPNA5SC («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factYVYGSNMIWYGC : FirstCountableTopology (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQQGU6IX4NZSF factA6JNWXPNA5SC («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factRCF2UBRK6JWS : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factA6JNWXPNA5SC (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact7OLA7GAZBWIP : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEQVGDS6AE6EQ factRCF2UBRK6JWS («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factVCVU3DEHSTPZ : FrechetUrysohnSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7OLA7GAZBWIP factRCF2UBRK6JWS («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factUWCDVKDFOE5X : SequentialSpace (Circle × Circle) :=
  propLogicHLWKQEN4ZIXX _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF Shared01.factKYHRFZJUFH7A Shared01.factWTZG65JWWGJQ («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem factZTHX7SYAQLHQ : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJX3FBDEXTSWK factUWCDVKDFOE5X («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factFUMXU2LBVYLE : SequentialSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZTHX7SYAQLHQ factUWCDVKDFOE5X («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact5QYCSIQXLGQL : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogicJV2H6D6THNJR _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF Shared01.factBCSK4AP5S37X Shared01.factBCSK4AP5S37X («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
private theorem factSAR2LU6A2SJV : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6XCIZ3EPA4N fact5QYCSIQXLGQL («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factUBIEIHXVTLGF : TopologyByExample.CountablyTightSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSAR2LU6A2SJV fact5QYCSIQXLGQL («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factFWOXBU5RFWVK : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic2ONNXVYZFURY _ _ factRCF2UBRK6JWS (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem factKVYQBK7XBNLG : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHFYORSRS3CG factFWOXBU5RFWVK («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factPZJYSSOYVBS5 : TopologyByExample.RadialSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKVYQBK7XBNLG factFWOXBU5RFWVK («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact5BGILKK75WWC : SeqCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factYQ4BY4LAWPVG Shared01.factYQ4BY4LAWPVG (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact34BFV4ETVMYT : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLC3GA4QODHDO fact5BGILKK75WWC («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factLZQV3F2MT24L : SeqCompactSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact34BFV4ETVMYT fact5BGILKK75WWC («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factKRVZJ66VBM6F : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact53JQRIGRQNJO : TopologyByExample.HasNontrivialConvergentSequence (spA4FWBCTC777V) :=
  propLogicVQRFM6QVM4GF _ _ _ factKRVZJ66VBM6F («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact3CVXQBE6SLET : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic2LID34P6SCUI _ _ fact5QYCSIQXLGQL (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Circle × Circle)))
private theorem factLCQGPYVHIUFU : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factVF3U2OJLET55 fact3CVXQBE6SLET («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factPUGV2FUTW5YL : ¬(TopologyByExample.ContainsBetaNat (spA4FWBCTC777V)) :=
  propLogicJZ4QQWTL2QRT _ _ _ factLCQGPYVHIUFU fact3CVXQBE6SLET («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factZMIH2WLE7WN7 : SecondCountableTopology Circle :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factIY3QLZ5QH3WA Shared01.factTGINRJEPPBZW (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem factTBFCN7MD3OTN : PerfectlyNormalSpace (Circle × Circle) :=
  propLogicD5XNTM54ZHI5 _ _ _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF Shared01.fact3PQXF2TLSPZ4 Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF Shared01.fact3PQXF2TLSPZ4 factZMIH2WLE7WN7 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem factAPVTLKG4PYVC : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact45O62BFZJKVS factTBFCN7MD3OTN («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factTDG3GUR2OFG5 : PerfectlyNormalSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAPVTLKG4PYVC factTBFCN7MD3OTN («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factXSQIRSDW6Z54 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factIY3QLZ5QH3WA Shared01.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem factGXJ2WBHOAUI2 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factXSQIRSDW6Z54 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem factDYE3EROOTYCQ : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3PCUU5SJFOXK factGXJ2WBHOAUI2 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factE5DO3VIKP2Q4 : TopologyByExample.HereditarilyParacompactSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDYE3EROOTYCQ factGXJ2WBHOAUI2 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2HJLSM4TBAII : CompletelyNormalSpace (Circle × Circle) :=
  propLogicOVQ5B3QYRHE2 _ _ factTBFCN7MD3OTN (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem factBMF2ERA6M5RY : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6HYWVTPH4SIL fact2HJLSM4TBAII («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factBY23PHH5UZUT : CompletelyNormalSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBMF2ERA6M5RY fact2HJLSM4TBAII («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factXS7DV5LX5DLF : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic6IKMPGDVYBQP _ _ _ Shared01.factQDQZJ7COMZLJ factZMIH2WLE7WN7 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem factITHNKTOW4QCM : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVT6NVYSTNPYD factXS7DV5LX5DLF («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factC4UFTLVYP3QL : TopologyByExample.HereditarilySeparableSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factITHNKTOW4QCM factXS7DV5LX5DLF («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factWPJ2D4Z62QGK : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factLA5IFMFCPBZC : ¬(TopologyByExample.ScatteredSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWPJ2D4Z62QGK («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factKWHE4XYOSCMQ : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factAGNVPMZCAOLA : ¬(ZeroDimensionalSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKWHE4XYOSCMQ («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factWWASHIW3DAYR : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factLNHGSLMAYXHE : ¬(ExtremallyDisconnected (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWWASHIW3DAYR («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factJSNK6NKBOZ7G : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factZQRMRABPIVSX : ¬(TopologyByExample.FSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJSNK6NKBOZ7G («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factQUKTAU4I5PUN : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factQM66LLGKDR23 : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := TopologyByExample.LocalOrder.torus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW23UWWG2WPIO : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := by
  have h255 : (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) := by
    clear * -
    let X : Type _ := Circle × Circle
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (Circle × Circle))
  have h254 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (Circle × Circle)) factQM66LLGKDR23 h255
  exact h254
private theorem fact44ZVLLZC572R : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factV64C2AT5MJKR factW23UWWG2WPIO («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factBZ7KFDKQPX77 : ¬(∃ o : LinearOrder (spA4FWBCTC777V), @OrderTopology (spA4FWBCTC777V) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQUKTAU4I5PUN Shared01.factV64C2AT5MJKR fact44ZVLLZC572R («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factWYVSDO3KVQFD : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factJGT6SIH2E5Z2 : ¬(TopologyByExample.DyadicSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factWYVSDO3KVQFD («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factZ6BNE2NRNS73 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact5KY5PMYLK2H3 : ¬(TopologyByExample.EberleinCompactSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZ6BNE2NRNS73 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact2L7QZT2Q3ZG2 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem factG5PY72K2GUFX : ¬(TopologyByExample.CorsonCompactSpace (spA4FWBCTC777V)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2L7QZT2Q3ZG2 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK2KBTH54XMGL : Nonempty TopologyByExample.DoubleArrow := by
  have h272 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6SNI6E32JZBN : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := by
  have h273 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  let : Nonempty TopologyByExample.DoubleArrow := h273
  have h271 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := inferInstance
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h276 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWDZH25TRUVHH : Nonempty (Circle × Circle) := by
  have h277 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h277
  have h278 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h278
  have h275 : Nonempty (Circle × Circle) := inferInstance
  exact h275
private theorem factXSACIW5XRNKA : ¬(PreconnectedSpace (spA4FWBCTC777V)) :=
  have _h274 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := condition6SNI6E32JZBN
  have _h279 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factF4DTN6UTWEYT : CompactSpace (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQUKTAU4I5PUN Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact3GY6Q5ODAYCE : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6RFMG6WABC4G Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact2VNTJ7GI2PAR : T2Space (spA4FWBCTC777V) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3GY6Q5ODAYCE Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem factUL7TWGIMOX2A : ¬(Finite (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factWTRUQMPML2ZO : ¬(Countable (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factLKEJNXFAXMWH : ¬(Cardinal.mk (spAY3PAKRXPY7Z) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCHOMW66S57IZ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factAOFD6ZDVUITE : ¬(TopologyByExample.WeightAtMostContinuum (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMYXNTAFF26FD («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factOLDWTKQFLM3C : ¬(TopologicalSpace.MetrizableSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factXSVLI6ZALX7S : ¬(TopologicalSpace.SeparableSpace (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRNY2WU6NYWYP («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factRXCJGDLF4RDW : ¬(∀ S : Set (Set (spAY3PAKRXPY7Z)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7G73HV75PJP2 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factQWAXXT37PTRS : ¬(FirstCountableTopology (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact4G6IDHIOHXVW («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factTVRMN6VSKHQ6 : FrechetUrysohnSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEQVGDS6AE6EQ Shared01.factKAJ3IT4ZEJ2M («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact4EI2VRYGLAFF : SequentialSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJX3FBDEXTSWK Shared01.fact3ZJHQ4RLGO45 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factZTYZW5BRXWVJ : TopologyByExample.CountablyTightSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6XCIZ3EPA4N Shared01.factRX3N37APHQEJ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact3ZXCIMC62FHM : TopologyByExample.RadialSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHFYORSRS3CG Shared01.fact36IUZHOPSGJH («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factDOXOBRWO7WNJ : SeqCompactSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLC3GA4QODHDO Shared01.factLG7IVIS3MV7U («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factWANURSAAMCPW : TopologyByExample.HasNontrivialConvergentSequence (spAY3PAKRXPY7Z) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factVZCFFYEK37DG : ¬(TopologyByExample.ContainsBetaNat (spAY3PAKRXPY7Z)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factVF3U2OJLET55 Shared01.factMJJA5JFN4W4P («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factZRXL2EMFN2J7 : ¬(PerfectlyNormalSpace (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPZRTE5PXUBPI («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factEX47SJAAC4A4 : ¬(TopologyByExample.HereditarilyParacompactSpace (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRY4KED2UHQQH («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factKYXICTCLZBYX : ¬(CompletelyNormalSpace (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFDJNCNBSCINI («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factJ3GUCBBCRYDL : ¬(TopologyByExample.HereditarilySeparableSpace (spAY3PAKRXPY7Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVSIMJV7P3MBH («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factRJAAJUW66GV4 : ¬(TopologyByExample.ScatteredSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factJ5EP7TSPUAPQ : ZeroDimensionalSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7VR2GSCPEPBW Shared01.factESWRAVVFAC3D («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact5ZXKEO4OHMTV : ¬(ExtremallyDisconnected (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factUXJBO23Z7SWA : ¬(TopologyByExample.FSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factY7B5ERNTLZPJ : ¬(∃ o : LinearOrder (spAY3PAKRXPY7Z), @OrderTopology (spAY3PAKRXPY7Z) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factJKHK3BGLW56W Shared01.factYTKKV7AVD4DS («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factYEJAZAFTOL2W : ¬(TopologyByExample.DyadicSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact2WSZXYRINBJ6 : ¬(TopologyByExample.EberleinCompactSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact6OUTKJ4KWKPI : ¬(TopologyByExample.CorsonCompactSpace (spAY3PAKRXPY7Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h345 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYGSSKC55WRCA : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := by
  have h344 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h344
  have h346 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  let : Nonempty TopologyByExample.FortTwoToC.Space := h346
  have h343 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  exact h343
private theorem factGP7PM6XRZGIS : ¬(PreconnectedSpace (spAY3PAKRXPY7Z)) :=
  have _h342 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  have _h347 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := conditionYGSSKC55WRCA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factMB5KSF7A4NRP : CompactSpace (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factJKHK3BGLW56W («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factPNIKQR24CJ6Z : T2Space (spAY3PAKRXPY7Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6RFMG6WABC4G Shared01.factV5KQBAL5PTXM («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factO7OL4SQN7GWN : ¬(Finite (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factR2JWNQE44GPX : ¬(Countable (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factWB4VM72CWSXD : Cardinal.mk (spN7S2X4ENSZ7X) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factM3H5PIHFB7P2 Shared01.fact7X4WIDNPUF67 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact7PBAP6QUQQQI : TopologyByExample.WeightAtMostContinuum (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact35X5PUNVS27S Shared01.factHYT7H5AF744G («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factJXV44EX5M76C : ¬(TopologicalSpace.MetrizableSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factRNP53K7S3BQK : ¬(TopologicalSpace.SeparableSpace (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factK3G3YNEQOSFV («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factHUR62X3JP2WK : ¬(∀ S : Set (Set (spN7S2X4ENSZ7X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXOVVW4L2YFEH («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factVQMDNUYJSPWG : ¬(FirstCountableTopology (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7DVJU5Q5B7LJ («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factHOQVAJDDQEJH : FrechetUrysohnSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEQVGDS6AE6EQ Shared01.factHJUGSN3LEIPW («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factTKPGZW4DX7MJ : SequentialSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJX3FBDEXTSWK Shared01.factN6AGRFY3Y64A («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factLQDMOZCZK66H : TopologyByExample.CountablyTightSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6XCIZ3EPA4N Shared01.factMDRBPZCJJEFE («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factDL4TCZIV6VRM : TopologyByExample.RadialSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHFYORSRS3CG Shared01.fact5STVS6CQE5AA («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact5HNYBS3SGADQ : SeqCompactSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLC3GA4QODHDO Shared01.factERZN7FI3T52G («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factICSUFKTFP7XR : TopologyByExample.HasNontrivialConvergentSequence (spN7S2X4ENSZ7X) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factTAUYYQ4OJZC4 : ¬(TopologyByExample.ContainsBetaNat (spN7S2X4ENSZ7X)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factVF3U2OJLET55 Shared01.fact4P5LRPGKQMPI («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factJ56JM3E57FVL : ¬(PerfectlyNormalSpace (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEJSJDG4FZTWW («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factFT4NKL26MQLJ : ¬(TopologyByExample.HereditarilyParacompactSpace (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRIEPW6GPUQLO («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factOCNNHCNKD6Q4 : ¬(CompletelyNormalSpace (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7R5TJZX6SMP3 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factT552KNCIVV5W : ¬(TopologyByExample.HereditarilySeparableSpace (spN7S2X4ENSZ7X)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBT2E64VTLJWZ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact2I35YPLKV5QS : ¬(TopologyByExample.ScatteredSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factATEV73UEAEKP : ZeroDimensionalSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7VR2GSCPEPBW Shared01.factP6NOIUMP6Q32 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factWHUN5BTFH3QR : ¬(ExtremallyDisconnected (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factF7MGV7CWEMFT : ¬(TopologyByExample.FSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factDSVU5UA2JPEL : ¬(∃ o : LinearOrder (spN7S2X4ENSZ7X), @OrderTopology (spN7S2X4ENSZ7X) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factV63OHN44EKMS Shared01.factX6ZB4RHMUJJZ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factTCZAJQIXCULQ : ¬(TopologyByExample.DyadicSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factV6HWLPJVR6IR : ¬(TopologyByExample.EberleinCompactSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factQS2AIT545TG7 : ¬(TopologyByExample.CorsonCompactSpace (spN7S2X4ENSZ7X)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33CIWE6LXOFH : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h411 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3YEPR6WA76EE : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := by
  have h410 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h410
  have h412 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h412
  have h409 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  exact h409
private theorem factWT7KCO5LFAFO : ¬(PreconnectedSpace (spN7S2X4ENSZ7X)) :=
  have _h408 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  have _h413 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := condition3YEPR6WA76EE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factQHLK4FNFXGWD : CompactSpace (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factV63OHN44EKMS («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem factNGDMJCX5YWXE : T2Space (spN7S2X4ENSZ7X) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6RFMG6WABC4G Shared01.factGYS4H66Z6SGM («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h422 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionW66KQV66WPCL : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := by
  have h423 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  let : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := h423
  have h421 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := inferInstance
  exact h421
private theorem fact5B7CYCDFBKAM : ¬(Finite (spNDDZU6HLF4RL)) :=
  have _h420 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h424 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem fact3EH3RY3VB2IW : ¬(Countable (spNDDZU6HLF4RL)) :=
  have _h427 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h428 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem fact2M57WBRWBN6Y : Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQAHRRFPIUSEZ Shared01.factM3H5PIHFB7P2 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factMXT5J2MQCVIC : Cardinal.mk (spNDDZU6HLF4RL) ≤ Cardinal.continuum :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factZAWA42PZE7XQ fact2M57WBRWBN6Y (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) (h1 := h1) (h2 := h2))
private theorem fact76I76DIG2WXH : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYLSRZDC6GL7L Shared01.fact35X5PUNVS27S («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factMEYYTPRJXKSE : TopologyByExample.WeightAtMostContinuum (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.fact4QQPIY6UIRTA fact76I76DIG2WXH (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factPXNI622KA53U : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factRQFIGS6OHXFI : ¬(TopologicalSpace.MetrizableSpace (spNDDZU6HLF4RL)) :=
  have _h441 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h442 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicAHF5TYLWUN4T _ _ _ factPXNI622KA53U («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factZDWTB4T36PAU : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factHHBXZ66SYPZS : ¬(TopologicalSpace.SeparableSpace (spNDDZU6HLF4RL)) :=
  have _h447 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicAHLBXSEGHYIE _ _ factZDWTB4T36PAU («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factSDVI4C4RWEDG : ¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3J6L3TXIJNFU («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact7XR56AJNMSMV : ¬(∀ S : Set (Set (spNDDZU6HLF4RL)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h452 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicAHLBXSEGHYIE _ _ factSDVI4C4RWEDG («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factOZMMLFBKR7RX : FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGGJ36F4VEAKO Shared01.factHEXU44SQF4N3 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact4B6WSKMGTQQD : FirstCountableTopology (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factRNSTAMWE3J3H factOZMMLFBKR7RX (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factKDBXA7RVLZZS : FrechetUrysohnSpace (spNDDZU6HLF4RL) :=
  propLogic2ONNXVYZFURY _ _ fact4B6WSKMGTQQD (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spNDDZU6HLF4RL)))
private theorem factPOWQHLYW52XT : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factXCM3CNSFADM4 («conditional_rule.alexandroff-duplicate-sequential» (X := (ℕ → Bool)))
private theorem fact36RE45RXN362 : SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factPOWQHLYW52XT Shared01.factJX3FBDEXTSWK («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact2URRD73NTXFM : SequentialSpace (spNDDZU6HLF4RL) :=
  propLogicHXJ4QTO7KPZN _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factRNSTAMWE3J3H fact36RE45RXN362 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factBOQP6K5LGGDF : TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIJJXE2CG42CZ Shared01.factE6XCIZ3EPA4N («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factW42RNNHSDJRA : TopologyByExample.CountablyTightSpace (spNDDZU6HLF4RL) :=
  propLogicPJJDVG3JYTP3 _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factUUCO5DOJGJFC factBOQP6K5LGGDF («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem fact4LCZ4C4FYEUB : TopologyByExample.RadialSpace (spNDDZU6HLF4RL) :=
  propLogic2ONNXVYZFURY _ _ factKDBXA7RVLZZS (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spNDDZU6HLF4RL)))
private theorem factD3TUEUQSNLIT : SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH2AHY6CG4IWW Shared01.factLC3GA4QODHDO («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factNJPGTPNLEUHT : SeqCompactSpace (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factFMHGCWFU3HG5 factD3TUEUQSNLIT (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factRLMODXH23MXU : TopologyByExample.HasNontrivialConvergentSequence (spNDDZU6HLF4RL) :=
  have _h477 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h478 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicLCZJEQRNWAJB _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factDMVZ5G3UPLRX : ¬(TopologyByExample.ContainsBetaNat (spNDDZU6HLF4RL)) :=
  propLogic2LID34P6SCUI _ _ factW42RNNHSDJRA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spNDDZU6HLF4RL)))
private theorem fact6OM2OODDIDNY : ¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factM4TM5SNPEIIX («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factYAF732X7YBZU : ¬(PerfectlyNormalSpace (spNDDZU6HLF4RL)) :=
  have _h485 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicAHLBXSEGHYIE _ _ fact6OM2OODDIDNY («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem fact3QOM6XVWJBDH : T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMTUEYHXTSV3W Shared01.fact6RFMG6WABC4G («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact6A4S24UG6SSZ : T2Space (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factE6LKLEVN3DST fact3QOM6XVWJBDH (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factY6CLND24OUO7 : ¬(CompletelyNormalSpace (spNDDZU6HLF4RL)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ fact6OM2OODDIDNY Shared01.fact5GLI347YJ3VN Shared01.factRNSTAMWE3J3H Shared01.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factGVMB4UFOC4O3 : ¬(TopologyByExample.HereditarilyParacompactSpace (spNDDZU6HLF4RL)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact6A4S24UG6SSZ factY6CLND24OUO7 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spNDDZU6HLF4RL)))
private theorem factEAFPI2ON3HDV : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNWYNY2YDFVHN («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factTHJH75WQOVCN : ¬(TopologyByExample.HereditarilySeparableSpace (spNDDZU6HLF4RL)) :=
  have _h498 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h499 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicJMRY2EAP4NAE _ _ _ factEAFPI2ON3HDV («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factFSLV64CLEMPI : ¬(TopologyByExample.ScatteredSpace (spNDDZU6HLF4RL)) :=
  have _h502 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h503 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factLVK72AYIGA2V : ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factC64RAF3DNLIU Shared01.fact7VR2GSCPEPBW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factQUYHWB7KO67K : ZeroDimensionalSpace (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factGEQMZFXENIYF factLVK72AYIGA2V (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factWHJIYF5SCH4Q : ¬(ExtremallyDisconnected (spNDDZU6HLF4RL)) :=
  have _h510 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factWQWLZUW5F3DK : ¬(TopologyByExample.FSpace (spNDDZU6HLF4RL)) :=
  have _h513 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h514 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicYFQ2TTAUALNW _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factPEM32QDMXOG7 : CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factWYYTXTCRNNG4 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factVWWD42ASR3DS : ¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factWYYTXTCRNNG4 Shared01.factPAPHR2ZFGNVD («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factLND2REBE7ARL : ¬(∃ o : LinearOrder (spNDDZU6HLF4RL), @OrderTopology (spNDDZU6HLF4RL) _ o.toPreorder) :=
  have _h521 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h522 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicWXDGQ5KDMBXU _ _ _ _ _ factPEM32QDMXOG7 factVWWD42ASR3DS («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factMYV2XRRF6XYW : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMRAG3HFSXI6Z («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact3PV4L5XFLQJ2 : ¬(TopologyByExample.DyadicSpace (spNDDZU6HLF4RL)) :=
  have _h527 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h528 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicAHF5TYLWUN4T _ _ _ factMYV2XRRF6XYW («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factIIYP3PY5YIEL : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factBWU66HYRIM5W : ¬(TopologyByExample.EberleinCompactSpace (spNDDZU6HLF4RL)) :=
  have _h533 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h534 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicAHF5TYLWUN4T _ _ _ factIIYP3PY5YIEL («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factKJK24DS5Y3VK : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem factVEW24KBTCNRX : ¬(TopologyByExample.CorsonCompactSpace (spNDDZU6HLF4RL)) :=
  have _h539 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h540 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicAHF5TYLWUN4T _ _ _ factKJK24DS5Y3VK («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factUJMXPQQIINGF : ¬(PreconnectedSpace (spNDDZU6HLF4RL)) :=
  have _h543 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h544 : Nonempty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)) := conditionW66KQV66WPCL
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factE6AC4U3U7LT3 : CompactSpace (spNDDZU6HLF4RL) :=
  propLogicILAKSUV5ZV37 _ _ _ Shared01.factD66FVHDWD7OV factPEM32QDMXOG7 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))
private theorem factJPFWDQWUN5SF : ¬(Finite (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHMWTACCG2DCK : ¬(Countable (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLTY5GTPOLVDJ : ¬(Cardinal.mk (spHW7DMOUQZ34B) ≤ Cardinal.continuum) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factMTANBL54VXXQ : ¬(TopologyByExample.WeightAtMostContinuum (spHW7DMOUQZ34B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLODGEFUCNRRO : ¬(TopologicalSpace.MetrizableSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factA5X2DLCJJ2S7 : ¬(TopologicalSpace.SeparableSpace (spHW7DMOUQZ34B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factJSSPOMJS2QUY : ¬(∀ S : Set (Set (spHW7DMOUQZ34B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factB7DGD7OPD5UL : ¬(FirstCountableTopology (spHW7DMOUQZ34B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7L6NHASSJHQK : FrechetUrysohnSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEQVGDS6AE6EQ Shared01.fact2F43EBUMJVVB («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3NAD5G4E73DH : SequentialSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJX3FBDEXTSWK Shared01.factDCC4QNC222MC («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factTIQFXB2BYARC : TopologyByExample.CountablyTightSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factE6XCIZ3EPA4N Shared01.factB5EROFDRKRVN («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQUWKX63ZZ6J7 : TopologyByExample.RadialSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVHFYORSRS3CG Shared01.factDW5VBLM4TWIX («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUHYOFGJZQ5XF : SeqCompactSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLC3GA4QODHDO Shared01.factYGZG7QJKMZ7F («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factY4QX5NARQPCN : TopologyByExample.HasNontrivialConvergentSequence (spHW7DMOUQZ34B) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factALNQPAASL7QN : ¬(TopologyByExample.ContainsBetaNat (spHW7DMOUQZ34B)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factVF3U2OJLET55 Shared01.fact6OWNHUPOCXLM («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factG62DQUPXMQVW : ¬(PerfectlyNormalSpace (spHW7DMOUQZ34B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQRL6OW2WIKZJ : TopologyByExample.HereditarilyParacompactSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3PCUU5SJFOXK Shared01.factGHTAYTMPYPSB («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factT5BDM474JWKE : CompletelyNormalSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6HYWVTPH4SIL Shared01.factPQHVF2AGLFBD («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZYYDB4GUAQIU : ¬(TopologyByExample.HereditarilySeparableSpace (spHW7DMOUQZ34B)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact56KJUM3VX7W6 : ¬(TopologyByExample.ScatteredSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLUAM73K7SA4V : ZeroDimensionalSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7VR2GSCPEPBW Shared01.factVNEYAVCNQRSQ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factM6222CRCSCRC : ¬(ExtremallyDisconnected (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factYMD6HLN35OWA : ¬(TopologyByExample.FSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNLWQ6VSU5NC3 : ¬(∃ o : LinearOrder (spHW7DMOUQZ34B), @OrderTopology (spHW7DMOUQZ34B) _ o.toPreorder) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.fact4WJLSJXGPYTC Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factUO5HSE2NA4GV : ¬(TopologyByExample.DyadicSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factF6FGNQJPM6BW : ¬(TopologyByExample.EberleinCompactSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSB4OA7QEM5MV : ¬(TopologyByExample.CorsonCompactSpace (spHW7DMOUQZ34B)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7KOP6LGXTFJR : ¬(PreconnectedSpace (spHW7DMOUQZ34B)) :=
  have _h603 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  have _h604 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2WIGJM6J3O2D : CompactSpace (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factA4GJXF3JJHQH : T2Space (spHW7DMOUQZ34B) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6RFMG6WABC4G Shared01.factCYRCHJDVSCFT («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDUF7CBHZXH56 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.cantorCubePower_density.ge))
private theorem fact2TUTJM4HYS76 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factEYIDQFEX4HSV : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact2TUTJM4HYS76 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factVS6S6AOSPSHA : ¬(Finite (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factQ6QNGEN4PEKG : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2BOGBIYCTFGV : ¬(Countable (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQ6QNGEN4PEKG («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factK5PRXOMEPJG6 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC
private theorem factS55KMJLQMUOP : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factK5PRXOMEPJG6 (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact54NYRJPU36RA : ¬(Cardinal.mk (spZ3XAA6INL26A) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS55KMJLQMUOP («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factSFDE7JX2OU7U : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
private theorem factD3CEEQARYJRH : ¬(TopologyByExample.WeightAtMostContinuum (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSFDE7JX2OU7U («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factGKOT3TO4OO3I : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter))
private theorem factY2NHRWVP36J4 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGKOT3TO4OO3I (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOKM42Z4ZAFMH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factY2NHRWVP36J4 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact5DOXWMPBJB42 : ¬(TopologicalSpace.MetrizableSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factN5MK44JX7FRV : ¬(TopologicalSpace.SeparableSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factEKNEEE4EWEPE : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact4KDRCWBWN26L : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factM66D7AD7S3E7 : ∀ S : Set (Set (spZ3XAA6INL26A)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicWZFWVUAVDWQS _ _ _ fact4KDRCWBWN26L factA6ONBHORNXQS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factGIG4VWHCT4HQ : ¬(FirstCountableTopology (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factY2NHRWVP36J4 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact2PAPJIJ5XSSL : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_tightness))
private theorem factZC7ODI7IEZ6M : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2PAPJIJ5XSSL (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact5TVYT6BTRTP7 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factZC7ODI7IEZ6M (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factSTS5ZGO4QZJY : ¬(FrechetUrysohnSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5TVYT6BTRTP7 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factDEPIKQVWGAYF : ¬(SequentialSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZC7ODI7IEZ6M («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factWD26NSBE6Q7N : ¬(TopologyByExample.CountablyTightSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact2PAPJIJ5XSSL («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact3ZDTAQPN7RKZ : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact5X6XWKA2Q54V : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factLI6FOBHFP5WN : ¬(TopologyByExample.RadialSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5X6XWKA2Q54V («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factXBZPXOXY5VBP : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factV4ZT25TNCAZG : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicAMRZNMI74BUA _ _ _ fact3ZDTAQPN7RKZ factXBZPXOXY5VBP (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJB2SAMK63L7H : ¬(SeqCompactSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factV4ZT25TNCAZG («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factSGLOI7U4JJWB : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicG7OYEYN7MLVW _ _ _ factEKNEEE4EWEPE factEYIDQFEX4HSV (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem factQGL3M5EVOZPX : TopologyByExample.HasNontrivialConvergentSequence (spZ3XAA6INL26A) :=
  propLogic6MSAPPXFRMD7 _ _ _ factSGLOI7U4JJWB («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact2VMFRSNBPKZA : TopologyByExample.ContainsBetaNat (spZ3XAA6INL26A) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact3ZDTAQPN7RKZ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factILACWWG2SPAU : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic27A7SAUGIGCQ _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factS4YV24X5KP5V : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factILACWWG2SPAU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYRF3S5KLPT7R : ¬(PerfectlyNormalSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factS4YV24X5KP5V («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factMOJHTABUNOMJ : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factABFC2V3GVZZI : ¬(TopologyByExample.HereditarilyParacompactSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMOJHTABUNOMJ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factGLLCBSTOCIO7 : ¬(CompletelyNormalSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factILACWWG2SPAU («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factSPK6Q2JUXZ5J : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factDUF7CBHZXH56 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYADEI6PSECUQ : ¬(TopologyByExample.HereditarilySeparableSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSPK6Q2JUXZ5J («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factILOEXDHTQ7A2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ fact3ZDTAQPN7RKZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factD7FUTMDQIBVS : ¬(TopologyByExample.ScatteredSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factILOEXDHTQ7A2 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factMJEZFEMEBOQK : ¬(ZeroDimensionalSpace (spZ3XAA6INL26A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factN76YTXBIFVDZ : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicMWKKQGY7A2YT _ _ factSGLOI7U4JJWB (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2GH6AWTLR3W4 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXBZPXOXY5VBP factN76YTXBIFVDZ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJSWG46PRUSIX : ¬(ExtremallyDisconnected (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact2GH6AWTLR3W4 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact74RRFT5PSA3N : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEKNEEE4EWEPE (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factE4BHGDF2ELLQ : NormalSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact74RRFT5PSA3N factXBZPXOXY5VBP (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factMGAIU4XECCI6 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
private theorem factWKFEV7WKC5MW : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factMGAIU4XECCI6 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factBEMI7H2UOFFN : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factWKFEV7WKC5MW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJ4ZXPJIPLVJK : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicV4MQIWVXRHGQ _ _ _ _ _ fact74RRFT5PSA3N factXBZPXOXY5VBP factEYIDQFEX4HSV factBEMI7H2UOFFN (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-zero-set-f-space-not-finite-implies-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem factD36JBQRZMS3O : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factE4BHGDF2ELLQ factJ4ZXPJIPLVJK (fun _ _ ↦ «conditional_rule.normal-f-space-implies-zero-set-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factOH72L7QWNT5L : ¬(TopologyByExample.FSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factD36JBQRZMS3O («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSWIFK54FSQUZ : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h710 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h709 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) factILACWWG2SPAU h710
  exact h709
private theorem factGHIESJYMFZFG : ¬(∃ o : LinearOrder (spZ3XAA6INL26A), @OrderTopology (spZ3XAA6INL26A) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ fact74RRFT5PSA3N Shared01.factV64C2AT5MJKR factSWIFK54FSQUZ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factUQVI7UIHWUX2 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factWSKYWD4CNVIJ Shared01.factWSKYWD4CNVIJ (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
private theorem factX5ZRHEUQBQXZ : TopologyByExample.DyadicSpace (spZ3XAA6INL26A) :=
  propLogicWZFWVUAVDWQS _ _ _ factEKNEEE4EWEPE factUQVI7UIHWUX2 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factYV4V4GBDRSVU : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact4KDRCWBWN26L factOKM42Z4ZAFMH (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem factJY6NOBURL6VL : ¬(TopologyByExample.EberleinCompactSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYV4V4GBDRSVU («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factYFTJMXNZ33BU : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact5TVYT6BTRTP7 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factKXYX67V32V7U : ¬(TopologyByExample.CorsonCompactSpace (spZ3XAA6INL26A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYFTJMXNZ33BU («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVJRPSX6ZI6J : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h725 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h725
private theorem factEE3G235FP5KZ : ¬(PreconnectedSpace (spZ3XAA6INL26A)) :=
  have _h726 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h727 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factAILTDECFHSNF : CompactSpace (spZ3XAA6INL26A) :=
  propLogicWZFWVUAVDWQS _ _ _ fact74RRFT5PSA3N Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factQDGGAL2DGXD3 : T2Space (spZ3XAA6INL26A) :=
  propLogicWZFWVUAVDWQS _ _ _ factXBZPXOXY5VBP Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact4K636TO2RFP3 : ¬(Finite (sp5RW5WBUUN5QC)) :=
  have _h734 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h735 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factZ463LLHPBCZV : ¬(Countable (sp5RW5WBUUN5QC)) :=
  have _h738 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h739 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact2QSCOVWIPK4U : ¬(Cardinal.mk (sp5RW5WBUUN5QC) ≤ Cardinal.continuum) :=
  have _h742 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h743 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact4D4RR2YFZ3DW : ¬(TopologyByExample.WeightAtMostContinuum (sp5RW5WBUUN5QC)) :=
  have _h746 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h747 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact33HKOZYBHZ24 : ¬(TopologicalSpace.MetrizableSpace (sp5RW5WBUUN5QC)) :=
  have _h750 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h751 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factBC7K6L53EUO6 : ¬(TopologicalSpace.SeparableSpace (sp5RW5WBUUN5QC)) :=
  have _h754 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared01.factER7QJZGDO7KY («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factPTHDORYWYZJZ : ¬(∀ S : Set (Set (sp5RW5WBUUN5QC)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h757 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact3HI3TZ3JAFWT : ¬(FirstCountableTopology (sp5RW5WBUUN5QC)) :=
  have _h760 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact7FJLRXFWQ66R : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.factDGVY4QSE4H6D Shared01.factDGVY4QSE4H6D (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem factDGQKIOGQ2V52 : TopologyByExample.CorsonCompactSpace (sp5RW5WBUUN5QC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factC2LD6EID6CN2 fact7FJLRXFWQ66R (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factUH4BVK2XAZBF : FrechetUrysohnSpace (sp5RW5WBUUN5QC) :=
  propLogic2ONNXVYZFURY _ _ factDGQKIOGQ2V52 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5RW5WBUUN5QC)))
private theorem factJHXXZR2RTMMG : SequentialSpace (sp5RW5WBUUN5QC) :=
  propLogicDLH7NPVEMXAW _ _ _ _ _ _ _ _ _ Shared01.factDCC4QNC222MC Shared01.factV64C2AT5MJKR Shared01.factDOUG2WRTL3ZT factA6JNWXPNA5SC («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factS2SXCK2LLRHI : TopologyByExample.CountablyTightSpace (sp5RW5WBUUN5QC) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factCYRCHJDVSCFT Shared01.factB5EROFDRKRVN fact5QYCSIQXLGQL («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factBFOJCVSYLVSE : TopologyByExample.RadialSpace (sp5RW5WBUUN5QC) :=
  propLogic2ONNXVYZFURY _ _ factUH4BVK2XAZBF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5RW5WBUUN5QC)))
private theorem factCHHVY3ATGPTE : SeqCompactSpace (sp5RW5WBUUN5QC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factYGZG7QJKMZ7F fact5BGILKK75WWC (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factZWNI6YNZZ6UI : TopologyByExample.HasNontrivialConvergentSequence (sp5RW5WBUUN5QC) :=
  have _h777 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h778 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact6CTNYV5XDSWZ : ¬(TopologyByExample.ContainsBetaNat (sp5RW5WBUUN5QC)) :=
  propLogic2LID34P6SCUI _ _ factS2SXCK2LLRHI (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp5RW5WBUUN5QC)))
private theorem factRIWBUXCLSTDM : ¬(PerfectlyNormalSpace (sp5RW5WBUUN5QC)) :=
  have _h783 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factD3JOUQPGWRPR : T2Space (sp5RW5WBUUN5QC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factDOUG2WRTL3ZT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
private theorem factW4GWKEEKABAF : T1Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factOVXCWNN4WN4W factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ Shared01.factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
private theorem factTKO6SGY7NYV3 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h796 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAHLBXSEGHYIE _ _ factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact2OL4R75DBYBV : ¬(CompletelyNormalSpace (sp5RW5WBUUN5QC)) :=
  propLogicMDA6VEVDFBBE _ _ _ _ _ _ _ _ _ Shared01.factEQKV4KHPLLF3 factW4GWKEEKABAF factA6JNWXPNA5SC factTKO6SGY7NYV3 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factMHEP5ZQRE37E : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5RW5WBUUN5QC)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factD3JOUQPGWRPR fact2OL4R75DBYBV (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5RW5WBUUN5QC)))
private theorem factUHJAQE4TEHDY : ¬(TopologyByExample.HereditarilySeparableSpace (sp5RW5WBUUN5QC)) :=
  have _h801 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h802 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factAZD7WI6TNZ34 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h806 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h807 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ Shared01.factS7TSYJ6LNJIU («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem factZZOGDELP7OWM : ¬(TopologyByExample.ScatteredSpace (sp5RW5WBUUN5QC)) :=
  have _h809 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h810 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicEORSNBC7IGRK _ _ _ factAZD7WI6TNZ34 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact7BLTCHIVF2GW : ¬(ZeroDimensionalSpace (sp5RW5WBUUN5QC)) :=
  have _h813 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h814 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factREE2LWSXKHUL : ¬(ExtremallyDisconnected (sp5RW5WBUUN5QC)) :=
  have _h817 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factZIYXKBDFP346 : ¬(TopologyByExample.FSpace (sp5RW5WBUUN5QC)) :=
  have _h820 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h821 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicAQEP42RROULG _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factNYMQQPIBU7HV : ¬(∃ o : LinearOrder (sp5RW5WBUUN5QC), @OrderTopology (sp5RW5WBUUN5QC) _ o.toPreorder) :=
  have _h824 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h825 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factLH6GMYTEZERU : ¬(TopologyByExample.DyadicSpace (sp5RW5WBUUN5QC)) :=
  have _h828 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h829 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factUKF677FKKHF7 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ Shared01.fact5IR7TU5H3NMR Shared01.fact5IR7TU5H3NMR (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact7Q4GWEILNW6O : TopologyByExample.EberleinCompactSpace (sp5RW5WBUUN5QC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD2LAZ6SLI7FY factUKF677FKKHF7 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factDKRIKEYDER5K : ¬(PreconnectedSpace (sp5RW5WBUUN5QC)) :=
  have _h836 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h837 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYNUVKO4TE2EY («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact2JJG7ZYKEZXE : CompactSpace (sp5RW5WBUUN5QC) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factV64C2AT5MJKR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factIKQALZ6E4NJ3 : ¬(Finite (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factY6Z77FL76MXH : ¬(Countable (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact5IQD3F4RLW4Y : ¬(Cardinal.mk (spFDLGQ5EFXHPT) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factXNM4YHTJQMVP : ¬(TopologyByExample.WeightAtMostContinuum (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factQYWPFTDGO7EO : ¬(TopologicalSpace.MetrizableSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factMSD5UVNBJLSM : ¬(TopologicalSpace.SeparableSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact6POXNUB74UNF : ¬(∀ S : Set (Set (spFDLGQ5EFXHPT)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factRBC5CEAHP3TS : ¬(FirstCountableTopology (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factLTNSYJYS43IQ : FrechetUrysohnSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2F43EBUMJVVB factRCF2UBRK6JWS («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factCAEMD3SYKHAJ : SequentialSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDCC4QNC222MC factUWCDVKDFOE5X («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factRRETJ4HRNCBF : TopologyByExample.CountablyTightSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factB5EROFDRKRVN fact5QYCSIQXLGQL («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factJUMNO37ABTJ5 : TopologyByExample.RadialSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factDW5VBLM4TWIX factFWOXBU5RFWVK («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact32WK4YCGFFUW : SeqCompactSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYGZG7QJKMZ7F fact5BGILKK75WWC («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factUVLHDS6XTOTE : TopologyByExample.HasNontrivialConvergentSequence (spFDLGQ5EFXHPT) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factINS5SVFKZ7FT : ¬(TopologyByExample.ContainsBetaNat (spFDLGQ5EFXHPT)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.fact6OWNHUPOCXLM fact3CVXQBE6SLET («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factI4VSFHMRSWHU : ¬(PerfectlyNormalSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact4P7VIQ53MKR6 : TopologyByExample.HereditarilyParacompactSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHTAYTMPYPSB factGXJ2WBHOAUI2 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factBFN34MWZQSPR : CompletelyNormalSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPQHVF2AGLFBD fact2HJLSM4TBAII («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factOFIDYEJU4MTD : ¬(TopologyByExample.HereditarilySeparableSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factKBSE6HQ7Z5V7 : ¬(TopologyByExample.ScatteredSpace (spFDLGQ5EFXHPT)) :=
  propLogicEORSNBC7IGRK _ _ _ factAZD7WI6TNZ34 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factUTO4BL676ATX : ¬(ZeroDimensionalSpace (spFDLGQ5EFXHPT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS6JBHC3XODHW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factGSMQQVTBD7BP : ¬(ExtremallyDisconnected (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact7W7SFG2DLK7V : ¬(TopologyByExample.FSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factZHKT7JSSTLSX : ¬(∃ o : LinearOrder (spFDLGQ5EFXHPT), @OrderTopology (spFDLGQ5EFXHPT) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factV64C2AT5MJKR Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factWJOHDOIWBAUH : ¬(TopologyByExample.DyadicSpace (spFDLGQ5EFXHPT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factY7CG2J4IDBGS : TopologyByExample.EberleinCompactSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD2LAZ6SLI7FY factUKF677FKKHF7 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factBB552V32SSGJ : TopologyByExample.CorsonCompactSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factC2LD6EID6CN2 fact7FJLRXFWQ66R («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem factOPVP7JSV4JDZ : ¬(PreconnectedSpace (spFDLGQ5EFXHPT)) :=
  have _h896 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h897 : Nonempty (Circle × Circle) := conditionWDZH25TRUVHH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact7JIZIIMGAUJQ : CompactSpace (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factV64C2AT5MJKR («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact2ATV4MWZS4U3 : T2Space (spFDLGQ5EFXHPT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factDOUG2WRTL3ZT («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact4Z6HLS5XEBDO : ¬(SecondCountableTopology (spYJLSRBWGIRQ2)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factPRFJLNI6W5SF («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem factBR2CD5N3JROD : ¬(Finite (spYJLSRBWGIRQ2)) :=
  propLogicHSOW4744KAQM _ _ fact4Z6HLS5XEBDO (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spYJLSRBWGIRQ2)))
private theorem fact53ZXJ5O46ZQJ : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.fact6RFMG6WABC4G (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
private theorem factNBQX7EZZDTOF : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ fact53ZXJ5O46ZQJ (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem factJA6ZN7XXVE7F : CompletelyRegularSpace (spYJLSRBWGIRQ2) :=
  propLogicSJJIIGOIWS2F _ _ factNBQX7EZZDTOF («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem factXLPHAUQ7A3IM : ¬(ZeroDimensionalSpace (spYJLSRBWGIRQ2)) :=
  have _h915 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem factTTBQT4N3OCSJ : ¬(Countable (spYJLSRBWGIRQ2)) :=
  propLogicYBXLQPAK6EFF _ _ _ factJA6ZN7XXVE7F factXLPHAUQ7A3IM (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (spYJLSRBWGIRQ2)))
private theorem factT4XKLFHVNRGH : Cardinal.mk (spYJLSRBWGIRQ2) ≤ Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factM3H5PIHFB7P2 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem factILCR3QRQ735L : TopologyByExample.WeightAtMostContinuum (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact35X5PUNVS27S («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)))
private theorem fact6V5WCXEZ4HHO : ¬(TopologicalSpace.MetrizableSpace (spYJLSRBWGIRQ2)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factCNZIATXH7RDD («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem factRHJUBB3ONTWF : TopologicalSpace.SeparableSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factNGROP5SNKD6D («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem factXNRV3TTSRYO6 : ∀ S : Set (Set (spYJLSRBWGIRQ2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factV5VTJHSSN3P3 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
private theorem fact7KOORVB2AKQJ : FirstCountableTopology (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factHEXU44SQF4N3 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem factODFTC67TWR3E : FrechetUrysohnSpace (spYJLSRBWGIRQ2) :=
  propLogic2ONNXVYZFURY _ _ fact7KOORVB2AKQJ (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spYJLSRBWGIRQ2)))
private theorem factEVQR4MZANB6B : SequentialSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factJX3FBDEXTSWK («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)))
private theorem factN37DAPO5UZVX : TopologyByExample.CountablyTightSpace (spYJLSRBWGIRQ2) :=
  propLogicKLL6N4T3N4IC _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.fact6RFMG6WABC4G Shared01.factE6XCIZ3EPA4N («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
private theorem factMDTZRKHKA25F : TopologyByExample.RadialSpace (spYJLSRBWGIRQ2) :=
  propLogic2ONNXVYZFURY _ _ factODFTC67TWR3E (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spYJLSRBWGIRQ2)))
private theorem fact4PXICHUQHZLS : SeqCompactSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factLC3GA4QODHDO («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factVPVGCGO2PQXK : TopologyByExample.HasNontrivialConvergentSequence (spYJLSRBWGIRQ2) :=
  have _h941 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)))
private theorem factSNK3ANCRPJYY : ¬(TopologyByExample.ContainsBetaNat (spYJLSRBWGIRQ2)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVF3U2OJLET55 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem factON226C5ZHBYF : PerfectlyNormalSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact45O62BFZJKVS («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem factW6UIISF6MSIS : ParacompactSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ Shared01.factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.DoubleArrow)))
private theorem factQQDJCELQRGTR : ParacompactSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ factW6UIISF6MSIS («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.DoubleArrow)))
private theorem factJOEDAHPAV5RH : TopologyByExample.HereditarilyParacompactSpace (spYJLSRBWGIRQ2) :=
  propLogicNA4FZDH3CX7X _ _ _ factQQDJCELQRGTR factON226C5ZHBYF (fun _ _ ↦ «conditional_rule.paracompact-perfectly-normal-implies-hereditarily-paracompact» (X := (spYJLSRBWGIRQ2)))
private theorem factF3CTDJHWT27Z : CompletelyNormalSpace (spYJLSRBWGIRQ2) :=
  propLogicOVQ5B3QYRHE2 _ _ factON226C5ZHBYF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (spYJLSRBWGIRQ2)))
private theorem factYQYXMBOYFDX4 : TopologyByExample.HereditarilySeparableSpace (spYJLSRBWGIRQ2) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factVT6NVYSTNPYD («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)))
private theorem factVN7PJZ6QMR37 : ¬(TopologyByExample.ScatteredSpace (spYJLSRBWGIRQ2)) :=
  have _h958 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.DoubleArrow)))
private theorem factHS75N6IJVJVX : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ Shared01.factCNZIATXH7RDD (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem factPGMNPJXAN4DL : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factPI6UDWACMIBI factHS75N6IJVJVX (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact5NAJ7QW3AKJR : ¬(LocallyConnectedSpace (spYJLSRBWGIRQ2)) :=
  propLogicAHLBXSEGHYIE _ _ factPGMNPJXAN4DL («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem factHSXWIGUJ7WIV : ¬(ExtremallyDisconnected (spYJLSRBWGIRQ2)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact4PXICHUQHZLS fact5NAJ7QW3AKJR (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spYJLSRBWGIRQ2)))
private theorem fact5ESAGR7VDUCM : ¬(TopologyByExample.FSpace (spYJLSRBWGIRQ2)) :=
  have _h969 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.DoubleArrow)))
private theorem factPQV46KSMK22K : ¬(∃ o : LinearOrder (spYJLSRBWGIRQ2), @OrderTopology (spYJLSRBWGIRQ2) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)))
private theorem factAOEFERRFDRQR : ¬(TopologyByExample.DyadicSpace (spYJLSRBWGIRQ2)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact7D2LWJF7HETG : ¬(TopologyByExample.EberleinCompactSpace (spYJLSRBWGIRQ2)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factDWAS7SMKHLPQ : ¬(TopologyByExample.CorsonCompactSpace (spYJLSRBWGIRQ2)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factJ6C33BNT56MB («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factLTE72V6YD75M : TopologyByExample.PathPreconnectedSpace (spYJLSRBWGIRQ2) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact46XUUX3ENZMK : PreconnectedSpace (spYJLSRBWGIRQ2) :=
  propLogicOVQ5B3QYRHE2 _ _ factLTE72V6YD75M (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spYJLSRBWGIRQ2)))
private theorem factEWVCHEAPZ6QD : CompactSpace (spYJLSRBWGIRQ2) :=
  have _h984 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  propLogic2ONNXVYZFURY _ _ Shared01.factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem factH7IDQMSR6K4P : T2Space (spYJLSRBWGIRQ2) :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact6RFMG6WABC4G (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨factTSADKTPZPLDG, factMT23OTBMR23R, factHP2GIV53O3EJ, factZCUJ7HMDWALP, factWRKU4QAOQZYV, factRQWWNN64G6XQ, fact7AEU4P6ZA7XE, fact75D5P5ATGIPP, fact264FXS2SSN5J, factJ34LEBWGSMP3, factXIGNBARM4E2D, factJSLKMOQMDVCT, factIK7QTAZMKSM3, factYGWT3UKEEKSN, factMCDGN2AYAOXJ, fact6NI22PRXXQAV, factP5GW6XYV6XF3, factYZ57ZZ7XK2E5, factP43MNHHMW4GL, factNFXQWJSHIFZD, factKMH4MF24VNJB, factP5ZAV6X5MVGV, factMCOCMRDUM6R4, factNGEM2UL6TR6P, factGRYDXGZRTMKG, factETWAXDX7JBKF, factEZQN2TTIYFJS, factTYAFISLH4VDL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false factTSADKTPZPLDG) (dec_false factMT23OTBMR23R) (dec_true factHP2GIV53O3EJ) (dec_true factZCUJ7HMDWALP) (dec_false factWRKU4QAOQZYV) (dec_false factRQWWNN64G6XQ) (dec_false fact7AEU4P6ZA7XE) (dec_true fact75D5P5ATGIPP) (dec_true fact264FXS2SSN5J) (dec_true factJ34LEBWGSMP3) (dec_true factXIGNBARM4E2D) (dec_true factJSLKMOQMDVCT) (dec_true factIK7QTAZMKSM3) (dec_true factYGWT3UKEEKSN) (dec_false factMCDGN2AYAOXJ) (dec_false fact6NI22PRXXQAV) (dec_false factP5GW6XYV6XF3) (dec_false factYZ57ZZ7XK2E5) (dec_false factP43MNHHMW4GL) (dec_false factNFXQWJSHIFZD) (dec_false factKMH4MF24VNJB) (dec_false factP5ZAV6X5MVGV) (dec_false factMCOCMRDUM6R4) (dec_false factNGEM2UL6TR6P) (dec_false factGRYDXGZRTMKG) (dec_false factETWAXDX7JBKF) (dec_false factEZQN2TTIYFJS) (dec_false factTYAFISLH4VDL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨factVI5W3L2FZS7E, factKBQJPNE7QQIL⟩, realises13⟩
-- 0011011111111101111000000000: sum(sum(double-arrow, torus), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(Finite (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(Countable (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SequentialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), @OrderTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) := ⟨factREZOY6WGP7EC, factXTORCMMAH47P, factBNBXNEIPGHXX, factK3SGTTHIY5G5, factKHA6OPQV2B6F, factLNDH7JFUMZGI, factETSGOBYLCCA7, factYVYGSNMIWYGC, factVCVU3DEHSTPZ, factFUMXU2LBVYLE, factUBIEIHXVTLGF, factPZJYSSOYVBS5, factLZQV3F2MT24L, fact53JQRIGRQNJO, factPUGV2FUTW5YL, factTDG3GUR2OFG5, factE5DO3VIKP2Q4, factBY23PHH5UZUT, factC4UFTLVYP3QL, factLA5IFMFCPBZC, factAGNVPMZCAOLA, factLNHGSLMAYXHE, factZQRMRABPIVSX, factBZ7KFDKQPX77, factJGT6SIH2E5Z2, fact5KY5PMYLK2H3, factG5PY72K2GUFX, factXSACIW5XRNKA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) = (fun i ↦ (507884 : Nat).testBit i.val) :=
  Core.mk_realises 507884 (dec_false factREZOY6WGP7EC) (dec_false factXTORCMMAH47P) (dec_true factBNBXNEIPGHXX) (dec_true factK3SGTTHIY5G5) (dec_false factKHA6OPQV2B6F) (dec_true factLNDH7JFUMZGI) (dec_true factETSGOBYLCCA7) (dec_true factYVYGSNMIWYGC) (dec_true factVCVU3DEHSTPZ) (dec_true factFUMXU2LBVYLE) (dec_true factUBIEIHXVTLGF) (dec_true factPZJYSSOYVBS5) (dec_true factLZQV3F2MT24L) (dec_true fact53JQRIGRQNJO) (dec_false factPUGV2FUTW5YL) (dec_true factTDG3GUR2OFG5) (dec_true factE5DO3VIKP2Q4) (dec_true factBY23PHH5UZUT) (dec_true factC4UFTLVYP3QL) (dec_false factLA5IFMFCPBZC) (dec_false factAGNVPMZCAOLA) (dec_false factLNHGSLMAYXHE) (dec_false factZQRMRABPIVSX) (dec_false factBZ7KFDKQPX77) (dec_false factJGT6SIH2E5Z2) (dec_false fact5KY5PMYLK2H3) (dec_false factG5PY72K2GUFX) (dec_false factXSACIW5XRNKA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (507884 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), inferInstance, ⟨factF4DTN6UTWEYT, fact2VNTJ7GI2PAR⟩, realises28⟩
-- 0000000011111100000010000000: sum(double-arrow, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨factUL7TWGIMOX2A, factWTRUQMPML2ZO, factLKEJNXFAXMWH, factAOFD6ZDVUITE, factOLDWTKQFLM3C, factXSVLI6ZALX7S, factRXCJGDLF4RDW, factQWAXXT37PTRS, factTVRMN6VSKHQ6, fact4EI2VRYGLAFF, factZTYZW5BRXWVJ, fact3ZXCIMC62FHM, factDOXOBRWO7WNJ, factWANURSAAMCPW, factVZCFFYEK37DG, factZRXL2EMFN2J7, factEX47SJAAC4A4, factKYXICTCLZBYX, factJ3GUCBBCRYDL, factRJAAJUW66GV4, factJ5EP7TSPUAPQ, fact5ZXKEO4OHMTV, factUXJBO23Z7SWA, factY7B5ERNTLZPJ, factYEJAZAFTOL2W, fact2WSZXYRINBJ6, fact6OUTKJ4KWKPI, factGP7PM6XRZGIS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false factUL7TWGIMOX2A) (dec_false factWTRUQMPML2ZO) (dec_false factLKEJNXFAXMWH) (dec_false factAOFD6ZDVUITE) (dec_false factOLDWTKQFLM3C) (dec_false factXSVLI6ZALX7S) (dec_false factRXCJGDLF4RDW) (dec_false factQWAXXT37PTRS) (dec_true factTVRMN6VSKHQ6) (dec_true fact4EI2VRYGLAFF) (dec_true factZTYZW5BRXWVJ) (dec_true fact3ZXCIMC62FHM) (dec_true factDOXOBRWO7WNJ) (dec_true factWANURSAAMCPW) (dec_false factVZCFFYEK37DG) (dec_false factZRXL2EMFN2J7) (dec_false factEX47SJAAC4A4) (dec_false factKYXICTCLZBYX) (dec_false factJ3GUCBBCRYDL) (dec_false factRJAAJUW66GV4) (dec_true factJ5EP7TSPUAPQ) (dec_false fact5ZXKEO4OHMTV) (dec_false factUXJBO23Z7SWA) (dec_false factY7B5ERNTLZPJ) (dec_false factYEJAZAFTOL2W) (dec_false fact2WSZXYRINBJ6) (dec_false fact6OUTKJ4KWKPI) (dec_false factGP7PM6XRZGIS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨factMB5KSF7A4NRP, factPNIKQR24CJ6Z⟩, realises39⟩
-- 0011000011111100000010000000: sum(double-arrow, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨factO7OL4SQN7GWN, factR2JWNQE44GPX, factWB4VM72CWSXD, fact7PBAP6QUQQQI, factJXV44EX5M76C, factRNP53K7S3BQK, factHUR62X3JP2WK, factVQMDNUYJSPWG, factHOQVAJDDQEJH, factTKPGZW4DX7MJ, factLQDMOZCZK66H, factDL4TCZIV6VRM, fact5HNYBS3SGADQ, factICSUFKTFP7XR, factTAUYYQ4OJZC4, factJ56JM3E57FVL, factFT4NKL26MQLJ, factOCNNHCNKD6Q4, factT552KNCIVV5W, fact2I35YPLKV5QS, factATEV73UEAEKP, factWHUN5BTFH3QR, factF7MGV7CWEMFT, factDSVU5UA2JPEL, factTCZAJQIXCULQ, factV6HWLPJVR6IR, factQS2AIT545TG7, factWT7KCO5LFAFO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  Core.mk_realises 1064716 (dec_false factO7OL4SQN7GWN) (dec_false factR2JWNQE44GPX) (dec_true factWB4VM72CWSXD) (dec_true fact7PBAP6QUQQQI) (dec_false factJXV44EX5M76C) (dec_false factRNP53K7S3BQK) (dec_false factHUR62X3JP2WK) (dec_false factVQMDNUYJSPWG) (dec_true factHOQVAJDDQEJH) (dec_true factTKPGZW4DX7MJ) (dec_true factLQDMOZCZK66H) (dec_true factDL4TCZIV6VRM) (dec_true fact5HNYBS3SGADQ) (dec_true factICSUFKTFP7XR) (dec_false factTAUYYQ4OJZC4) (dec_false factJ56JM3E57FVL) (dec_false factFT4NKL26MQLJ) (dec_false factOCNNHCNKD6Q4) (dec_false factT552KNCIVV5W) (dec_false fact2I35YPLKV5QS) (dec_true factATEV73UEAEKP) (dec_false factWHUN5BTFH3QR) (dec_false factF7MGV7CWEMFT) (dec_false factDSVU5UA2JPEL) (dec_false factTCZAJQIXCULQ) (dec_false factV6HWLPJVR6IR) (dec_false factQS2AIT545TG7) (dec_false factWT7KCO5LFAFO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨factQHLK4FNFXGWD, factNGDMJCX5YWXE⟩, realises40⟩
-- 0011000111111100000010000000: product(cantor-set, sum(alexandroff-duplicate-cantor, double-arrow))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(Finite ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(Countable ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (Cardinal.mk ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SequentialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (SeqCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), @OrderTopology ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))))) := ⟨fact5B7CYCDFBKAM, fact3EH3RY3VB2IW, factMXT5J2MQCVIC, factMEYYTPRJXKSE, factRQFIGS6OHXFI, factHHBXZ66SYPZS, fact7XR56AJNMSMV, fact4B6WSKMGTQQD, factKDBXA7RVLZZS, fact2URRD73NTXFM, factW42RNNHSDJRA, fact4LCZ4C4FYEUB, factNJPGTPNLEUHT, factRLMODXH23MXU, factDMVZ5G3UPLRX, factYAF732X7YBZU, factGVMB4UFOC4O3, factY6CLND24OUO7, factTHJH75WQOVCN, factFSLV64CLEMPI, factQUYHWB7KO67K, factWHJIYF5SCH4Q, factWQWLZUW5F3DK, factLND2REBE7ARL, fact3PV4L5XFLQJ2, factBWU66HYRIM5W, factVEW24KBTCNRX, factUJMXPQQIINGF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow ((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))) = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  Core.mk_realises 1064844 (dec_false fact5B7CYCDFBKAM) (dec_false fact3EH3RY3VB2IW) (dec_true factMXT5J2MQCVIC) (dec_true factMEYYTPRJXKSE) (dec_false factRQFIGS6OHXFI) (dec_false factHHBXZ66SYPZS) (dec_false fact7XR56AJNMSMV) (dec_true fact4B6WSKMGTQQD) (dec_true factKDBXA7RVLZZS) (dec_true fact2URRD73NTXFM) (dec_true factW42RNNHSDJRA) (dec_true fact4LCZ4C4FYEUB) (dec_true factNJPGTPNLEUHT) (dec_true factRLMODXH23MXU) (dec_false factDMVZ5G3UPLRX) (dec_false factYAF732X7YBZU) (dec_false factGVMB4UFOC4O3) (dec_false factY6CLND24OUO7) (dec_false factTHJH75WQOVCN) (dec_false factFSLV64CLEMPI) (dec_true factQUYHWB7KO67K) (dec_false factWHJIYF5SCH4Q) (dec_false factWQWLZUW5F3DK) (dec_false factLND2REBE7ARL) (dec_false fact3PV4L5XFLQJ2) (dec_false factBWU66HYRIM5W) (dec_false factVEW24KBTCNRX) (dec_false factUJMXPQQIINGF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064844 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.DoubleArrow))), inferInstance, ⟨factE6AC4U3U7LT3, fact6A4S24UG6SSZ⟩, realises42⟩
-- 0000000011111100110010000000: sum(double-arrow, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factJPFWDQWUN5SF, factHMWTACCG2DCK, factLTY5GTPOLVDJ, factMTANBL54VXXQ, factLODGEFUCNRRO, factA5X2DLCJJ2S7, factJSSPOMJS2QUY, factB7DGD7OPD5UL, fact7L6NHASSJHQK, fact3NAD5G4E73DH, factTIQFXB2BYARC, factQUWKX63ZZ6J7, factUHYOFGJZQ5XF, factY4QX5NARQPCN, factALNQPAASL7QN, factG62DQUPXMQVW, factQRL6OW2WIKZJ, factT5BDM474JWKE, factZYYDB4GUAQIU, fact56KJUM3VX7W6, factLUAM73K7SA4V, factM6222CRCSCRC, factYMD6HLN35OWA, factNLWQ6VSU5NC3, factUO5HSE2NA4GV, factF6FGNQJPM6BW, factSB4OA7QEM5MV, fact7KOP6LGXTFJR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  Core.mk_realises 1261312 (dec_false factJPFWDQWUN5SF) (dec_false factHMWTACCG2DCK) (dec_false factLTY5GTPOLVDJ) (dec_false factMTANBL54VXXQ) (dec_false factLODGEFUCNRRO) (dec_false factA5X2DLCJJ2S7) (dec_false factJSSPOMJS2QUY) (dec_false factB7DGD7OPD5UL) (dec_true fact7L6NHASSJHQK) (dec_true fact3NAD5G4E73DH) (dec_true factTIQFXB2BYARC) (dec_true factQUWKX63ZZ6J7) (dec_true factUHYOFGJZQ5XF) (dec_true factY4QX5NARQPCN) (dec_false factALNQPAASL7QN) (dec_false factG62DQUPXMQVW) (dec_true factQRL6OW2WIKZJ) (dec_true factT5BDM474JWKE) (dec_false factZYYDB4GUAQIU) (dec_false fact56KJUM3VX7W6) (dec_true factLUAM73K7SA4V) (dec_false factM6222CRCSCRC) (dec_false factYMD6HLN35OWA) (dec_false factNLWQ6VSU5NC3) (dec_false factUO5HSE2NA4GV) (dec_false factF6FGNQJPM6BW) (dec_false factSB4OA7QEM5MV) (dec_false fact7KOP6LGXTFJR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact2WIGJM6J3O2D, factA4GJXF3JJHQH⟩, realises56⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨factVS6S6AOSPSHA, fact2BOGBIYCTFGV, fact54NYRJPU36RA, factD3CEEQARYJRH, fact5DOXWMPBJB42, factN5MK44JX7FRV, factM66D7AD7S3E7, factGIG4VWHCT4HQ, factSTS5ZGO4QZJY, factDEPIKQVWGAYF, factWD26NSBE6Q7N, factLI6FOBHFP5WN, factJB2SAMK63L7H, factQGL3M5EVOZPX, fact2VMFRSNBPKZA, factYRF3S5KLPT7R, factABFC2V3GVZZI, factGLLCBSTOCIO7, factYADEI6PSECUQ, factD7FUTMDQIBVS, factMJEZFEMEBOQK, factJSWG46PRUSIX, factOH72L7QWNT5L, factGHIESJYMFZFG, factX5ZRHEUQBQXZ, factJY6NOBURL6VL, factKXYX67V32V7U, factEE3G235FP5KZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false factVS6S6AOSPSHA) (dec_false fact2BOGBIYCTFGV) (dec_false fact54NYRJPU36RA) (dec_false factD3CEEQARYJRH) (dec_false fact5DOXWMPBJB42) (dec_false factN5MK44JX7FRV) (dec_true factM66D7AD7S3E7) (dec_false factGIG4VWHCT4HQ) (dec_false factSTS5ZGO4QZJY) (dec_false factDEPIKQVWGAYF) (dec_false factWD26NSBE6Q7N) (dec_false factLI6FOBHFP5WN) (dec_false factJB2SAMK63L7H) (dec_true factQGL3M5EVOZPX) (dec_true fact2VMFRSNBPKZA) (dec_false factYRF3S5KLPT7R) (dec_false factABFC2V3GVZZI) (dec_false factGLLCBSTOCIO7) (dec_false factYADEI6PSECUQ) (dec_false factD7FUTMDQIBVS) (dec_false factMJEZFEMEBOQK) (dec_false factJSWG46PRUSIX) (dec_false factOH72L7QWNT5L) (dec_false factGHIESJYMFZFG) (dec_true factX5ZRHEUQBQXZ) (dec_false factJY6NOBURL6VL) (dec_false factKXYX67V32V7U) (dec_false factEE3G235FP5KZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨factAILTDECFHSNF, factQDGGAL2DGXD3⟩, realises93⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact4K636TO2RFP3, factZ463LLHPBCZV, fact2QSCOVWIPK4U, fact4D4RR2YFZ3DW, fact33HKOZYBHZ24, factBC7K6L53EUO6, factPTHDORYWYZJZ, fact3HI3TZ3JAFWT, factUH4BVK2XAZBF, factJHXXZR2RTMMG, factS2SXCK2LLRHI, factBFOJCVSYLVSE, factCHHVY3ATGPTE, factZWNI6YNZZ6UI, fact6CTNYV5XDSWZ, factRIWBUXCLSTDM, factMHEP5ZQRE37E, fact2OL4R75DBYBV, factUHJAQE4TEHDY, factZZOGDELP7OWM, fact7BLTCHIVF2GW, factREE2LWSXKHUL, factZIYXKBDFP346, factNYMQQPIBU7HV, factLH6GMYTEZERU, fact7Q4GWEILNW6O, factDGQKIOGQ2V52, factDKRIKEYDER5K⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact4K636TO2RFP3) (dec_false factZ463LLHPBCZV) (dec_false fact2QSCOVWIPK4U) (dec_false fact4D4RR2YFZ3DW) (dec_false fact33HKOZYBHZ24) (dec_false factBC7K6L53EUO6) (dec_false factPTHDORYWYZJZ) (dec_false fact3HI3TZ3JAFWT) (dec_true factUH4BVK2XAZBF) (dec_true factJHXXZR2RTMMG) (dec_true factS2SXCK2LLRHI) (dec_true factBFOJCVSYLVSE) (dec_true factCHHVY3ATGPTE) (dec_true factZWNI6YNZZ6UI) (dec_false fact6CTNYV5XDSWZ) (dec_false factRIWBUXCLSTDM) (dec_false factMHEP5ZQRE37E) (dec_false fact2OL4R75DBYBV) (dec_false factUHJAQE4TEHDY) (dec_false factZZOGDELP7OWM) (dec_false fact7BLTCHIVF2GW) (dec_false factREE2LWSXKHUL) (dec_false factZIYXKBDFP346) (dec_false factNYMQQPIBU7HV) (dec_false factLH6GMYTEZERU) (dec_true fact7Q4GWEILNW6O) (dec_true factDGQKIOGQ2V52) (dec_false factDKRIKEYDER5K)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact2JJG7ZYKEZXE, factD3JOUQPGWRPR⟩, realises109⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨factIKQALZ6E4NJ3, factY6Z77FL76MXH, fact5IQD3F4RLW4Y, factXNM4YHTJQMVP, factQYWPFTDGO7EO, factMSD5UVNBJLSM, fact6POXNUB74UNF, factRBC5CEAHP3TS, factLTNSYJYS43IQ, factCAEMD3SYKHAJ, factRRETJ4HRNCBF, factJUMNO37ABTJ5, fact32WK4YCGFFUW, factUVLHDS6XTOTE, factINS5SVFKZ7FT, factI4VSFHMRSWHU, fact4P7VIQ53MKR6, factBFN34MWZQSPR, factOFIDYEJU4MTD, factKBSE6HQ7Z5V7, factUTO4BL676ATX, factGSMQQVTBD7BP, fact7W7SFG2DLK7V, factZHKT7JSSTLSX, factWJOHDOIWBAUH, factY7CG2J4IDBGS, factBB552V32SSGJ, factOPVP7JSV4JDZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false factIKQALZ6E4NJ3) (dec_false factY6Z77FL76MXH) (dec_false fact5IQD3F4RLW4Y) (dec_false factXNM4YHTJQMVP) (dec_false factQYWPFTDGO7EO) (dec_false factMSD5UVNBJLSM) (dec_false fact6POXNUB74UNF) (dec_false factRBC5CEAHP3TS) (dec_true factLTNSYJYS43IQ) (dec_true factCAEMD3SYKHAJ) (dec_true factRRETJ4HRNCBF) (dec_true factJUMNO37ABTJ5) (dec_true fact32WK4YCGFFUW) (dec_true factUVLHDS6XTOTE) (dec_false factINS5SVFKZ7FT) (dec_false factI4VSFHMRSWHU) (dec_true fact4P7VIQ53MKR6) (dec_true factBFN34MWZQSPR) (dec_false factOFIDYEJU4MTD) (dec_false factKBSE6HQ7Z5V7) (dec_false factUTO4BL676ATX) (dec_false factGSMQQVTBD7BP) (dec_false fact7W7SFG2DLK7V) (dec_false factZHKT7JSSTLSX) (dec_false factWJOHDOIWBAUH) (dec_true factY7CG2J4IDBGS) (dec_true factBB552V32SSGJ) (dec_false factOPVP7JSV4JDZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact7JIZIIMGAUJQ, fact2ATV4MWZS4U3⟩, realises112⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨factBR2CD5N3JROD, factTTBQT4N3OCSJ, factT4XKLFHVNRGH, factILCR3QRQ735L, fact6V5WCXEZ4HHO, factRHJUBB3ONTWF, factXNRV3TTSRYO6, fact7KOORVB2AKQJ, factODFTC67TWR3E, factEVQR4MZANB6B, factN37DAPO5UZVX, factMDTZRKHKA25F, fact4PXICHUQHZLS, factVPVGCGO2PQXK, factSNK3ANCRPJYY, factON226C5ZHBYF, factJOEDAHPAV5RH, factF3CTDJHWT27Z, factYQYXMBOYFDX4, factVN7PJZ6QMR37, factXLPHAUQ7A3IM, factHSXWIGUJ7WIV, fact5ESAGR7VDUCM, factPQV46KSMK22K, factAOEFERRFDRQR, fact7D2LWJF7HETG, factDWAS7SMKHLPQ, fact46XUUX3ENZMK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false factBR2CD5N3JROD) (dec_false factTTBQT4N3OCSJ) (dec_true factT4XKLFHVNRGH) (dec_true factILCR3QRQ735L) (dec_false fact6V5WCXEZ4HHO) (dec_true factRHJUBB3ONTWF) (dec_true factXNRV3TTSRYO6) (dec_true fact7KOORVB2AKQJ) (dec_true factODFTC67TWR3E) (dec_true factEVQR4MZANB6B) (dec_true factN37DAPO5UZVX) (dec_true factMDTZRKHKA25F) (dec_true fact4PXICHUQHZLS) (dec_true factVPVGCGO2PQXK) (dec_false factSNK3ANCRPJYY) (dec_true factON226C5ZHBYF) (dec_true factJOEDAHPAV5RH) (dec_true factF3CTDJHWT27Z) (dec_true factYQYXMBOYFDX4) (dec_false factVN7PJZ6QMR37) (dec_false factXLPHAUQ7A3IM) (dec_false factHSXWIGUJ7WIV) (dec_false fact5ESAGR7VDUCM) (dec_false factPQV46KSMK22K) (dec_false factAOEFERRFDRQR) (dec_false fact7D2LWJF7HETG) (dec_false factDWAS7SMKHLPQ) (dec_true fact46XUUX3ENZMK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨factEWVCHEAPZ6QD, factH7IDQMSR6K4P⟩, realises158⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
