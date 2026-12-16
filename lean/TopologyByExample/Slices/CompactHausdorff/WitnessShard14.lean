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
import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.Presentation.Cells
import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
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
public import TopologyByExample.Theorems.FortSpaces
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
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spHMJ7G57FF6E6 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spOS65CIN6PKXA := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev spVJPVXP32B2DJ := (ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))
private noncomputable abbrev spWCV2RQBTL5SF := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev spYOAX7WA57SZZ := TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spPNK57MJOISS6 := (TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)
private noncomputable abbrev spMXIHINLKJDO4 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6T6ORXZJM6AJ := (ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev spT65LWCS4IIAR := (ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev sp3HFFEOHZQ7CT := (ℕ → Bool) × (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h4 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h4
private theorem factWDQ4ZNMXQ4RP : ¬(Finite (sp3HFFEOHZQ7CT)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h5 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factV4OUR7TECTXA : ¬(Countable (sp3HFFEOHZQ7CT)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h9 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factPCOBUN6OJ3FE : Cardinal.mk (sp3HFFEOHZQ7CT) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZAWA42PZE7XQ Shared01.factEMGS4N55NZXA (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)) (h1 := h1) (h2 := h2))
private theorem factWIEW5KCZLMTP : TopologyByExample.WeightAtMostContinuum (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factB7Q2SONAZNSJ (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6XVFFSAGHFLD : ¬(TopologicalSpace.MetrizableSpace (sp3HFFEOHZQ7CT)) :=
  have _h16 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h17 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact65CBKLQEFMP6 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factG6LS2EXZFNP3 : TopologicalSpace.SeparableSpace (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factSSZ5MT6TJ7TC (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factYNFWXNGSVCGY : ∀ S : Set (Set (sp3HFFEOHZQ7CT)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factG6LS2EXZFNP3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp3HFFEOHZQ7CT)))
private theorem factB5KRDSFZMBTY : FirstCountableTopology (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factRNSTAMWE3J3H Shared01.factA63NVSGGRKAG (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBBJIO4NSIJQI : FrechetUrysohnSpace (sp3HFFEOHZQ7CT) :=
  propLogic2ONNXVYZFURY _ _ factB5KRDSFZMBTY (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3HFFEOHZQ7CT)))
private theorem fact3VLA43DYJJNO : SequentialSpace (sp3HFFEOHZQ7CT) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factRNSTAMWE3J3H Shared01.factP4NTPMIEM6TP («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQQZLN5SMAV76 : TopologyByExample.CountablyTightSpace (sp3HFFEOHZQ7CT) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factE6LKLEVN3DST Shared01.factUUCO5DOJGJFC Shared01.factI725FCJH3NVG («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUKJCBHMAR36B : TopologyByExample.RadialSpace (sp3HFFEOHZQ7CT) :=
  propLogic2ONNXVYZFURY _ _ factBBJIO4NSIJQI (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3HFFEOHZQ7CT)))
private theorem factDQYWCI6MSOC4 : SeqCompactSpace (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factVYGS5PGUWMYV (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHJOUD56X7DM2 : TopologyByExample.HasNontrivialConvergentSequence (sp3HFFEOHZQ7CT) :=
  have _h36 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h37 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factNB2WP66CPEAY : ¬(TopologyByExample.ContainsBetaNat (sp3HFFEOHZQ7CT)) :=
  propLogic2LID34P6SCUI _ _ factQQZLN5SMAV76 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp3HFFEOHZQ7CT)))
private theorem factFK4JU3OTVXD5 : ¬(PerfectlyNormalSpace (sp3HFFEOHZQ7CT)) :=
  have _h42 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factNLV2U3WPK5HJ («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCWWUOVYCPFNL : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3HFFEOHZQ7CT)) :=
  have _h45 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h46 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact3LUOAQLE76T3 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQDAW7TPDXUVC : ¬(CompletelyNormalSpace (sp3HFFEOHZQ7CT)) :=
  have _h49 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factK7EQZ7JVTK5G («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJT3DWQUFQ5LE : ¬(TopologyByExample.HereditarilySeparableSpace (sp3HFFEOHZQ7CT)) :=
  have _h52 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h53 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact4DGTQ2BEY3LT («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUYTZMOYFP47C : ¬(TopologyByExample.ScatteredSpace (sp3HFFEOHZQ7CT)) :=
  have _h56 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h57 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factKHK76MHD7D53 : ¬(ZeroDimensionalSpace (sp3HFFEOHZQ7CT)) :=
  have _h60 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h61 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIHLEG57BBU3F («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factAPHUPKPX6GMG : ¬(ExtremallyDisconnected (sp3HFFEOHZQ7CT)) :=
  have _h64 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEGPAHFT737NF : ¬(TopologyByExample.FSpace (sp3HFFEOHZQ7CT)) :=
  have _h67 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h68 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factV3JO3I6VEFVK : ¬(∃ o : LinearOrder (sp3HFFEOHZQ7CT), @OrderTopology (sp3HFFEOHZQ7CT) _ o.toPreorder) :=
  have _h71 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h72 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared01.fact3IBJFTWI3RUR Shared01.factGPLGFUPIBT24 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factPPERLYQW54W7 : ¬(TopologyByExample.DyadicSpace (sp3HFFEOHZQ7CT)) :=
  have _h75 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h76 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGFBWPIXXCZBY («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factMCTYIXHVBKBB : ¬(TopologyByExample.EberleinCompactSpace (sp3HFFEOHZQ7CT)) :=
  have _h79 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h80 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIEKGLHO7YNQF («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCSRZSAHBMBDA : ¬(TopologyByExample.CorsonCompactSpace (sp3HFFEOHZQ7CT)) :=
  have _h83 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h84 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUWHX45Y3O24W («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDRNG7F7YAGRT : ¬(PreconnectedSpace (sp3HFFEOHZQ7CT)) :=
  have _h87 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h88 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factVADBOXJ2A74K : CompactSpace (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV Shared01.fact3IBJFTWI3RUR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
private theorem factOXU4TDWCLXK2 : T2Space (sp3HFFEOHZQ7CT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST Shared01.factCD4GP2WXJEGX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQ4554BANPSWP : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h96 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h96
private theorem factWGTIN37MSJS6 : ¬(Finite (spMXIHINLKJDO4)) :=
  have _h95 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h97 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factMATTVTG6Z4CS : ¬(Countable (spMXIHINLKJDO4)) :=
  have _h100 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h101 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factLVUHYMZGYVOC : Cardinal.mk (spMXIHINLKJDO4) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZAWA42PZE7XQ Shared01.factLEKF6G35IW7T (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)) (h1 := h1) (h2 := h2))
private theorem fact7MSGFKGSUZRV : TopologyByExample.WeightAtMostContinuum (spMXIHINLKJDO4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factP5HOSEHRKAKJ (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factWJCULY42LSKT : ¬(TopologicalSpace.MetrizableSpace (spMXIHINLKJDO4)) :=
  have _h108 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h109 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGAC6U45AYHAH («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factBLMKV6UPM4ER : ¬(TopologicalSpace.SeparableSpace (spMXIHINLKJDO4)) :=
  have _h112 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factOBDQG3PBW3GX («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factVC55N3WSLJRI : ¬(∀ S : Set (Set (spMXIHINLKJDO4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h115 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factDD45PIVKUR2P («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact6P5NGCIGBKZE : ¬(FirstCountableTopology (spMXIHINLKJDO4)) :=
  have _h118 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factHSXXWUSJ7WKL («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factROIUDT5W364R : ¬(SequentialSpace (spMXIHINLKJDO4)) :=
  have _h122 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h123 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact4UKUE22FHHTM : ¬(FrechetUrysohnSpace (spMXIHINLKJDO4)) :=
  propLogicHSOW4744KAQM _ _ factROIUDT5W364R (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spMXIHINLKJDO4)))
private theorem factWRW25A5PF27O : ¬(TopologyByExample.CountablyTightSpace (spMXIHINLKJDO4)) :=
  have _h127 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h128 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factORLJPMSDLB6T : ¬(TopologyByExample.RadialSpace (spMXIHINLKJDO4)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ Shared01.fact5GLI347YJ3VN Shared01.factZURRHSNF35KK Shared01.factGPIYWK2LOKOY («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factDG3MT2AEWAR6 : SeqCompactSpace (spMXIHINLKJDO4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factMGP5QLGHJWZ5 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factX2Q5WIZDG2SO : TopologyByExample.HasNontrivialConvergentSequence (spMXIHINLKJDO4) :=
  have _h135 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h136 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factA6M54EBL35QN : T2Space (spMXIHINLKJDO4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST Shared01.factL544KUHROBJD (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factV7CENIYCWKC7 : ¬(TopologyByExample.ContainsBetaNat (spMXIHINLKJDO4)) :=
  propLogicZGL55DEJL2HQ _ _ _ factA6M54EBL35QN factDG3MT2AEWAR6 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (spMXIHINLKJDO4)))
private theorem factA7KBAZDBCSZQ : ¬(PerfectlyNormalSpace (spMXIHINLKJDO4)) :=
  have _h143 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factHZ6YPBRZK2WB («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factG5OYVSQPO3J2 : ¬(TopologyByExample.HereditarilyParacompactSpace (spMXIHINLKJDO4)) :=
  have _h146 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h147 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQK5IEIFC2KD5 : ¬(CompletelyNormalSpace (spMXIHINLKJDO4)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ Shared01.factHZ6YPBRZK2WB Shared01.fact5GLI347YJ3VN Shared01.factRNSTAMWE3J3H Shared01.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact7HUQ3QNXPFW7 : ¬(TopologyByExample.HereditarilySeparableSpace (spMXIHINLKJDO4)) :=
  have _h152 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h153 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factCNBA7FKZPPHI («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factXYL4EULZVYL7 : ¬(TopologyByExample.ScatteredSpace (spMXIHINLKJDO4)) :=
  have _h156 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h157 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSXXFPPEFHRPB : ZeroDimensionalSpace (spMXIHINLKJDO4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factGEQMZFXENIYF Shared01.factZIPIIYJQBRDN (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact5ZUWZSKZYR4S : ¬(ExtremallyDisconnected (spMXIHINLKJDO4)) :=
  have _h162 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factTNBZLE6HY62H : ¬(TopologyByExample.FSpace (spMXIHINLKJDO4)) :=
  have _h165 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h166 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5U6N3CRJSJ6W : ¬(∃ o : LinearOrder (spMXIHINLKJDO4), @OrderTopology (spMXIHINLKJDO4) _ o.toPreorder) := by
  have h169 : (∃ o : LinearOrder (spMXIHINLKJDO4), @OrderTopology (spMXIHINLKJDO4) _ o.toPreorder) → (CompletelyNormalSpace (spMXIHINLKJDO4)) := by
    clear * -
    let X : Type _ := spMXIHINLKJDO4
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (spMXIHINLKJDO4))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (spMXIHINLKJDO4))
  have h168 : ¬(∃ o : LinearOrder (spMXIHINLKJDO4), @OrderTopology (spMXIHINLKJDO4) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (spMXIHINLKJDO4)) (∃ o : LinearOrder (spMXIHINLKJDO4), @OrderTopology (spMXIHINLKJDO4) _ o.toPreorder) factQK5IEIFC2KD5 h169
  exact h168
private theorem factU3XUCKZIX6R5 : ¬(TopologyByExample.DyadicSpace (spMXIHINLKJDO4)) :=
  have _h171 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h172 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSOFVYUDEPZTM («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact34MKPSYXXWJH : ¬(TopologyByExample.EberleinCompactSpace (spMXIHINLKJDO4)) :=
  have _h175 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h176 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQDCORZ3XYPOX : ¬(TopologyByExample.CorsonCompactSpace (spMXIHINLKJDO4)) :=
  have _h179 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h180 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factP7V6JYWK4THF : ¬(PreconnectedSpace (spMXIHINLKJDO4)) :=
  have _h183 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h184 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factOBT5K4LZG7EN : CompactSpace (spMXIHINLKJDO4) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV Shared01.factAIZ67CZPNW6O (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact3PCI24ENLMYF : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factFFB4FLLUSQ2K (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem factEZX2MB4PGGYV : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic65OWCPMFE6TS _ _ fact3PCI24ENLMYF («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem factFXHA65XNTCP6 : ¬(Finite (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEZX2MB4PGGYV («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factZRLES25Y2THW : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.omegaOne
private theorem factZB6ASR4NVNGO : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic5WFBFOOQH3TN _ _ factZRLES25Y2THW (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem factCBN6ADZ6IDU4 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic65OWCPMFE6TS _ _ factZB6ASR4NVNGO («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem factRZRLNHSGKNPL : ¬(Countable (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCBN6ADZ6IDU4 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factPDLHN3BAPNWW : ¬(Cardinal.mk (spOS65CIN6PKXA) ≤ Cardinal.continuum) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCHOMW66S57IZ («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact4A5XWFW4P6GU : ¬(TopologyByExample.WeightAtMostContinuum (spOS65CIN6PKXA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMYXNTAFF26FD («conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factOLYB47RVF5L6 : ¬(TopologicalSpace.MetrizableSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGAC6U45AYHAH («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factHVHAIYOHUO5H : ¬(TopologicalSpace.SeparableSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOBDQG3PBW3GX («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factARWWAEIDBGXL : ¬(∀ S : Set (Set (spOS65CIN6PKXA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDD45PIVKUR2P («conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factBR6LQ5CRYVLY : ¬(FirstCountableTopology (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHSXXWUSJ7WKL («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factF24XSF4LRVKY : ¬(FrechetUrysohnSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factP2OIIUDCY7P7 : ¬(SequentialSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factNXQLNOW7GXWB : ¬(TopologyByExample.CountablyTightSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact7D3QZG3KHUNZ : TopologyByExample.RadialSpace (spOS65CIN6PKXA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2LH7U5PDNGNT Shared01.fact36IUZHOPSGJH («conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact2MNMMY7PJOMD : SeqCompactSpace (spOS65CIN6PKXA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMGP5QLGHJWZ5 Shared01.factLG7IVIS3MV7U («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factYZBFWDCTUUWD : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ Shared01.factPFVCTJAWE3TN (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
private theorem factNC2T23T56SVA : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
private theorem factL26MC52ZZ6NR : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNC2T23T56SVA (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
private theorem factTEMCBTUMLK3V : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYZBFWDCTUUWD factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factTLC6XMQGC5QA : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic64LFZQ3K5FAQ _ _ _ Shared01.factTRFS4PSNK5OC factTEMCBTUMLK3V (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
private theorem factH33WZEUVHPEE : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne) :=
  propLogicOVQ5B3QYRHE2 _ _ factTLC6XMQGC5QA (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact4PVGJV42AUBV : TopologyByExample.HasNontrivialConvergentSequence (spOS65CIN6PKXA) :=
  propLogic6MSAPPXFRMD7 _ _ _ factH33WZEUVHPEE («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factJ7SKN6VZL23S : ¬(TopologyByExample.ContainsBetaNat (spOS65CIN6PKXA)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factNPO35C7KRHRH Shared01.factMJJA5JFN4W4P («conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factU6MJPA57FM5Q : ¬(PerfectlyNormalSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHZ6YPBRZK2WB («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factHJWGPTZAPEZ6 : ¬(TopologyByExample.HereditarilyParacompactSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factGOHIPDDT7F4F : ¬(CompletelyNormalSpace (spOS65CIN6PKXA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFDJNCNBSCINI («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factVOL5X6GZ23TL : ¬(TopologyByExample.HereditarilySeparableSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNBA7FKZPPHI («conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factC35WAWBIY4W7 : ¬(TopologyByExample.ScatteredSpace (spOS65CIN6PKXA)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factN7MMZWOOBANB («conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact7R77CV44MB33 : ZeroDimensionalSpace (spOS65CIN6PKXA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZIPIIYJQBRDN Shared01.factESWRAVVFAC3D («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW3KWK4JTSDCE : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h252 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne)
    have h251 : TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) Shared01.factGSBMQ3UJGMFN h252
    exact h251
private theorem factEX7IXIQKIYLT : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic7P4VMALEVM6E _ _ _ factW3KWK4JTSDCE factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.go-space-extremally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem factZLQGQELZOXX5 : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicFMFBO3QBI4TO _ _ factEX7IXIQKIYLT («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem factXUXVD2ZTIHGO : ¬(ExtremallyDisconnected (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZLQGQELZOXX5 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factEZ5GVZAS5IF7 : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicXNMFIWURJSDA _ _ _ _ Shared01.factGH3LC7OEYI4T Shared01.factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem factUAJXVPVNLZ5N : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ factEZ5GVZAS5IF7 Shared01.factL544KUHROBJD factH33WZEUVHPEE (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem factIWSN7H476EME : ¬(TopologyByExample.FSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUAJXVPVNLZ5N («conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factWN3TY2IVDB62 : ¬(∃ o : LinearOrder (spOS65CIN6PKXA), @OrderTopology (spOS65CIN6PKXA) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factAIZ67CZPNW6O Shared01.factJKHK3BGLW56W Shared01.factYTKKV7AVD4DS («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factJRP5WVFFDFO6 : ¬(TopologyByExample.DyadicSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSOFVYUDEPZTM («conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factRN536UTWPLNJ : ¬(TopologyByExample.EberleinCompactSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact2IEDUJHHFYLD : ¬(TopologyByExample.CorsonCompactSpace (spOS65CIN6PKXA)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h274 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYGSSKC55WRCA : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := by
  have h273 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h273
  have h275 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  let : Nonempty TopologyByExample.FortTwoToC.Space := h275
  have h272 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  exact h272
private theorem factBFJOTDM64S7W : ¬(PreconnectedSpace (spOS65CIN6PKXA)) :=
  have _h271 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  have _h276 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := conditionYGSSKC55WRCA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem factVCP47NWI6B3K : CompactSpace (spOS65CIN6PKXA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAIZ67CZPNW6O Shared01.factJKHK3BGLW56W («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact3OWQ225PGDMJ : T2Space (spOS65CIN6PKXA) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factL544KUHROBJD Shared01.factV5KQBAL5PTXM («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact3XUMADISS3RX : ¬(Finite (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEZX2MB4PGGYV («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factNGIFGFFFRBX4 : ¬(Countable (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factCBN6ADZ6IDU4 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factMXD2IXHE7447 : Cardinal.mk (spWCV2RQBTL5SF) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLEKF6G35IW7T Shared01.fact7X4WIDNPUF67 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem fact2QRWEI333EE6 : TopologyByExample.WeightAtMostContinuum (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factP5HOSEHRKAKJ Shared01.factHYT7H5AF744G («conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factWO3H3TTRHA3D : ¬(TopologicalSpace.MetrizableSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGAC6U45AYHAH («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factEZNW4YLL4MOW : ¬(TopologicalSpace.SeparableSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOBDQG3PBW3GX («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factVTM54A75XEI2 : ¬(∀ S : Set (Set (spWCV2RQBTL5SF)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDD45PIVKUR2P («conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factRMITRWTN4UYO : ¬(FirstCountableTopology (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHSXXWUSJ7WKL («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factBMEKOGTBQZXY : ¬(FrechetUrysohnSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factVMD5QFSDGRKF : ¬(SequentialSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factBQJKW77YRHOM : ¬(TopologyByExample.CountablyTightSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factHARUUN4TR7HR : TopologyByExample.RadialSpace (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact2LH7U5PDNGNT Shared01.fact5STVS6CQE5AA («conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factTUY7YRJNRJF4 : SeqCompactSpace (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMGP5QLGHJWZ5 Shared01.factERZN7FI3T52G («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factO2IJLJVUUS4A : TopologyByExample.HasNontrivialConvergentSequence (spWCV2RQBTL5SF) :=
  propLogic6MSAPPXFRMD7 _ _ _ factH33WZEUVHPEE («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factK3TTQU5V422C : ¬(TopologyByExample.ContainsBetaNat (spWCV2RQBTL5SF)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factNPO35C7KRHRH Shared01.fact4P5LRPGKQMPI («conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factNKFQLMJD2EUR : ¬(PerfectlyNormalSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factHZ6YPBRZK2WB («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factAUPA3I3Q7JEC : ¬(TopologyByExample.HereditarilyParacompactSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factNVTG66AKJJJ6 : ¬(CompletelyNormalSpace (spWCV2RQBTL5SF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7R5TJZX6SMP3 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factVW7WCVPBTSRH : ¬(TopologyByExample.HereditarilySeparableSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNBA7FKZPPHI («conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33CIWE6LXOFH : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h323 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h323
private theorem factQUKHDT2GPRPP : ¬(TopologyByExample.ScatteredSpace (sp6T6ORXZJM6AJ)) :=
  have _h322 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h324 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNTW7OD7WQTW2 : ¬(TopologyByExample.ScatteredSpace (spWCV2RQBTL5SF)) :=
  propLogicEORSNBC7IGRK _ _ _ factQUKHDT2GPRPP («conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem fact47QHGVLQC35C : ZeroDimensionalSpace (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZIPIIYJQBRDN Shared01.factP6NOIUMP6Q32 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factLXDAGKEVIHM2 : ¬(ExtremallyDisconnected (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZLQGQELZOXX5 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factRJZU5N7L7GAE : ¬(TopologyByExample.FSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUAJXVPVNLZ5N («conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factQLRPOHHSQG3N : ¬(∃ o : LinearOrder (spWCV2RQBTL5SF), @OrderTopology (spWCV2RQBTL5SF) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factAIZ67CZPNW6O Shared01.factV63OHN44EKMS Shared01.factX6ZB4RHMUJJZ («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factGDGPKGRC7GJN : ¬(TopologyByExample.DyadicSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSOFVYUDEPZTM («conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factSCVTPW6KKMJC : ¬(TopologyByExample.EberleinCompactSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factI2H2QXCZGHQJ : ¬(TopologyByExample.CorsonCompactSpace (spWCV2RQBTL5SF)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3YEPR6WA76EE : Nonempty (sp6T6ORXZJM6AJ) := by
  have h344 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  let : Nonempty (ℕ → Bool) := h344
  have h345 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h345
  have h343 : Nonempty (sp6T6ORXZJM6AJ) := inferInstance
  exact h343
private theorem factN3L5VVKHH7RL : ¬(PreconnectedSpace (spWCV2RQBTL5SF)) :=
  have _h342 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  have _h346 : Nonempty (sp6T6ORXZJM6AJ) := condition3YEPR6WA76EE
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem fact36PXNPNJBAOY : CompactSpace (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAIZ67CZPNW6O Shared01.factV63OHN44EKMS («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem factZXMRHXHBVE47 : T2Space (spWCV2RQBTL5SF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factL544KUHROBJD Shared01.factGYS4H66Z6SGM («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := (sp6T6ORXZJM6AJ)))
private theorem fact6PJEP7JNCEGW : ¬(Finite (spVJPVXP32B2DJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factPZE45L642ZWY : ¬(Countable (spVJPVXP32B2DJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factFW7J2TMSH6PQ : ¬(Cardinal.mk (spVJPVXP32B2DJ) ≤ Cardinal.continuum) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factNYJO34GWZUEZ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factENJ7U7B6Z4R6 : ¬(TopologyByExample.WeightAtMostContinuum (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factT2AUFA56DNSJ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factAMIYJZHN2M2X : ¬(TopologicalSpace.MetrizableSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factGCAGJQERCYSW («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factDBDJT4E67XVC : ¬(TopologicalSpace.SeparableSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factDPDRZAWTH7FS («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factRO73LPJT7KGU : ¬(∀ S : Set (Set (spVJPVXP32B2DJ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact2NFOSIXEIDZR («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact44QHHT7QQRBJ : ¬(FirstCountableTopology (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factL2WAII3MJK56 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factP7IW3TYZFISP : ¬(FrechetUrysohnSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factF42NMY2N4JIV («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact3PZ3KCJCG2WV : ¬(SequentialSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBPHNV4U2EARN («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factUHMYYHHSQVEX : ¬(TopologyByExample.CountablyTightSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factKZMQEVBT5TNY («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factNCM26LYVDYJV : TopologyByExample.RadialSpace (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGHDVPNCEIFKI Shared01.fact6KRODGVNXVJM («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factR37V77VDALQ5 : SeqCompactSpace (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factY5UFCXZV2M3N («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact43MGROP3OIUR : TopologyByExample.HasNontrivialConvergentSequence (spVJPVXP32B2DJ) :=
  propLogicLCZJEQRNWAJB _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factMHW6OHUB4WRP : ¬(TopologyByExample.ContainsBetaNat (spVJPVXP32B2DJ)) :=
  propLogicHHXNY4GWFWA3 _ _ _ Shared01.factEREFWQ6V76DC Shared01.fact2BWIWUGMXA5K («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact3JAL6YPVD7X2 : ¬(PerfectlyNormalSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBTEYCEFW4QQQ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact3JB5FKLVALVO : ¬(TopologyByExample.HereditarilyParacompactSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factK6IEOVML4IIM («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factAFGM4GWDAPVZ : CompletelyNormalSpace (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factKSLWHEGVZ7VW Shared01.factEZSBPIMHYRNX («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factBWCUVALJMRT3 : ¬(TopologyByExample.HereditarilySeparableSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factRSX7KJA24Q45 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factIYFARZ2HDORC : ¬(TopologyByExample.ScatteredSpace (spVJPVXP32B2DJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factWIN66XFJTKLA : ZeroDimensionalSpace (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGEQMZFXENIYF Shared01.fact6CCNVU4PXHJ7 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factUL2QFGCXYYIQ : ¬(ExtremallyDisconnected (spVJPVXP32B2DJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem fact6NSTQPR3HQ3W : ¬(TopologyByExample.FSpace (spVJPVXP32B2DJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factPHOAYIRP5ZBY : ¬(∃ o : LinearOrder (spVJPVXP32B2DJ), @OrderTopology (spVJPVXP32B2DJ) _ o.toPreorder) :=
  propLogicDQWBWCXTILRU _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factLG6YCSK2LA6P Shared01.fact6U6QZAVHYWNP («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factI27KEFFDPFFH : ¬(TopologyByExample.DyadicSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factOJRYBSU4GOX2 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factUXD5YQEELGMT : ¬(TopologyByExample.EberleinCompactSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factIOA3GNBTDCYB («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factBTVMG56VEREV : ¬(TopologyByExample.CorsonCompactSpace (spVJPVXP32B2DJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJLG5AZFGZMT2 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUXZWOBJNRL6W : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) := by
  have h409 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  let : Nonempty TopologyByExample.FortTwoToC.Space := h409
  have h408 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) := inferInstance
  exact h408
private theorem factX3TQS2YGCWNK : ¬(PreconnectedSpace (spVJPVXP32B2DJ)) :=
  have _h407 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h410 : Nonempty ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) := conditionUXZWOBJNRL6W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factC65A4OWCAWWG : CompactSpace (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factD66FVHDWD7OV Shared01.factLG6YCSK2LA6P («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factLEI22Y4ORHPN : T2Space (spVJPVXP32B2DJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factE6LKLEVN3DST Shared01.factOWSKD5YBZ25H («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))
private theorem factUWVUJGGAAPKC : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem factNUCWAYSHJBAM : ¬(Finite (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factUWVUJGGAAPKC («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factEYBB2HVQASXX : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factI4CIH7HY653J («conditional_rule.alexandroff-duplicate-countable» (X := (ℕ → Bool)))
private theorem factQE2QVLLHDWOZ : ¬(Countable (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEYBB2HVQASXX («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factKP4RMGMWP44P : Cardinal.mk (spHMJ7G57FF6E6) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQAHRRFPIUSEZ Shared01.factLEKF6G35IW7T («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factUCW6CKUHYUDO : TopologyByExample.WeightAtMostContinuum (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYLSRZDC6GL7L Shared01.factP5HOSEHRKAKJ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factF4WXUGVCOZPR : ¬(TopologicalSpace.MetrizableSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQSNBNAICVQZC («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factVEKPQFUWKXLE : ¬(TopologicalSpace.SeparableSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCXZM6464L3HT («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factHVWHDJE7L64D : ¬(∀ S : Set (Set (spHMJ7G57FF6E6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3J6L3TXIJNFU («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factDN74J4POOTYX : ¬(FirstCountableTopology (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHSXXWUSJ7WKL («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factKNC7ZO2D362W : ¬(FrechetUrysohnSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factJEGDLCJEPOZV : ¬(SequentialSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact6EPRBWIJREPO : ¬(TopologyByExample.CountablyTightSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSC46FW7DSXLT : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factGHDVPNCEIFKI («conditional_rule.alexandroff-duplicate-radial» (X := (ℕ → Bool)))
private theorem factTLRWOQS5S3EN : TopologyByExample.RadialSpace (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ factSC46FW7DSXLT Shared01.fact2LH7U5PDNGNT («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factFESHBDRIMYYT : SeqCompactSpace (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH2AHY6CG4IWW Shared01.factMGP5QLGHJWZ5 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact6LADFWVW5UCH : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem factHTZ75P6ZIUYD : TopologyByExample.HasNontrivialConvergentSequence (spHMJ7G57FF6E6) :=
  propLogic6MSAPPXFRMD7 _ _ _ fact6LADFWVW5UCH («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factUXZWPT4YHREO : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
private theorem factRN5UJCZS4F4E : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2LID34P6SCUI _ _ factUXZWPT4YHREO (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factD62ZNSX3JPPL : ¬(TopologyByExample.ContainsBetaNat (spHMJ7G57FF6E6)) :=
  propLogicSDYYPOFVIXUN _ _ _ factRN5UJCZS4F4E Shared01.factNPO35C7KRHRH («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factBKXZFDDLJMAP : ¬(PerfectlyNormalSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factM4TM5SNPEIIX («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factD4I64VOCXJQB : ¬(TopologyByExample.HereditarilyParacompactSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factAZYMLBUTRFSL : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ Shared01.factKSLWHEGVZ7VW («conditional_rule.alexandroff-duplicate-completely-normal» (X := (ℕ → Bool)))
private theorem factPLE53HVCEMRQ : CompletelyNormalSpace (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ factAZYMLBUTRFSL Shared01.factMTBWGPBT4Z2B («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factMMUZWED6WBBE : ¬(TopologyByExample.HereditarilySeparableSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNWYNY2YDFVHN («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact4ZP32X2YN4CC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.alexandroff-duplicate-scattered» (X := (ℕ → Bool)))
private theorem factBJ3S2JMKZYZS : ¬(TopologyByExample.ScatteredSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact4ZP32X2YN4CC («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factWVV7VQD7P4ZF : ZeroDimensionalSpace (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factC64RAF3DNLIU Shared01.factZIPIIYJQBRDN («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSX74XAKANO5S : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.alexandroff-duplicate-extremally-disconnected» (X := (ℕ → Bool)))
private theorem factGBVWCVD4RP7S : ¬(ExtremallyDisconnected (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factSX74XAKANO5S («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ factDWDE2TH7222K Shared01.factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
private theorem factIAFE2CAOFEYF : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factHLFWBCIC7ETO (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
private theorem factMZNJFDTAKARL : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIAFE2CAOFEYF («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
private theorem factMHTJD72XGWDD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factMZNJFDTAKARL («conditional_rule.alexandroff-duplicate-functionally-hausdorff» (X := (ℕ → Bool)))
private theorem fact7ZBMLWGZDK4F : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factZIAOTL3BEJVR (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem factKB7JTO5FV2AY : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ fact7ZBMLWGZDK4F («conditional_rule.alexandroff-duplicate-sequentially-discrete» (X := (ℕ → Bool)))
private theorem factMPTOXAF56HZH : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factMHTJD72XGWDD factKB7JTO5FV2AY (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factREOCDF7C7YTF : ¬(TopologyByExample.FSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factMPTOXAF56HZH («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factPTNCIRGG3D3R : ¬(∃ o : LinearOrder (spHMJ7G57FF6E6), @OrderTopology (spHMJ7G57FF6E6) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factAIZ67CZPNW6O Shared01.factPAPHR2ZFGNVD («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factMAQFN63AXTDQ : ¬(TopologyByExample.DyadicSpace (spHMJ7G57FF6E6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMRAG3HFSXI6Z («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factDL75MEXCI4ZE : ¬(TopologyByExample.EberleinCompactSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factRABSWONKZSL3 : ¬(TopologyByExample.CorsonCompactSpace (spHMJ7G57FF6E6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKP4MDLPLBWKL : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h503 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h503
private theorem fact5UKOOALBYK56 : ¬(PreconnectedSpace (spHMJ7G57FF6E6)) :=
  have _h504 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h505 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factNEKD6HZLCMVY : CompactSpace (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factAIZ67CZPNW6O («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factF3I64Z6HX54V : T2Space (spHMJ7G57FF6E6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMTUEYHXTSV3W Shared01.factL544KUHROBJD («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factWIANVSUMWIWM : ¬(Finite (sp6T6ORXZJM6AJ)) :=
  have _h512 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h513 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factJ5RNN2ABJAPB : ¬(Countable (sp6T6ORXZJM6AJ)) :=
  have _h516 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h517 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factSDLXIRRZE5IR : ¬(TopologicalSpace.MetrizableSpace (sp6T6ORXZJM6AJ)) :=
  have _h520 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h521 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factCQ2KEADZIQQ5 : TopologyByExample.HasNontrivialConvergentSequence (sp6T6ORXZJM6AJ) :=
  have _h524 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h525 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factEB5PEVVPIORM : ¬(ExtremallyDisconnected (sp6T6ORXZJM6AJ)) :=
  have _h528 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNQGLVB62BK65 : ¬(TopologyByExample.FSpace (sp6T6ORXZJM6AJ)) :=
  have _h531 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h532 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact74SHAEBUW54U : ¬(TopologyByExample.DyadicSpace (sp6T6ORXZJM6AJ)) :=
  have _h535 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h536 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factBLQGPDDZO4AV : TopologyByExample.EberleinCompactSpace (sp6T6ORXZJM6AJ) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factZAKMKN2Y7EEF Shared01.factTP5HOGYCI6LG (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factSGYD3FTWT3NY : ¬(PreconnectedSpace (sp6T6ORXZJM6AJ)) :=
  have _h541 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h542 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factO6LNJKCNMGNQ : ¬(Finite (spPNK57MJOISS6)) :=
  have _h545 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h546 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ factUWVUJGGAAPKC («conditional_rule.product-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factKVQS4HO4CYZW : ¬(Countable (spPNK57MJOISS6)) :=
  have _h549 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h550 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ factEYBB2HVQASXX («conditional_rule.product-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factDR3HKEKRPHK7 : Cardinal.mk (spPNK57MJOISS6) ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factQAHRRFPIUSEZ Shared01.factZAWA42PZE7XQ (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)) (h1 := h1) (h2 := h2))
private theorem factKA67B7MHFJVD : TopologyByExample.WeightAtMostContinuum (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factYLSRZDC6GL7L Shared01.fact4QQPIY6UIRTA (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factS6VS3NDQGNVP : ¬(TopologicalSpace.MetrizableSpace (spPNK57MJOISS6)) :=
  have _h557 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h558 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQSNBNAICVQZC («conditional_rule.product-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factH7MOHURIN4XI : ¬(TopologicalSpace.SeparableSpace (spPNK57MJOISS6)) :=
  have _h561 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factCXZM6464L3HT («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact5YVPCWLQCKKY : ¬(∀ S : Set (Set (spPNK57MJOISS6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h564 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.fact3J6L3TXIJNFU («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem fact5TQWYILHPEOO : FirstCountableTopology (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factGGJ36F4VEAKO Shared01.factRNSTAMWE3J3H (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factF3NECLUFS22W : FrechetUrysohnSpace (spPNK57MJOISS6) :=
  propLogic2ONNXVYZFURY _ _ fact5TQWYILHPEOO (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (spPNK57MJOISS6)))
private theorem factA7EHZYHUNMR7 : SequentialSpace (spPNK57MJOISS6) :=
  propLogic5NZIUHTSNP7B _ _ _ _ _ _ _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factMTUEYHXTSV3W Shared01.factGGJ36F4VEAKO Shared01.factXCM3CNSFADM4 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factITOHMMJSKTJW : TopologyByExample.CountablyTightSpace (spPNK57MJOISS6) :=
  propLogicQQKEV3KZTFF6 _ _ _ _ _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factMTUEYHXTSV3W Shared01.factIJJXE2CG42CZ Shared01.factUUCO5DOJGJFC («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factP7BADSAWVIRO : TopologyByExample.RadialSpace (spPNK57MJOISS6) :=
  propLogic2ONNXVYZFURY _ _ factF3NECLUFS22W (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spPNK57MJOISS6)))
private theorem factTSUD6INOHATU : SeqCompactSpace (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factH2AHY6CG4IWW Shared01.factFMHGCWFU3HG5 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factBHCIRJW3KS6R : TopologyByExample.HasNontrivialConvergentSequence (spPNK57MJOISS6) :=
  have _h579 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h580 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicVQRFM6QVM4GF _ _ _ fact6LADFWVW5UCH («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factJOU2KTOV3PEU : ¬(TopologyByExample.ContainsBetaNat (spPNK57MJOISS6)) :=
  propLogic2LID34P6SCUI _ _ factITOHMMJSKTJW (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (spPNK57MJOISS6)))
private theorem factPIRNL5HC6OKQ : ¬(PerfectlyNormalSpace (spPNK57MJOISS6)) :=
  have _h585 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factM4TM5SNPEIIX («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factKFQMYNIN36F3 : T2Space (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMTUEYHXTSV3W Shared01.factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factETW2BPGWX742 : ¬(CompletelyNormalSpace (spPNK57MJOISS6)) :=
  propLogicILIYUMPCGUUS _ _ _ _ _ _ _ _ _ Shared01.factM4TM5SNPEIIX Shared01.fact5GLI347YJ3VN Shared01.factRNSTAMWE3J3H Shared01.factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factRN7RFORONWUR : ¬(TopologyByExample.HereditarilyParacompactSpace (spPNK57MJOISS6)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKFQMYNIN36F3 factETW2BPGWX742 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spPNK57MJOISS6)))
private theorem factV4GLNY6PXNGL : ¬(TopologyByExample.HereditarilySeparableSpace (spPNK57MJOISS6)) :=
  have _h594 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h595 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ Shared01.factNWYNY2YDFVHN («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factRAYPWAQFXRQI : ¬(TopologyByExample.ScatteredSpace (spPNK57MJOISS6)) :=
  have _h598 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h599 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ fact4ZP32X2YN4CC («conditional_rule.product-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factRJN5QXUDDA5G : ZeroDimensionalSpace (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factC64RAF3DNLIU Shared01.factGEQMZFXENIYF (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factROB5BUXLPHAO : ¬(ExtremallyDisconnected (spPNK57MJOISS6)) :=
  have _h604 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factSX74XAKANO5S («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factOUBVE272PISG : ¬(TopologyByExample.FSpace (spPNK57MJOISS6)) :=
  have _h607 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h608 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicNACS6WE5I6RT _ _ _ factMPTOXAF56HZH («conditional_rule.product-f-space-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factX3UJGZ3VDOES : ¬(∃ o : LinearOrder (spPNK57MJOISS6), @OrderTopology (spPNK57MJOISS6) _ o.toPreorder) :=
  have _h611 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h612 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factPAPHR2ZFGNVD («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factM47JIITWUUXX : ¬(TopologyByExample.DyadicSpace (spPNK57MJOISS6)) :=
  have _h615 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h616 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMRAG3HFSXI6Z («conditional_rule.product-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factMZTP52I52FAX : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
private theorem factS54PIOXXD4VR : TopologyByExample.EberleinCompactSpace (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ factMZTP52I52FAX Shared01.factZAKMKN2Y7EEF (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factXAIU5XLBKE7M : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMZTP52I52FAX (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem factUZATXMK4VH2J : TopologyByExample.CorsonCompactSpace (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ factXAIU5XLBKE7M Shared01.fact4JYKWYJPG7LA (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factDJKLEBKN56KU : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  have _h626 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.alexandroff-duplicate-connected» (X := (ℕ → Bool)))
private theorem factQISL4MTTBOFQ : ¬(PreconnectedSpace (spPNK57MJOISS6)) :=
  have _h628 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := conditionKP4MDLPLBWKL
  have _h629 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic6X4LPGK4BAIJ _ _ _ factDJKLEBKN56KU («conditional_rule.product-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factJ2FMN5OP5XWY : CompactSpace (spPNK57MJOISS6) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact6EQQNG2OQ3DL Shared01.factD66FVHDWD7OV (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (ℕ → Bool)))
private theorem factVBCUGO2RV2ME : ¬(Finite (spT65LWCS4IIAR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factMSD2GRCEEGOU : ¬(Countable (spT65LWCS4IIAR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factB7JL3G5J65N4 : Cardinal.mk (spT65LWCS4IIAR) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAWA42PZE7XQ Shared01.factKCMSIYXW644X («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factX26JBLF3UHAA : TopologyByExample.WeightAtMostContinuum (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factOUOUR2PIL5A7 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factEA45LI3BGQT3 : ¬(TopologicalSpace.MetrizableSpace (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factXQCZAQDDISOT : ¬(TopologicalSpace.SeparableSpace (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factM4S42IVH2SWD : ¬(∀ S : Set (Set (spT65LWCS4IIAR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factIKZZGVLBUUN4 : ¬(FirstCountableTopology (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factD5QWM5Y7KFLH : FrechetUrysohnSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRVTVRTLUXKZB Shared01.factTHM5UX7HV42K («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact4KXZBIWVK5K6 : SequentialSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXCM3CNSFADM4 Shared01.factAYLDFLMK5VDH («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factOSZQDMTBUGZP : TopologyByExample.CountablyTightSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUUCO5DOJGJFC Shared01.factGU5KZCBFTLNH («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factJZPRZMKAABR4 : TopologyByExample.RadialSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHDVPNCEIFKI Shared01.factQA4ECVQTOUN4 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factF7EAR5B7RO2F : SeqCompactSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factXGT2H3YXZO2Q («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factCNUFY7CQ37TX : TopologyByExample.HasNontrivialConvergentSequence (spT65LWCS4IIAR) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factVXPNPVRVMDDU : ¬(TopologyByExample.ContainsBetaNat (spT65LWCS4IIAR)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factEREFWQ6V76DC Shared01.factRW7Q33CBEOWE («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factJMCMXIV6ALG3 : ¬(PerfectlyNormalSpace (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factYSL2P23FVTIE : TopologyByExample.HereditarilyParacompactSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factX2VNRG3JJ6VV Shared01.factFQXN36DDGMLT («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factZSDZGFFT4Y5Z : CompletelyNormalSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKSLWHEGVZ7VW Shared01.fact4UFAYPPJQZJG («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factRIHT5ND7GJTU : ¬(TopologyByExample.HereditarilySeparableSpace (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact7XJ42FHAL65H : ¬(TopologyByExample.ScatteredSpace (spT65LWCS4IIAR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factRF5Q6LZJIKUU : ZeroDimensionalSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.fact6KNDTE6ONL4G («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factFXHRKJF5NIOI : ¬(ExtremallyDisconnected (spT65LWCS4IIAR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factLYZNX7OXDHK7 : ¬(TopologyByExample.FSpace (spT65LWCS4IIAR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact2P64VC5KBN4B : ¬(∃ o : LinearOrder (spT65LWCS4IIAR), @OrderTopology (spT65LWCS4IIAR) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factD66FVHDWD7OV Shared01.factETN4BRUTGKJX Shared01.factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factPQARTYW5PDY5 : ¬(TopologyByExample.DyadicSpace (spT65LWCS4IIAR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factDHAIVXZAX2BA : TopologyByExample.EberleinCompactSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAKMKN2Y7EEF Shared01.factTP5HOGYCI6LG («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factWRFQ3IHTNMBC : TopologyByExample.CorsonCompactSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4JYKWYJPG7LA Shared01.factLUJEPORA3BDK («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact7B3JETOTI7NF : ¬(PreconnectedSpace (spT65LWCS4IIAR)) :=
  have _h688 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h689 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factEN7MEKSN2CFC : CompactSpace (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factETN4BRUTGKJX («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factC35AZQILGS4G : T2Space (spT65LWCS4IIAR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factQFEUWTQOGMLB («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNSZEQYBC2KS6 : ¬(SecondCountableTopology (spYOAX7WA57SZZ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factCE5UAIGJQ7HE («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factOOJT5PT4WTBD : ¬(Finite (spYOAX7WA57SZZ)) :=
  propLogicHSOW4744KAQM _ _ factNSZEQYBC2KS6 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spYOAX7WA57SZZ)))
private theorem factRLCS325PNW7G : ¬(TopologicalSpace.SeparableSpace (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factER7QJZGDO7KY («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factPZJLTLEBD7DS : ¬(Countable (spYOAX7WA57SZZ)) :=
  propLogicHSOW4744KAQM _ _ factRLCS325PNW7G (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (spYOAX7WA57SZZ)))
private theorem factKMWZJINZQLEM : ¬(Cardinal.mk (spYOAX7WA57SZZ) ≤ Cardinal.continuum) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2T26K76C47YY : ¬(TopologyByExample.WeightAtMostContinuum (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factYYZC7SN2ZFOL : ¬(TopologicalSpace.MetrizableSpace (spYOAX7WA57SZZ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factCDTIBGHOOEP6 : ¬(∀ S : Set (Set (spYOAX7WA57SZZ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factKDUE3J2QZEV7 : ¬(FirstCountableTopology (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factLHR45MMYOPOU : TopologyByExample.CorsonCompactSpace (spYOAX7WA57SZZ) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factC2LD6EID6CN2 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factLPB5MGL622PI : FrechetUrysohnSpace (spYOAX7WA57SZZ) :=
  propLogic2ONNXVYZFURY _ _ factLHR45MMYOPOU (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spYOAX7WA57SZZ)))
private theorem factDTFUZNGXAELF : SequentialSpace (spYOAX7WA57SZZ) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factDCC4QNC222MC («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factM7DOJI3OA6KR : TopologyByExample.CountablyTightSpace (spYOAX7WA57SZZ) :=
  propLogicKLL6N4T3N4IC _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factCYRCHJDVSCFT Shared01.factB5EROFDRKRVN («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factPNS5FG55IWU5 : TopologyByExample.RadialSpace (spYOAX7WA57SZZ) :=
  propLogic2ONNXVYZFURY _ _ factLPB5MGL622PI (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spYOAX7WA57SZZ)))
private theorem factILDKMERICQUS : SeqCompactSpace (spYOAX7WA57SZZ) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factYGZG7QJKMZ7F («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factPMZFC4LCXO3G : TopologyByExample.HasNontrivialConvergentSequence (spYOAX7WA57SZZ) :=
  have _h726 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factKN4TELSYWFCY : ¬(TopologyByExample.ContainsBetaNat (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6OWNHUPOCXLM («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7OD5G4TDNQVA : ¬(PerfectlyNormalSpace (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factQONFLZ6VPDVH : T2Space (spYOAX7WA57SZZ) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factYJHUZ6HA43RB : ¬(CompletelyNormalSpace (spYOAX7WA57SZZ)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4RNQTSLXGRYT : ¬(TopologyByExample.HereditarilyParacompactSpace (spYOAX7WA57SZZ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factQONFLZ6VPDVH factYJHUZ6HA43RB (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spYOAX7WA57SZZ)))
private theorem fact4BK5A6HB6GIR : ¬(TopologyByExample.HereditarilySeparableSpace (spYOAX7WA57SZZ)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factTX7XYAIERHG3 : ¬(TopologyByExample.ScatteredSpace (spYOAX7WA57SZZ)) :=
  have _h741 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factA6LIJD2ECISV : ¬(ZeroDimensionalSpace (spYOAX7WA57SZZ)) :=
  have _h744 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factNG7YYXC4SZFN : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factJNCWB67SN4MT Shared01.factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factT6F2HBYZKRMP : ¬(LocallyPathConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7P4VMALEVM6E _ _ _ Shared01.factCYRCHJDVSCFT factNG7YYXC4SZFN (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factFYQWJJ6FSABE : ¬(LocallyConnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factVNEYAVCNQRSQ factT6F2HBYZKRMP (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factGOPGRVK44ZSB : ¬(LocallyConnectedSpace (spYOAX7WA57SZZ)) :=
  propLogicAHLBXSEGHYIE _ _ factFYQWJJ6FSABE («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factMIOC4K4F7OLI : ¬(ExtremallyDisconnected (spYOAX7WA57SZZ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factILDKMERICQUS factGOPGRVK44ZSB (fun _ _ ↦ «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X := (spYOAX7WA57SZZ)))
private theorem factN4B4ODYN4YA3 : ¬(TopologyByExample.FSpace (spYOAX7WA57SZZ)) :=
  have _h757 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factNPQIYBKPNN4D : ¬(∃ o : LinearOrder (spYOAX7WA57SZZ), @OrderTopology (spYOAX7WA57SZZ) _ o.toPreorder) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2ILCHKU3CCMR : ¬(TopologyByExample.DyadicSpace (spYOAX7WA57SZZ)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factLM4NWR64FD57 : TopologyByExample.EberleinCompactSpace (spYOAX7WA57SZZ) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factD2LAZ6SLI7FY («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36SBFV3KL3NB : TopologyByExample.PathPreconnectedSpace (spYOAX7WA57SZZ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3FLU2GTNEMZZ : PreconnectedSpace (spYOAX7WA57SZZ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact36SBFV3KL3NB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spYOAX7WA57SZZ)))
private theorem factWNLZWMF4ERJY : CompactSpace (spYOAX7WA57SZZ) :=
  have _h770 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic2ONNXVYZFURY _ _ Shared01.fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factCQR7XACGEEDB : Subsingleton Unit := inferInstance
private theorem factBRSZJF6TDI6R : Finite Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem factCQRCTFN4WQS2 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem factOKPNDP4FG3A3 : SecondCountableTopology Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
private theorem fact5PDAVUEDPEWE : TopologyByExample.OrdinalTopologySpace Unit := TopologyByExample.point_ordinalTopology
private theorem factY77Z3LVGWNOF : TopologyByExample.ScatteredSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact5PDAVUEDPEWE (fun _ ↦ «conditional_rule.ordinal-space-implies-scattered» (X := (Unit)))
private theorem factTFSP54JFBZSM : Countable Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factOKPNDP4FG3A3 factY77Z3LVGWNOF (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (Unit)))
private theorem factYRVPQ3QFTO2H : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact4D5NKS2MQEVE : T0Space Unit :=
  propLogic2ONNXVYZFURY _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (Unit)))
private theorem factU5LUHT2WRYM4 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ factOKPNDP4FG3A3 fact4D5NKS2MQEVE (fun _ _ ↦ «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (Unit)))
private theorem factCU6MYA6LXAWA : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic2ONNXVYZFURY _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem factFMB24NQOEDL6 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
private theorem factOJZBE3JPJAET : TopologicalSpace.SeparableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem factUWJ5QALIGAHT : CompactSpace Unit :=
  propLogicZ5QG5UVBVFQI _ _ _ factYRVPQ3QFTO2H factCQRCTFN4WQS2 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
private theorem factGEORFBCAEQOG : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem factOE5X5EEMRQ6T : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicIRMZMUXRMMDI _ _ _ factUWJ5QALIGAHT factGEORFBCAEQOG (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (Unit)))
private theorem factIR5YEIS2PHYY : FirstCountableTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem factNZFZXDR5YTUD : FrechetUrysohnSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factIR5YEIS2PHYY (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact7RZSVCYMOY77 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
private theorem factPZNTKIPONQYB : SequentialSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Unit)))
private theorem factWVNEYDQTWK5D : TopologyByExample.CountablyTightSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factPZNTKIPONQYB (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Unit)))
private theorem factYUDRJRWIOVGJ : TopologyByExample.GeneralizedOrderedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factCQRCTFN4WQS2 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-go-space» (X := (Unit)))
private theorem factY7WDBXH6SWRP : TopologyByExample.RadialSpace Unit :=
  propLogic2ONNXVYZFURY _ _ factYUDRJRWIOVGJ (fun _ ↦ «conditional_rule.go-space-implies-radial» (X := (Unit)))
private theorem fact7GNPPB2LVMXV : SeqCompactSpace Unit :=
  propLogicVXPYTCAQVOBL _ _ _ factUWJ5QALIGAHT factY77Z3LVGWNOF (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Unit)))
private theorem factQR6NPUSCTJAM : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic5WFBFOOQH3TN _ _ factBRSZJF6TDI6R (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem factV6DFIWHMKE56 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic2LID34P6SCUI _ _ factY77Z3LVGWNOF (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (Unit)))
private theorem fact22GNUIU236PE : PerfectlyNormalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (Unit)))
private theorem factQYT3TY6DGB5I : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factFMB24NQOEDL6 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit)))
private theorem factTOSNA7FJNTHC : CompletelyNormalSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ fact22GNUIU236PE (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem factRZUWVQZSDYG2 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact56263QZYBQ4A : DiscreteTopology Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem factNS6U67MGVQNJ : ZeroDimensionalSpace Unit :=
  propLogic2ONNXVYZFURY _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem factCJO52IKLOLND : ExtremallyDisconnected Unit :=
  propLogic2ONNXVYZFURY _ _ fact56263QZYBQ4A (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem factBSH5PW7ON3L4 : TopologyByExample.FSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factBRSZJF6TDI6R (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIGEERP7P46NC : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h829 : (TopologyByExample.OrdinalTopologySpace Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      let : TopologyByExample.OrdinalTopologySpace Unit := h1
      exact («conditional_rule.ordinal-space-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h828 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogicOVQ5B3QYRHE2 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.OrdinalTopologySpace Unit) fact5PDAVUEDPEWE h829
    exact h828
private theorem factTCXZVFRP73S4 : TopologyByExample.DyadicSpace Unit :=
  propLogicB6XQEAJICZUX _ _ _ factUWJ5QALIGAHT factFMB24NQOEDL6 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit)))
private theorem factUR5JEIAGUTT6 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogicB6XQEAJICZUX _ _ _ factUWJ5QALIGAHT factFMB24NQOEDL6 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit)))
private theorem factLCE5FMLJLB3A : TopologyByExample.CorsonCompactSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factUR5JEIAGUTT6 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem factCBPUPQBNNFUG : PreconnectedSpace Unit :=
  propLogicOVQ5B3QYRHE2 _ _ factYRVPQ3QFTO2H (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact3FCIORDIKNBW : T2Space Unit :=
  propLogic2ONNXVYZFURY _ _ fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
-- 0011011111111100000000000000: product(cantor-set, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.Helly.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.Helly.Space)))) := ⟨factWDQ4ZNMXQ4RP, factV4OUR7TECTXA, factPCOBUN6OJ3FE, factWIEW5KCZLMTP, fact6XVFFSAGHFLD, factG6LS2EXZFNP3, factYNFWXNGSVCGY, factB5KRDSFZMBTY, factBBJIO4NSIJQI, fact3VLA43DYJJNO, factQQZLN5SMAV76, factUKJCBHMAR36B, factDQYWCI6MSOC4, factHJOUD56X7DM2, factNB2WP66CPEAY, factFK4JU3OTVXD5, factCWWUOVYCPFNL, factQDAW7TPDXUVC, factJT3DWQUFQ5LE, factUYTZMOYFP47C, factKHK76MHD7D53, factAPHUPKPX6GMG, factEGPAHFT737NF, factV3JO3I6VEFVK, factPPERLYQW54W7, factMCTYIXHVBKBB, factCSRZSAHBMBDA, factDRNG7F7YAGRT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.Helly.Space)) = (fun i ↦ (16364 : Nat).testBit i.val) :=
  Core.mk_realises 16364 (dec_false factWDQ4ZNMXQ4RP) (dec_false factV4OUR7TECTXA) (dec_true factPCOBUN6OJ3FE) (dec_true factWIEW5KCZLMTP) (dec_false fact6XVFFSAGHFLD) (dec_true factG6LS2EXZFNP3) (dec_true factYNFWXNGSVCGY) (dec_true factB5KRDSFZMBTY) (dec_true factBBJIO4NSIJQI) (dec_true fact3VLA43DYJJNO) (dec_true factQQZLN5SMAV76) (dec_true factUKJCBHMAR36B) (dec_true factDQYWCI6MSOC4) (dec_true factHJOUD56X7DM2) (dec_false factNB2WP66CPEAY) (dec_false factFK4JU3OTVXD5) (dec_false factCWWUOVYCPFNL) (dec_false factQDAW7TPDXUVC) (dec_false factJT3DWQUFQ5LE) (dec_false factUYTZMOYFP47C) (dec_false factKHK76MHD7D53) (dec_false factAPHUPKPX6GMG) (dec_false factEGPAHFT737NF) (dec_false factV3JO3I6VEFVK) (dec_false factPPERLYQW54W7) (dec_false factMCTYIXHVBKBB) (dec_false factCSRZSAHBMBDA) (dec_false factDRNG7F7YAGRT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16364 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.Helly.Space)), inferInstance, ⟨factVADBOXJ2A74K, factOXU4TDWCLXK2⟩, realises14⟩
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨factWGTIN37MSJS6, factMATTVTG6Z4CS, factLVUHYMZGYVOC, fact7MSGFKGSUZRV, factWJCULY42LSKT, factBLMKV6UPM4ER, factVC55N3WSLJRI, fact6P5NGCIGBKZE, fact4UKUE22FHHTM, factROIUDT5W364R, factWRW25A5PF27O, factORLJPMSDLB6T, factDG3MT2AEWAR6, factX2Q5WIZDG2SO, factV7CENIYCWKC7, factA7KBAZDBCSZQ, factG5OYVSQPO3J2, factQK5IEIFC2KD5, fact7HUQ3QNXPFW7, factXYL4EULZVYL7, factSXXFPPEFHRPB, fact5ZUWZSKZYR4S, factTNBZLE6HY62H, fact5U6N3CRJSJ6W, factU3XUCKZIX6R5, fact34MKPSYXXWJH, factQDCORZ3XYPOX, factP7V6JYWK4THF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false factWGTIN37MSJS6) (dec_false factMATTVTG6Z4CS) (dec_true factLVUHYMZGYVOC) (dec_true fact7MSGFKGSUZRV) (dec_false factWJCULY42LSKT) (dec_false factBLMKV6UPM4ER) (dec_false factVC55N3WSLJRI) (dec_false fact6P5NGCIGBKZE) (dec_false fact4UKUE22FHHTM) (dec_false factROIUDT5W364R) (dec_false factWRW25A5PF27O) (dec_false factORLJPMSDLB6T) (dec_true factDG3MT2AEWAR6) (dec_true factX2Q5WIZDG2SO) (dec_false factV7CENIYCWKC7) (dec_false factA7KBAZDBCSZQ) (dec_false factG5OYVSQPO3J2) (dec_false factQK5IEIFC2KD5) (dec_false fact7HUQ3QNXPFW7) (dec_false factXYL4EULZVYL7) (dec_true factSXXFPPEFHRPB) (dec_false fact5ZUWZSKZYR4S) (dec_false factTNBZLE6HY62H) (dec_false fact5U6N3CRJSJ6W) (dec_false factU3XUCKZIX6R5) (dec_false fact34MKPSYXXWJH) (dec_false factQDCORZ3XYPOX) (dec_false factP7V6JYWK4THF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨factOBT5K4LZG7EN, factA6M54EBL35QN⟩, realises31⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨factFXHA65XNTCP6, factRZRLNHSGKNPL, factPDLHN3BAPNWW, fact4A5XWFW4P6GU, factOLYB47RVF5L6, factHVHAIYOHUO5H, factARWWAEIDBGXL, factBR6LQ5CRYVLY, factF24XSF4LRVKY, factP2OIIUDCY7P7, factNXQLNOW7GXWB, fact7D3QZG3KHUNZ, fact2MNMMY7PJOMD, fact4PVGJV42AUBV, factJ7SKN6VZL23S, factU6MJPA57FM5Q, factHJWGPTZAPEZ6, factGOHIPDDT7F4F, factVOL5X6GZ23TL, factC35WAWBIY4W7, fact7R77CV44MB33, factXUXVD2ZTIHGO, factIWSN7H476EME, factWN3TY2IVDB62, factJRP5WVFFDFO6, factRN536UTWPLNJ, fact2IEDUJHHFYLD, factBFJOTDM64S7W⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false factFXHA65XNTCP6) (dec_false factRZRLNHSGKNPL) (dec_false factPDLHN3BAPNWW) (dec_false fact4A5XWFW4P6GU) (dec_false factOLYB47RVF5L6) (dec_false factHVHAIYOHUO5H) (dec_false factARWWAEIDBGXL) (dec_false factBR6LQ5CRYVLY) (dec_false factF24XSF4LRVKY) (dec_false factP2OIIUDCY7P7) (dec_false factNXQLNOW7GXWB) (dec_true fact7D3QZG3KHUNZ) (dec_true fact2MNMMY7PJOMD) (dec_true fact4PVGJV42AUBV) (dec_false factJ7SKN6VZL23S) (dec_false factU6MJPA57FM5Q) (dec_false factHJWGPTZAPEZ6) (dec_false factGOHIPDDT7F4F) (dec_false factVOL5X6GZ23TL) (dec_false factC35WAWBIY4W7) (dec_true fact7R77CV44MB33) (dec_false factXUXVD2ZTIHGO) (dec_false factIWSN7H476EME) (dec_false factWN3TY2IVDB62) (dec_false factJRP5WVFFDFO6) (dec_false factRN536UTWPLNJ) (dec_false fact2IEDUJHHFYLD) (dec_false factBFJOTDM64S7W)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨factVCP47NWI6B3K, fact3OWQ225PGDMJ⟩, realises36⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact3XUMADISS3RX, factNGIFGFFFRBX4, factMXD2IXHE7447, fact2QRWEI333EE6, factWO3H3TTRHA3D, factEZNW4YLL4MOW, factVTM54A75XEI2, factRMITRWTN4UYO, factBMEKOGTBQZXY, factVMD5QFSDGRKF, factBQJKW77YRHOM, factHARUUN4TR7HR, factTUY7YRJNRJF4, factO2IJLJVUUS4A, factK3TTQU5V422C, factNKFQLMJD2EUR, factAUPA3I3Q7JEC, factNVTG66AKJJJ6, factVW7WCVPBTSRH, factNTW7OD7WQTW2, fact47QHGVLQC35C, factLXDAGKEVIHM2, factRJZU5N7L7GAE, factQLRPOHHSQG3N, factGDGPKGRC7GJN, factSCVTPW6KKMJC, factI2H2QXCZGHQJ, factN3L5VVKHH7RL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact3XUMADISS3RX) (dec_false factNGIFGFFFRBX4) (dec_true factMXD2IXHE7447) (dec_true fact2QRWEI333EE6) (dec_false factWO3H3TTRHA3D) (dec_false factEZNW4YLL4MOW) (dec_false factVTM54A75XEI2) (dec_false factRMITRWTN4UYO) (dec_false factBMEKOGTBQZXY) (dec_false factVMD5QFSDGRKF) (dec_false factBQJKW77YRHOM) (dec_true factHARUUN4TR7HR) (dec_true factTUY7YRJNRJF4) (dec_true factO2IJLJVUUS4A) (dec_false factK3TTQU5V422C) (dec_false factNKFQLMJD2EUR) (dec_false factAUPA3I3Q7JEC) (dec_false factNVTG66AKJJJ6) (dec_false factVW7WCVPBTSRH) (dec_false factNTW7OD7WQTW2) (dec_true fact47QHGVLQC35C) (dec_false factLXDAGKEVIHM2) (dec_false factRJZU5N7L7GAE) (dec_false factQLRPOHHSQG3N) (dec_false factGDGPKGRC7GJN) (dec_false factSCVTPW6KKMJC) (dec_false factI2H2QXCZGHQJ) (dec_false factN3L5VVKHH7RL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact36PXNPNJBAOY, factZXMRHXHBVE47⟩, realises38⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact6PJEP7JNCEGW, factPZE45L642ZWY, factFW7J2TMSH6PQ, factENJ7U7B6Z4R6, factAMIYJZHN2M2X, factDBDJT4E67XVC, factRO73LPJT7KGU, fact44QHHT7QQRBJ, factP7IW3TYZFISP, fact3PZ3KCJCG2WV, factUHMYYHHSQVEX, factNCM26LYVDYJV, factR37V77VDALQ5, fact43MGROP3OIUR, factMHW6OHUB4WRP, fact3JAL6YPVD7X2, fact3JB5FKLVALVO, factAFGM4GWDAPVZ, factBWCUVALJMRT3, factIYFARZ2HDORC, factWIN66XFJTKLA, factUL2QFGCXYYIQ, fact6NSTQPR3HQ3W, factPHOAYIRP5ZBY, factI27KEFFDPFFH, factUXD5YQEELGMT, factBTVMG56VEREV, factX3TQS2YGCWNK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact6PJEP7JNCEGW) (dec_false factPZE45L642ZWY) (dec_false factFW7J2TMSH6PQ) (dec_false factENJ7U7B6Z4R6) (dec_false factAMIYJZHN2M2X) (dec_false factDBDJT4E67XVC) (dec_false factRO73LPJT7KGU) (dec_false fact44QHHT7QQRBJ) (dec_false factP7IW3TYZFISP) (dec_false fact3PZ3KCJCG2WV) (dec_false factUHMYYHHSQVEX) (dec_true factNCM26LYVDYJV) (dec_true factR37V77VDALQ5) (dec_true fact43MGROP3OIUR) (dec_false factMHW6OHUB4WRP) (dec_false fact3JAL6YPVD7X2) (dec_false fact3JB5FKLVALVO) (dec_true factAFGM4GWDAPVZ) (dec_false factBWCUVALJMRT3) (dec_false factIYFARZ2HDORC) (dec_true factWIN66XFJTKLA) (dec_false factUL2QFGCXYYIQ) (dec_false fact6NSTQPR3HQ3W) (dec_false factPHOAYIRP5ZBY) (dec_false factI27KEFFDPFFH) (dec_false factUXD5YQEELGMT) (dec_false factBTVMG56VEREV) (dec_false factX3TQS2YGCWNK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨factC65A4OWCAWWG, factLEI22Y4ORHPN⟩, realises53⟩
-- 0011000000011100010010000000: sum(alexandroff-duplicate-cantor, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨factNUCWAYSHJBAM, factQE2QVLLHDWOZ, factKP4RMGMWP44P, factUCW6CKUHYUDO, factF4WXUGVCOZPR, factVEKPQFUWKXLE, factHVWHDJE7L64D, factDN74J4POOTYX, factKNC7ZO2D362W, factJEGDLCJEPOZV, fact6EPRBWIJREPO, factTLRWOQS5S3EN, factFESHBDRIMYYT, factHTZ75P6ZIUYD, factD62ZNSX3JPPL, factBKXZFDDLJMAP, factD4I64VOCXJQB, factPLE53HVCEMRQ, factMMUZWED6WBBE, factBJ3S2JMKZYZS, factWVV7VQD7P4ZF, factGBVWCVD4RP7S, factREOCDF7C7YTF, factPTNCIRGG3D3R, factMAQFN63AXTDQ, factDL75MEXCI4ZE, factRABSWONKZSL3, fact5UKOOALBYK56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  Core.mk_realises 1193996 (dec_false factNUCWAYSHJBAM) (dec_false factQE2QVLLHDWOZ) (dec_true factKP4RMGMWP44P) (dec_true factUCW6CKUHYUDO) (dec_false factF4WXUGVCOZPR) (dec_false factVEKPQFUWKXLE) (dec_false factHVWHDJE7L64D) (dec_false factDN74J4POOTYX) (dec_false factKNC7ZO2D362W) (dec_false factJEGDLCJEPOZV) (dec_false fact6EPRBWIJREPO) (dec_true factTLRWOQS5S3EN) (dec_true factFESHBDRIMYYT) (dec_true factHTZ75P6ZIUYD) (dec_false factD62ZNSX3JPPL) (dec_false factBKXZFDDLJMAP) (dec_false factD4I64VOCXJQB) (dec_true factPLE53HVCEMRQ) (dec_false factMMUZWED6WBBE) (dec_false factBJ3S2JMKZYZS) (dec_true factWVV7VQD7P4ZF) (dec_false factGBVWCVD4RP7S) (dec_false factREOCDF7C7YTF) (dec_false factPTNCIRGG3D3R) (dec_false factMAQFN63AXTDQ) (dec_false factDL75MEXCI4ZE) (dec_false factRABSWONKZSL3) (dec_false fact5UKOOALBYK56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨factNEKD6HZLCMVY, factF3I64Z6HX54V⟩, realises55⟩
-- 0011000011111100000010000110: product(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(Finite ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨factWIANVSUMWIWM, factJ5RNN2ABJAPB, Shared01.fact7X4WIDNPUF67, Shared01.factHYT7H5AF744G, factSDLXIRRZE5IR, Shared01.factK3G3YNEQOSFV, Shared01.factXOVVW4L2YFEH, Shared01.fact7DVJU5Q5B7LJ, Shared01.factHJUGSN3LEIPW, Shared01.factN6AGRFY3Y64A, Shared01.factMDRBPZCJJEFE, Shared01.fact5STVS6CQE5AA, Shared01.factERZN7FI3T52G, factCQ2KEADZIQQ5, Shared01.fact4P5LRPGKQMPI, Shared01.factEJSJDG4FZTWW, Shared01.factRIEPW6GPUQLO, Shared01.fact7R5TJZX6SMP3, Shared01.factBT2E64VTLJWZ, factQUKHDT2GPRPP, Shared01.factP6NOIUMP6Q32, factEB5PEVVPIORM, factNQGLVB62BK65, Shared01.factX6ZB4RHMUJJZ, fact74SHAEBUW54U, factBLQGPDDZO4AV, Shared01.factH7GEMQPCCFYQ, factSGYD3FTWT3NY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  Core.mk_realises 101728012 (dec_false factWIANVSUMWIWM) (dec_false factJ5RNN2ABJAPB) (dec_true Shared01.fact7X4WIDNPUF67) (dec_true Shared01.factHYT7H5AF744G) (dec_false factSDLXIRRZE5IR) (dec_false Shared01.factK3G3YNEQOSFV) (dec_false Shared01.factXOVVW4L2YFEH) (dec_false Shared01.fact7DVJU5Q5B7LJ) (dec_true Shared01.factHJUGSN3LEIPW) (dec_true Shared01.factN6AGRFY3Y64A) (dec_true Shared01.factMDRBPZCJJEFE) (dec_true Shared01.fact5STVS6CQE5AA) (dec_true Shared01.factERZN7FI3T52G) (dec_true factCQ2KEADZIQQ5) (dec_false Shared01.fact4P5LRPGKQMPI) (dec_false Shared01.factEJSJDG4FZTWW) (dec_false Shared01.factRIEPW6GPUQLO) (dec_false Shared01.fact7R5TJZX6SMP3) (dec_false Shared01.factBT2E64VTLJWZ) (dec_false factQUKHDT2GPRPP) (dec_true Shared01.factP6NOIUMP6Q32) (dec_false factEB5PEVVPIORM) (dec_false factNQGLVB62BK65) (dec_false Shared01.factX6ZB4RHMUJJZ) (dec_false fact74SHAEBUW54U) (dec_true factBLQGPDDZO4AV) (dec_true Shared01.factH7GEMQPCCFYQ) (dec_false factSGYD3FTWT3NY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728012 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨Shared01.factV63OHN44EKMS, Shared01.factGYS4H66Z6SGM⟩, realises116⟩
-- 0011000111111100000010000110: product(alexandroff-duplicate-cantor, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)))) := ⟨factO6LNJKCNMGNQ, factKVQS4HO4CYZW, factDR3HKEKRPHK7, factKA67B7MHFJVD, factS6VS3NDQGNVP, factH7MOHURIN4XI, fact5YVPCWLQCKKY, fact5TQWYILHPEOO, factF3NECLUFS22W, factA7EHZYHUNMR7, factITOHMMJSKTJW, factP7BADSAWVIRO, factTSUD6INOHATU, factBHCIRJW3KS6R, factJOU2KTOV3PEU, factPIRNL5HC6OKQ, factRN7RFORONWUR, factETW2BPGWX742, factV4GLNY6PXNGL, factRAYPWAQFXRQI, factRJN5QXUDDA5G, factROB5BUXLPHAO, factOUBVE272PISG, factX3UJGZ3VDOES, factM47JIITWUUXX, factS54PIOXXD4VR, factUZATXMK4VH2J, factQISL4MTTBOFQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)) = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  Core.mk_realises 101728140 (dec_false factO6LNJKCNMGNQ) (dec_false factKVQS4HO4CYZW) (dec_true factDR3HKEKRPHK7) (dec_true factKA67B7MHFJVD) (dec_false factS6VS3NDQGNVP) (dec_false factH7MOHURIN4XI) (dec_false fact5YVPCWLQCKKY) (dec_true fact5TQWYILHPEOO) (dec_true factF3NECLUFS22W) (dec_true factA7EHZYHUNMR7) (dec_true factITOHMMJSKTJW) (dec_true factP7BADSAWVIRO) (dec_true factTSUD6INOHATU) (dec_true factBHCIRJW3KS6R) (dec_false factJOU2KTOV3PEU) (dec_false factPIRNL5HC6OKQ) (dec_false factRN7RFORONWUR) (dec_false factETW2BPGWX742) (dec_false factV4GLNY6PXNGL) (dec_false factRAYPWAQFXRQI) (dec_true factRJN5QXUDDA5G) (dec_false factROB5BUXLPHAO) (dec_false factOUBVE272PISG) (dec_false factX3UJGZ3VDOES) (dec_false factM47JIITWUUXX) (dec_true factS54PIOXXD4VR) (dec_true factUZATXMK4VH2J) (dec_false factQISL4MTTBOFQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728140 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) × (ℕ → Bool)), inferInstance, ⟨factJ2FMN5OP5XWY, factKFQMYNIN36F3⟩, realises117⟩
-- 0011000011111100110010000110: sum(cantor-set, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨factVBCUGO2RV2ME, factMSD2GRCEEGOU, factB7JL3G5J65N4, factX26JBLF3UHAA, factEA45LI3BGQT3, factXQCZAQDDISOT, factM4S42IVH2SWD, factIKZZGVLBUUN4, factD5QWM5Y7KFLH, fact4KXZBIWVK5K6, factOSZQDMTBUGZP, factJZPRZMKAABR4, factF7EAR5B7RO2F, factCNUFY7CQ37TX, factVXPNPVRVMDDU, factJMCMXIV6ALG3, factYSL2P23FVTIE, factZSDZGFFT4Y5Z, factRIHT5ND7GJTU, fact7XJ42FHAL65H, factRF5Q6LZJIKUU, factFXHRKJF5NIOI, factLYZNX7OXDHK7, fact2P64VC5KBN4B, factPQARTYW5PDY5, factDHAIVXZAX2BA, factWRFQ3IHTNMBC, fact7B3JETOTI7NF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  Core.mk_realises 101924620 (dec_false factVBCUGO2RV2ME) (dec_false factMSD2GRCEEGOU) (dec_true factB7JL3G5J65N4) (dec_true factX26JBLF3UHAA) (dec_false factEA45LI3BGQT3) (dec_false factXQCZAQDDISOT) (dec_false factM4S42IVH2SWD) (dec_false factIKZZGVLBUUN4) (dec_true factD5QWM5Y7KFLH) (dec_true fact4KXZBIWVK5K6) (dec_true factOSZQDMTBUGZP) (dec_true factJZPRZMKAABR4) (dec_true factF7EAR5B7RO2F) (dec_true factCNUFY7CQ37TX) (dec_false factVXPNPVRVMDDU) (dec_false factJMCMXIV6ALG3) (dec_true factYSL2P23FVTIE) (dec_true factZSDZGFFT4Y5Z) (dec_false factRIHT5ND7GJTU) (dec_false fact7XJ42FHAL65H) (dec_true factRF5Q6LZJIKUU) (dec_false factFXHRKJF5NIOI) (dec_false factLYZNX7OXDHK7) (dec_false fact2P64VC5KBN4B) (dec_false factPQARTYW5PDY5) (dec_true factDHAIVXZAX2BA) (dec_true factWRFQ3IHTNMBC) (dec_false fact7B3JETOTI7NF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924620 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨factEN7MEKSN2CFC, factC35AZQILGS4G⟩, realises119⟩
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨factOOJT5PT4WTBD, factPZJLTLEBD7DS, factKMWZJINZQLEM, fact2T26K76C47YY, factYYZC7SN2ZFOL, factRLCS325PNW7G, factCDTIBGHOOEP6, factKDUE3J2QZEV7, factLPB5MGL622PI, factDTFUZNGXAELF, factM7DOJI3OA6KR, factPNS5FG55IWU5, factILDKMERICQUS, factPMZFC4LCXO3G, factKN4TELSYWFCY, fact7OD5G4TDNQVA, fact4RNQTSLXGRYT, factYJHUZ6HA43RB, fact4BK5A6HB6GIR, factTX7XYAIERHG3, factA6LIJD2ECISV, factMIOC4K4F7OLI, factN4B4ODYN4YA3, factNPQIYBKPNN4D, fact2ILCHKU3CCMR, factLM4NWR64FD57, factLHR45MMYOPOU, fact3FLU2GTNEMZZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false factOOJT5PT4WTBD) (dec_false factPZJLTLEBD7DS) (dec_false factKMWZJINZQLEM) (dec_false fact2T26K76C47YY) (dec_false factYYZC7SN2ZFOL) (dec_false factRLCS325PNW7G) (dec_false factCDTIBGHOOEP6) (dec_false factKDUE3J2QZEV7) (dec_true factLPB5MGL622PI) (dec_true factDTFUZNGXAELF) (dec_true factM7DOJI3OA6KR) (dec_true factPNS5FG55IWU5) (dec_true factILDKMERICQUS) (dec_true factPMZFC4LCXO3G) (dec_false factKN4TELSYWFCY) (dec_false fact7OD5G4TDNQVA) (dec_false fact4RNQTSLXGRYT) (dec_false factYJHUZ6HA43RB) (dec_false fact4BK5A6HB6GIR) (dec_false factTX7XYAIERHG3) (dec_false factA6LIJD2ECISV) (dec_false factMIOC4K4F7OLI) (dec_false factN4B4ODYN4YA3) (dec_false factNPQIYBKPNN4D) (dec_false fact2ILCHKU3CCMR) (dec_true factLM4NWR64FD57) (dec_true factLHR45MMYOPOU) (dec_true fact3FLU2GTNEMZZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨factWNLZWMF4ERJY, factQONFLZ6VPDVH⟩, realises170⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨factBRSZJF6TDI6R, factTFSP54JFBZSM, factU5LUHT2WRYM4, factCU6MYA6LXAWA, factFMB24NQOEDL6, factOJZBE3JPJAET, factOE5X5EEMRQ6T, factIR5YEIS2PHYY, factNZFZXDR5YTUD, factPZNTKIPONQYB, factWVNEYDQTWK5D, factY7WDBXH6SWRP, fact7GNPPB2LVMXV, factQR6NPUSCTJAM, factV6DFIWHMKE56, fact22GNUIU236PE, factQYT3TY6DGB5I, factTOSNA7FJNTHC, factRZUWVQZSDYG2, factY77Z3LVGWNOF, factNS6U67MGVQNJ, factCJO52IKLOLND, factBSH5PW7ON3L4, factIGEERP7P46NC, factTCXZVFRP73S4, factUR5JEIAGUTT6, factLCE5FMLJLB3A, factCBPUPQBNNFUG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true factBRSZJF6TDI6R) (dec_true factTFSP54JFBZSM) (dec_true factU5LUHT2WRYM4) (dec_true factCU6MYA6LXAWA) (dec_true factFMB24NQOEDL6) (dec_true factOJZBE3JPJAET) (dec_true factOE5X5EEMRQ6T) (dec_true factIR5YEIS2PHYY) (dec_true factNZFZXDR5YTUD) (dec_true factPZNTKIPONQYB) (dec_true factWVNEYDQTWK5D) (dec_true factY7WDBXH6SWRP) (dec_true fact7GNPPB2LVMXV) (dec_false factQR6NPUSCTJAM) (dec_false factV6DFIWHMKE56) (dec_true fact22GNUIU236PE) (dec_true factQYT3TY6DGB5I) (dec_true factTOSNA7FJNTHC) (dec_true factRZUWVQZSDYG2) (dec_true factY77Z3LVGWNOF) (dec_true factNS6U67MGVQNJ) (dec_true factCJO52IKLOLND) (dec_true factBSH5PW7ON3L4) (dec_true factIGEERP7P46NC) (dec_true factTCXZVFRP73S4) (dec_true factUR5JEIAGUTT6) (dec_true factLCE5FMLJLB3A) (dec_true factCBPUPQBNNFUG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨factUWJ5QALIGAHT, fact3FCIORDIKNBW⟩, realises178⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
