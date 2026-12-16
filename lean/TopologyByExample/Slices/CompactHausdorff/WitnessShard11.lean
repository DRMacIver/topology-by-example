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
import TopologyByExample.Cardinals.Basic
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
public import TopologyByExample.Operators.Wedge
import TopologyByExample.Spaces.AntipodalSequences
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactUncountableStar
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FiniteRealIntervalSums
import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LexicographicSquare
import TopologyByExample.Spaces.Presentation.Cells
import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactTests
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
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.Develop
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
import TopologyByExample.Theorems.HasClosedPoint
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
import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.MediumCluster3MainClosures
import TopologyByExample.Theorems.MediumCluster5MainClosures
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
import TopologyByExample.Theorems.PairDensity
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spRBNNZHQMBTGP := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev spOZQOWB76FIAV := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp6S7SF4BEKYMC := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev spUSARUXEFK5I4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp7SEBSJGVGUJH := (OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev spCBRELQLPIKKV := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev spMVOXLQ3AJ5NS := (TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))
private noncomputable abbrev spROBJVJRRFLPH := unitInterval ⊕ unitInterval
private theorem factXGGWA6T72CA5 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h3 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3
  have h4 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h4
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3
    let h_infinite := h4
    exact (TopologyByExample.FortSpaces.not_finite))
private theorem factR676F3UIEMJI : ¬(Finite (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXGGWA6T72CA5 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factFASFHCZQC5B4 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ Shared01.factTZHH6JI2E5QA (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
private theorem factSOI2FPG3PAXW : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factFASFHCZQC5B4 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact4CZTH2VS4ZDS : ¬(Countable (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOI2FPG3PAXW («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factX4CYVVUHO5NS : Cardinal.mk (spCBRELQLPIKKV) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKCMSIYXW644X Shared01.factEMGS4N55NZXA («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factVOLE3LFDWV6O : TopologyByExample.WeightAtMostContinuum (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOUOUR2PIL5A7 Shared01.factB7Q2SONAZNSJ («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factI7754DTNC2TE : ¬(TopologicalSpace.MetrizableSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factVGBYT7A2OWNL : ¬(TopologicalSpace.SeparableSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factAEAGUYEV7TWY : ¬(∀ S : Set (Set (spCBRELQLPIKKV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact4E4M52CXGXBY : ¬(FirstCountableTopology (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6BPI4D6YIDZW : FrechetUrysohnSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTHM5UX7HV42K Shared01.factJ6JPJ3RSHJNV («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factVT5RV5A4Z5UY : SequentialSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYLDFLMK5VDH Shared01.factP4NTPMIEM6TP («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factUEF7HBTHFUM3 : TopologyByExample.CountablyTightSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGU5KZCBFTLNH Shared01.factI725FCJH3NVG («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factUW6X7AYFVUAR : TopologyByExample.RadialSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQA4ECVQTOUN4 Shared01.fact3QMZTUJTHBIP («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factVT2ZMZSG5ZXL : SeqCompactSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXGT2H3YXZO2Q Shared01.factVYGS5PGUWMYV («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factTDDDXFVUBHIO : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicFEAQZA76HAL6 _ _ _ Shared01.factXGT2H3YXZO2Q factXGGWA6T72CA5 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
private theorem factPJLHBNAWGF4O : TopologyByExample.HasNontrivialConvergentSequence (spCBRELQLPIKKV) :=
  propLogicVQRFM6QVM4GF _ _ _ factTDDDXFVUBHIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact27EMGA4QX7QG : ¬(TopologyByExample.ContainsBetaNat (spCBRELQLPIKKV)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factRW7Q33CBEOWE Shared01.factQVCHBRIFVZHN («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factLAPAQHYQI7XV : ¬(PerfectlyNormalSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5DC4RYUJCLGL : ¬(TopologyByExample.HereditarilyParacompactSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LUOAQLE76T3 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factU5L4RZCBNZV4 : ¬(CompletelyNormalSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factK7EQZ7JVTK5G («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factZS2YV6YMTRJF : ¬(TopologyByExample.HereditarilySeparableSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factG4FUNRY4U4DU : ¬(TopologyByExample.ScatteredSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKFBHHXQGKG22 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2JFBLAF2W5XN : ¬(ZeroDimensionalSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIHLEG57BBU3F («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3HAMFKARJVOQ : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factXGT2H3YXZO2Q factXGGWA6T72CA5 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact4KUF6CYUWR2M : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared01.factQFEUWTQOGMLB fact3HAMFKARJVOQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factJDUILWWMJRJA : ¬(ExtremallyDisconnected (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KUF6CYUWR2M («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factEYCV2VCWMOWN : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicXQ3FXTAH5SJH _ _ _ _ Shared01.factE4GBCWWB6TQ6 Shared01.factQFEUWTQOGMLB factTDDDXFVUBHIO (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNTAGNU4JPVQ2 : ¬(TopologyByExample.FSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYCV2VCWMOWN («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factWFID5KHLTRS7 : ¬(∃ o : LinearOrder (spCBRELQLPIKKV), @OrderTopology (spCBRELQLPIKKV) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factETN4BRUTGKJX Shared01.fact3IBJFTWI3RUR Shared01.factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2LOH3QGOMUCC : ¬(TopologyByExample.DyadicSpace (spCBRELQLPIKKV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factDCQTWAMDJ45Q : ¬(TopologyByExample.EberleinCompactSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIEKGLHO7YNQF («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factETNUZM5WXTPJ : ¬(TopologyByExample.CorsonCompactSpace (spCBRELQLPIKKV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUWHX45Y3O24W («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33CIWE6LXOFH : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h71 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h73 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h73
private theorem factNFJYWLL3MJDI : ¬(PreconnectedSpace (spCBRELQLPIKKV)) :=
  have _h72 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h74 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factVAVGRT32D4YS : CompactSpace (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factETN4BRUTGKJX Shared01.fact3IBJFTWI3RUR («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3FIZCNPXTQ2I : T2Space (spCBRELQLPIKKV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQFEUWTQOGMLB Shared01.factCD4GP2WXJEGX («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
private theorem factZUBAHO4RBC3T : ¬(Finite (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXGGWA6T72CA5 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTUWQSNKJHE2N : ¬(Countable (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOI2FPG3PAXW («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factPQXWCSWCAYN6 : Cardinal.mk (spUSARUXEFK5I4) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKCMSIYXW644X Shared01.fact6DA7ZVJVMN6T («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factT3HR7N6EBU2H : TopologyByExample.WeightAtMostContinuum (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOUOUR2PIL5A7 Shared01.factFDD5YIK27DVA («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factI2LP4H4DGGKC : ¬(TopologicalSpace.MetrizableSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTUBYY6OJY3X3 : ¬(TopologicalSpace.SeparableSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factEDX6TI5NE63S : ¬(∀ S : Set (Set (spUSARUXEFK5I4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact2HCFEMUTWUQK : ¬(FirstCountableTopology (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact4HNC3GU7WP26 : FrechetUrysohnSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTHM5UX7HV42K Shared01.factWXPKS62Q7WON («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact7OETJADIMXLK : SequentialSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYLDFLMK5VDH Shared01.fact73A2YDVWFGEL («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBXLSRUZZVWWC : TopologyByExample.CountablyTightSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGU5KZCBFTLNH Shared01.factWUWW5F5PLLSY («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factRQHBXHXFN57X : TopologyByExample.RadialSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQA4ECVQTOUN4 Shared01.fact3OUHSBW5XRRP («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact7OIFLKPJXKES : SeqCompactSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXGT2H3YXZO2Q Shared01.factVZAZKBSYJXWU («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factL3PGLJAGONEC : TopologyByExample.HasNontrivialConvergentSequence (spUSARUXEFK5I4) :=
  propLogicVQRFM6QVM4GF _ _ _ factTDDDXFVUBHIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDWT3FXSLDXKV : ¬(TopologyByExample.ContainsBetaNat (spUSARUXEFK5I4)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factRW7Q33CBEOWE Shared01.factNJHGE6OI5GIS («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factKKGNIWRMJ4ZE : ¬(PerfectlyNormalSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factS5QDNNAVWIQP : TopologyByExample.HereditarilyParacompactSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFQXN36DDGMLT Shared01.factHTK4GAQM7FTH («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factHP7QN7ATRRSI : CompletelyNormalSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4UFAYPPJQZJG Shared01.fact5JUGEJL4I5GY («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNSDA7P36JC5G : ¬(TopologyByExample.HereditarilySeparableSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factCZDUGGBMDNTS : ¬(TopologyByExample.ScatteredSpace (spUSARUXEFK5I4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWCDE3SLWKSBI («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factKXUGDAJ6CFGP : ¬(ZeroDimensionalSpace (spUSARUXEFK5I4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOY2RUHWNAYCK («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact3CPKAZW3DEGC : ¬(ExtremallyDisconnected (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KUF6CYUWR2M («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factUZZB3PK7XWJT : ¬(TopologyByExample.FSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYCV2VCWMOWN («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNDFCJSMLJKWE : ¬(∃ o : LinearOrder (spUSARUXEFK5I4), @OrderTopology (spUSARUXEFK5I4) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factETN4BRUTGKJX Shared01.factVAPGUXWYMGFY Shared01.factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factFDRC5UROKHVW : ¬(TopologyByExample.DyadicSpace (spUSARUXEFK5I4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factEYTZSIYHZHEJ : ¬(TopologyByExample.EberleinCompactSpace (spUSARUXEFK5I4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDFQYBYGFA3AR («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factK6AOU3SQILUF : ¬(TopologyByExample.CorsonCompactSpace (spUSARUXEFK5I4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCI6VL4F4WODP («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHTTN73YERMUF : Nonempty TopologyByExample.LexicographicSquare := by
  have h136 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h136
private theorem factMW6LXCA3CU3B : ¬(PreconnectedSpace (spUSARUXEFK5I4)) :=
  have _h135 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h137 : Nonempty TopologyByExample.LexicographicSquare := conditionHTTN73YERMUF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factSJFP67TU6ZZQ : CompactSpace (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factETN4BRUTGKJX Shared01.factVAPGUXWYMGFY («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJGBGBANKGH6J : T2Space (spUSARUXEFK5I4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQFEUWTQOGMLB Shared01.factTMAJ4LVCAQHY («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJZHGDKQU6AZL : ¬(Finite (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGKZQF3ARLCCH («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factS4PTCLT3FWXO : ¬(Countable (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGXKMS3MVKV7M («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factXQLDXZVYL4IC : Cardinal.mk (spMVOXLQ3AJ5NS) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factM3H5PIHFB7P2 Shared01.factKCMSIYXW644X («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factGSPZCZGBWKM3 : TopologyByExample.WeightAtMostContinuum (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact35X5PUNVS27S Shared01.factOUOUR2PIL5A7 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factDDRAIFVR2HY3 : ¬(TopologicalSpace.MetrizableSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCNZIATXH7RDD («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact7AWOL47OJRRM : ¬(TopologicalSpace.SeparableSpace (spMVOXLQ3AJ5NS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factFFYVZS4USP4M : ¬(∀ S : Set (Set (spMVOXLQ3AJ5NS)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factU57MZKXHHTLI : ¬(FirstCountableTopology (spMVOXLQ3AJ5NS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factFSSCJHWDTUUY : FrechetUrysohnSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEQVGDS6AE6EQ Shared01.factTHM5UX7HV42K («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factBWKIRPJ6B7BS : SequentialSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJX3FBDEXTSWK Shared01.factAYLDFLMK5VDH («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factP7F274D3N7TE : TopologyByExample.CountablyTightSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6XCIZ3EPA4N Shared01.factGU5KZCBFTLNH («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factRC4ETXUU2DPP : TopologyByExample.RadialSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVHFYORSRS3CG Shared01.factQA4ECVQTOUN4 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factIQQLBCXROVN7 : SeqCompactSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLC3GA4QODHDO Shared01.factXGT2H3YXZO2Q («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factKYK5GE5CE7D7 : TopologyByExample.HasNontrivialConvergentSequence (spMVOXLQ3AJ5NS) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factOWUOFVWWDV4C («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact777IUML2R4ZD : ¬(TopologyByExample.ContainsBetaNat (spMVOXLQ3AJ5NS)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factVF3U2OJLET55 Shared01.factRW7Q33CBEOWE («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factXKSMMHRAAX4F : ¬(PerfectlyNormalSpace (spMVOXLQ3AJ5NS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factZ2G5YXZZ5M7H : TopologyByExample.HereditarilyParacompactSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3PCUU5SJFOXK Shared01.factFQXN36DDGMLT («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factFZXHCJX6BDDP : CompletelyNormalSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6HYWVTPH4SIL Shared01.fact4UFAYPPJQZJG («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factWLKAMF5NL5MC : ¬(TopologyByExample.HereditarilySeparableSpace (spMVOXLQ3AJ5NS)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factWFA6GXPDLWN4 : ¬(TopologyByExample.ScatteredSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUC2XKORNQRYO («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factZV5HUHAJC5RE : ZeroDimensionalSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7VR2GSCPEPBW Shared01.fact6KNDTE6ONL4G («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factO66D3PKX7MZD : ¬(ExtremallyDisconnected (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDOX6E3BB5WFO («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factCGOW5XQY5EMB : ¬(TopologyByExample.FSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDLJ232FECOVJ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factEAMJGZQS6BT2 : ¬(∃ o : LinearOrder (spMVOXLQ3AJ5NS), @OrderTopology (spMVOXLQ3AJ5NS) _ o.toPreorder) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factETN4BRUTGKJX Shared01.factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factWWCVZFLD65P7 : ¬(TopologyByExample.DyadicSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX4KCRGOCWSWG («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factTUAVX2D5W3Y4 : ¬(TopologyByExample.EberleinCompactSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZHM3WHVCBBU4 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factTUIAH5T5TFZX : ¬(TopologyByExample.CorsonCompactSpace (spMVOXLQ3AJ5NS)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ6C33BNT56MB («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK2KBTH54XMGL : Nonempty TopologyByExample.DoubleArrow := by
  have h198 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h198
private theorem factCKQH6UBHSWXM : ¬(PreconnectedSpace (spMVOXLQ3AJ5NS)) :=
  have _h199 : Nonempty TopologyByExample.DoubleArrow := conditionK2KBTH54XMGL
  have _h200 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factVEXMM5ONHVNR : CompactSpace (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWYYTXTCRNNG4 Shared01.factETN4BRUTGKJX («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factRUYQAETJCIWO : T2Space (spMVOXLQ3AJ5NS) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6RFMG6WABC4G Shared01.factQFEUWTQOGMLB («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factDPASPXVWMY67 : ¬(Finite (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXGGWA6T72CA5 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factWCPKGYB2JVX5 : ¬(Countable (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSOI2FPG3PAXW («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factDIWWW7SH7ET4 : Cardinal.mk (sp6S7SF4BEKYMC) ≤ Cardinal.continuum :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKCMSIYXW644X Shared01.factGTJAR3KXT3VN («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factAAF3IZOSM74T : TopologyByExample.WeightAtMostContinuum (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOUOUR2PIL5A7 Shared01.fact4XXBESVIXLEP («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factMKYCISEAHPAT : ¬(TopologicalSpace.MetrizableSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factCXOUJ7GFXJDN : ¬(TopologicalSpace.SeparableSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factD7QRAP74AYXM : ¬(∀ S : Set (Set (sp6S7SF4BEKYMC)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factSPGXZAYXBOJL : ¬(FirstCountableTopology (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRZJS3TLA354M («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factLNLOC4GKVRVI : FrechetUrysohnSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factTHM5UX7HV42K Shared01.factXZIP5LACEELL («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factFOV3W7CDCCZN : SequentialSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAYLDFLMK5VDH Shared01.fact47BWTCDC3JVG («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact2GKRIQEVRVVT : TopologyByExample.CountablyTightSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGU5KZCBFTLNH Shared01.factBSOQ5PSKCMYZ («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact6MIULHPDZGB7 : TopologyByExample.RadialSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQA4ECVQTOUN4 Shared01.factOLRQNDBD7INU («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factDD4E7RIEZRSZ : SeqCompactSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXGT2H3YXZO2Q Shared01.factGSQCQCQ2XSOH («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factQN37PJXBTNRA : TopologyByExample.HasNontrivialConvergentSequence (sp6S7SF4BEKYMC) :=
  propLogicVQRFM6QVM4GF _ _ _ factTDDDXFVUBHIO («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factXAPVLYWOK5BN : ¬(TopologyByExample.ContainsBetaNat (sp6S7SF4BEKYMC)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.factRW7Q33CBEOWE Shared01.factQONBBEDA3U7E («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factTHW6OIFAU6Y6 : ¬(PerfectlyNormalSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact3ESIU5PZDHFP : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6S7SF4BEKYMC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDPQTADKK3JXN («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact7FPAVF36SZVO : ¬(CompletelyNormalSpace (sp6S7SF4BEKYMC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factREVVUPPF2BUM («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact47COKBPEFXQM : ¬(TopologyByExample.HereditarilySeparableSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factYTBY4PP6J4AK : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact3VFYPW3U5XIO : TopologyByExample.ScatteredSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factYTBY4PP6J4AK Shared01.factFL7ND5NHGCOP («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact4S5JKWNDFBQ6 : ZeroDimensionalSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6KNDTE6ONL4G Shared01.fact24P3CFB27KDY («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factPLIULLWUXNYW : ¬(ExtremallyDisconnected (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4KUF6CYUWR2M («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factLXQZRZJAGAKZ : ¬(TopologyByExample.FSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factEYCV2VCWMOWN («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factOXZ6BA2IZ2MS : ¬(∃ o : LinearOrder (sp6S7SF4BEKYMC), @OrderTopology (sp6S7SF4BEKYMC) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.factETN4BRUTGKJX Shared01.factSSERX6OJ3MDK Shared01.factKMKPKR3N6N4T («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact6GDVRF7WV7J2 : ¬(TopologyByExample.DyadicSpace (sp6S7SF4BEKYMC)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factL4K5RRCPR2LQ : ¬(TopologyByExample.EberleinCompactSpace (sp6S7SF4BEKYMC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVTY3UFGESGTH («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factJL5GZQBA3B4B : ¬(TopologyByExample.CorsonCompactSpace (sp6S7SF4BEKYMC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factU4NFOSJJWL64 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMHQDCFJ3W3J4 : Nonempty (OnePoint TopologyByExample.RationalSequence) := by
  have h264 : Nonempty (OnePoint TopologyByExample.RationalSequence) := inferInstance
  exact h264
private theorem factSCI35AZLZHPT : ¬(PreconnectedSpace (sp6S7SF4BEKYMC)) :=
  have _h263 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h265 : Nonempty (OnePoint TopologyByExample.RationalSequence) := conditionMHQDCFJ3W3J4
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factCR3SIQ5OCRKA : CompactSpace (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factETN4BRUTGKJX Shared01.factSSERX6OJ3MDK («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem factYXOEPE22XQIY : T2Space (sp6S7SF4BEKYMC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQFEUWTQOGMLB Shared01.factJFY2NLAP5A33 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYET7AG73DJLR : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h272 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * -
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h271 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogicDJLSPIFNL3YJ (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) Shared01.factNGROP5SNKD6D Shared01.factU3PRJYDN7N5L Shared01.factPRFJLNI6W5SF h272
  exact h271
private theorem factZUSVODCIQCTZ : ¬(Finite (sp7SEBSJGVGUJH)) :=
  have _h274 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h275 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic7PWUW42FGD5U _ _ factXGGWA6T72CA5 («conditional_rule.product-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factXSNIGBLH5L2L : ¬(Countable (sp7SEBSJGVGUJH)) :=
  have _h278 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h279 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic7PWUW42FGD5U _ _ factSOI2FPG3PAXW («conditional_rule.product-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factAFBIJHVVYE4K : Cardinal.mk (sp7SEBSJGVGUJH) ≤ Cardinal.continuum :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factKCMSIYXW644X Shared01.factKCMSIYXW644X (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem factAW62MXJ3YTY7 : TopologyByExample.WeightAtMostContinuum (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factOUOUR2PIL5A7 Shared01.factOUOUR2PIL5A7 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factKZCYCKQVCS4X : ¬(TopologicalSpace.MetrizableSpace (sp7SEBSJGVGUJH)) :=
  have _h286 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h287 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic7PWUW42FGD5U _ _ Shared01.factNFOBKWHH7JOP («conditional_rule.product-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact4QAVEVVVLVDW : ¬(TopologicalSpace.SeparableSpace (sp7SEBSJGVGUJH)) :=
  have _h290 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ Shared01.factAS5EE7FQUA4R («conditional_rule.product-separable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factOL73H4P236VT : ¬(∀ S : Set (Set (sp7SEBSJGVGUJH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h293 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ Shared01.factUAKDCMN7R2NS («conditional_rule.product-countable-chain-condition-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factS4Y2IHEAHOM6 : ¬(FirstCountableTopology (sp7SEBSJGVGUJH)) :=
  have _h296 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ Shared01.factRZJS3TLA354M («conditional_rule.product-first-countable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factHUC2VZ6UKX23 : TopologyByExample.CorsonCompactSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factLUJEPORA3BDK Shared01.factLUJEPORA3BDK (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factZXNJ25U6V3SG : FrechetUrysohnSpace (sp7SEBSJGVGUJH) :=
  propLogic2ONNXVYZFURY _ _ factHUC2VZ6UKX23 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7SEBSJGVGUJH)))
private theorem factTEY7I67DOYBL : SequentialSpace (sp7SEBSJGVGUJH) :=
  propLogic2ONNXVYZFURY _ _ factZXNJ25U6V3SG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7SEBSJGVGUJH)))
private theorem fact7TZH54MSXFOA : TopologyByExample.CountablyTightSpace (sp7SEBSJGVGUJH) :=
  propLogic2CKVCYCDIU7Q _ _ _ _ Shared01.factETN4BRUTGKJX Shared01.factQFEUWTQOGMLB Shared01.factGU5KZCBFTLNH Shared01.factGU5KZCBFTLNH («conditional_rule.product-countable-tightness-compact-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factOPRYE23SEXLD : TopologyByExample.RadialSpace (sp7SEBSJGVGUJH) :=
  propLogic2ONNXVYZFURY _ _ factZXNJ25U6V3SG (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7SEBSJGVGUJH)))
private theorem factNMQJRMYHBMUV : SeqCompactSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factXGT2H3YXZO2Q Shared01.factXGT2H3YXZO2Q (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factP2LM7BKUHD54 : TopologyByExample.HasNontrivialConvergentSequence (sp7SEBSJGVGUJH) :=
  have _h311 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h312 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicWXYVPW27YQUA _ _ factTDDDXFVUBHIO («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factUI5UBVJGDSLD : TopologyByExample.ScatteredSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ factYTBY4PP6J4AK factYTBY4PP6J4AK (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factW6I5STGOMUB3 : ¬(TopologyByExample.ContainsBetaNat (sp7SEBSJGVGUJH)) :=
  propLogic2LID34P6SCUI _ _ factUI5UBVJGDSLD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (sp7SEBSJGVGUJH)))
private theorem fact4CQIKSOTUJXB : ¬(PerfectlyNormalSpace (sp7SEBSJGVGUJH)) :=
  have _h319 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ Shared01.fact2JEIYKMIGJ3N («conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factAH3GSVICFD3R : T2Space (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factQFEUWTQOGMLB Shared01.factQFEUWTQOGMLB (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factH73YK43WRY66 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factQFEUWTQOGMLB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factJEBHSMYSZ74X : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5WFBFOOQH3TN _ _ Shared01.fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factN6FJDPBQJTRV : ¬(CompletelyNormalSpace (sp7SEBSJGVGUJH)) :=
  propLogicIEN7F4XGOQ2R _ _ _ _ _ Shared01.fact2JEIYKMIGJ3N factH73YK43WRY66 Shared01.factTHM5UX7HV42K factJEBHSMYSZ74X («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNACAJLW7KUI4 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7SEBSJGVGUJH)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factAH3GSVICFD3R factN6FJDPBQJTRV (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7SEBSJGVGUJH)))
private theorem factIXFPPU5NL7CX : ¬(TopologyByExample.HereditarilySeparableSpace (sp7SEBSJGVGUJH)) :=
  have _h332 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h333 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicLIG2RHEBCTDD _ _ Shared01.factZRK4S3YKXPAF («conditional_rule.product-hereditarily-separable-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact35RTSZOWM35K : ZeroDimensionalSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.fact6KNDTE6ONL4G Shared01.fact6KNDTE6ONL4G (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factIIQHINHNUZ2F : ¬(ExtremallyDisconnected (sp7SEBSJGVGUJH)) :=
  have _h338 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicFMFBO3QBI4TO _ _ fact4KUF6CYUWR2M («conditional_rule.product-extremally-disconnected-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factB2N5EVQRXYMO : ¬(TopologyByExample.FSpace (sp7SEBSJGVGUJH)) :=
  have _h341 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h342 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicLIG2RHEBCTDD _ _ factEYCV2VCWMOWN («conditional_rule.product-f-space-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factZHJUTFTMB77P : ¬(∃ o : LinearOrder (sp7SEBSJGVGUJH), @OrderTopology (sp7SEBSJGVGUJH) _ o.toPreorder) :=
  have _h345 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h346 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicUSHU6F4T2OID _ _ _ Shared01.factETN4BRUTGKJX Shared01.factKMKPKR3N6N4T («conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factRMY4IOLEEX2S : ¬(TopologyByExample.DyadicSpace (sp7SEBSJGVGUJH)) :=
  have _h349 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h350 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic7PWUW42FGD5U _ _ Shared01.factUGW2I5PJCV57 («conditional_rule.product-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factNX22J5GN3AJU : TopologyByExample.EberleinCompactSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factTP5HOGYCI6LG Shared01.factTP5HOGYCI6LG (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factOOJENSHFZSUZ : TopologyByExample.UltraparacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-ultraparacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factMVADU5URSIM7 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factXGGWA6T72CA5 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factCWWLT3VMLTAS : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicK5XH5WZINRTU _ _ _ _ factOOJENSHFZSUZ factH73YK43WRY66 factMVADU5URSIM7 (fun _ _ _ ↦ «conditional_rule.ultraparacompact-connected-t1-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factUV7ZKFMCIZZH : ¬(PreconnectedSpace (sp7SEBSJGVGUJH)) :=
  have _h361 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  have _h362 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogic7PWUW42FGD5U _ _ factCWWLT3VMLTAS («conditional_rule.product-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factCW36GVAYSHCN : CompactSpace (sp7SEBSJGVGUJH) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factETN4BRUTGKJX Shared01.factETN4BRUTGKJX (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem factIRWK4BDDJAYP : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem factJDE4GLSLED7P : ¬(Finite (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ factIRWK4BDDJAYP («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem factBQDTTZMBYRRS : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ fact6JIIX4VPO64F factUN2MJVDYFL6M (fun _ h2 ↦ «conditional_rule.cw-complex-omega-rothberger-implies-countable-dense-homogeneous» (X := (unitInterval)) (h2 := h2))
private theorem factWLN3DWJUQCKK : ¬(Countable unitInterval) :=
  propLogicHSOW4744KAQM _ _ factBQDTTZMBYRRS (fun _ ↦ «conditional_rule.countable-implies-omega-rothberger» (X := (unitInterval)))
private theorem fact3JL5YQ5L7BEH : ¬(Countable (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ factWLN3DWJUQCKK («conditional_rule.sum-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem factRUTNTL5GGJM3 : T0Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (unitInterval)))
private theorem factHDKFGW7FKPZK : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ factMKMWRJW6O4OG factRUTNTL5GGJM3 (fun _ _ ↦ «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (unitInterval)))
private theorem factWUIOKCOUUZ4Q : Cardinal.mk (spROBJVJRRFLPH) ≤ Cardinal.continuum :=
  propLogicY4TS5ZRCONYK _ _ factHDKFGW7FKPZK factHDKFGW7FKPZK («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factIMD3C6CQSA7J : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic2ONNXVYZFURY _ _ factMKMWRJW6O4OG (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact3ASWLB5VMVJW : TopologyByExample.WeightAtMostContinuum (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factIMD3C6CQSA7J factIMD3C6CQSA7J («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem factPRRRM2TWHDG5 : TopologicalSpace.MetrizableSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factPWAVRZOKONXE factPWAVRZOKONXE («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factT7JRU7IEPCOS : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4SX2UIMPHRR6 _ _ factUN2MJVDYFL6M (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
private theorem fact4CI4WLUYZKQG : TopologicalSpace.SeparableSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factT7JRU7IEPCOS factT7JRU7IEPCOS («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSPL5QBGFTYGE : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factT7JRU7IEPCOS (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (unitInterval)))
private theorem factJ6RLHH5H6GJ4 : ∀ S : Set (Set (spROBJVJRRFLPH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicY4TS5ZRCONYK _ _ factSPL5QBGFTYGE factSPL5QBGFTYGE («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factDHOOFM3Q66K7 : FirstCountableTopology unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem factFDQI2TG7H4TR : FirstCountableTopology (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factDHOOFM3Q66K7 factDHOOFM3Q66K7 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factGGINIUSKKZXW : FrechetUrysohnSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDHOOFM3Q66K7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem factLNT2QZUWV7GY : FrechetUrysohnSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factGGINIUSKKZXW factGGINIUSKKZXW («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factS6JSQRD6IDGJ : SequentialSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (unitInterval)))
private theorem factRVLC723S6J34 : SequentialSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factS6JSQRD6IDGJ factS6JSQRD6IDGJ («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact43MW2YSIKKT2 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factS6JSQRD6IDGJ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (unitInterval)))
private theorem factWNMLDOKB7JZH : TopologyByExample.CountablyTightSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ fact43MW2YSIKKT2 fact43MW2YSIKKT2 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKVSCJRHEWDIZ : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h414 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h413 : TopologyByExample.RadialSpace unitInterval := propLogic2ONNXVYZFURY (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact3J46DJHMDNEY h414
    exact h413
private theorem factX5JRXVK5TFJG : TopologyByExample.RadialSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factKVSCJRHEWDIZ factKVSCJRHEWDIZ («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem factQYODYAPMIBSS : CountablyCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact4VECWXOSS2MP : SeqCompactSpace unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ factS6JSQRD6IDGJ factQYODYAPMIBSS (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (unitInterval)))
private theorem factIDCJS6KGWI4M : SeqCompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ fact4VECWXOSS2MP fact4VECWXOSS2MP («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factLTUBBMGVPAQP : PerfectlyNormalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem factPBJXBK65K7S5 : ¬(TopologyByExample.AnticompactSpace unitInterval) :=
  propLogicPO62FX7M2V75 _ _ _ fact4WUNBJAIIFDP factIRWK4BDDJAYP (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (unitInterval)))
private theorem factZLVWTKGY52HJ : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogicFEAQZA76HAL6 _ _ _ factLTUBBMGVPAQP factPBJXBK65K7S5 (fun _ h2 ↦ «conditional_rule.perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem factJH3IPXBDEYGU : TopologyByExample.HasNontrivialConvergentSequence (spROBJVJRRFLPH) :=
  propLogicPCKTLNX6HL5C _ _ factZLVWTKGY52HJ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEIH4TVAHEGEJ : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h433 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h432 : CompletelyNormalSpace unitInterval := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h433
    exact h432
private theorem factG2O2FSNCXHUS : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogicMWKKQGY7A2YT _ _ factEIH4TVAHEGEJ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem factWPAVBDXNOPN7 : ¬(TopologyByExample.ContainsBetaNat (spROBJVJRRFLPH)) :=
  propLogicUJMSL3HGKMLX _ _ factG2O2FSNCXHUS factG2O2FSNCXHUS («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factHVP57C53Y5KT : PerfectlyNormalSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factLTUBBMGVPAQP factLTUBBMGVPAQP («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factT4QESFQVSIEQ : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact6BXCIFTBTAV2 : TopologyByExample.HereditarilyParacompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factT4QESFQVSIEQ factT4QESFQVSIEQ («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factGHMAYQ7DPETR : CompletelyNormalSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factEIH4TVAHEGEJ factEIH4TVAHEGEJ («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factNSLQLGZK7ROO : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factMKMWRJW6O4OG (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem factVTII3SO6LRIO : TopologyByExample.HereditarilySeparableSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factNSLQLGZK7ROO factNSLQLGZK7ROO («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factDNN4XBDOGLKJ : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval := TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval
private theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem factLZJEORGIEESC : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact2VS6WH6N4HCF : ¬(TopologyByExample.ScatteredSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ factLZJEORGIEESC («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factKUOPZWI4E7GA : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
private theorem factKQXR42J3PX3L : TopologyByExample.LocalHomotopy.WeakContractible (unitInterval) :=
  propLogic2ONNXVYZFURY _ _ factKUOPZWI4E7GA (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (unitInterval)))
private theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem fact62JPNCBVRHQM : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factKQXR42J3PX3L factEMRU5SGVZJPA (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X := (unitInterval)) (h1 := h1))
private theorem factSMTSV6VQK7TM : ¬(ZeroDimensionalSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ fact62JPNCBVRHQM («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXW3OOPFCRJAX : ¬(ExtremallyDisconnected unitInterval) := by
  have h462 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (ExtremallyDisconnected unitInterval) → (DiscreteTopology unitInterval) := by
    clear * -
    let X : Type _ := unitInterval
    intro h1 h2
    let : ExtremallyDisconnected unitInterval := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology unitInterval)
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology unitInterval)
  have h461 : ¬(ExtremallyDisconnected unitInterval) := propLogic7P4VMALEVM6E (DiscreteTopology unitInterval) (ExtremallyDisconnected unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY fact2ITWKRYHGREN h462
  exact h461
private theorem factOKRYXPSDCC36 : ¬(ExtremallyDisconnected (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ factXW3OOPFCRJAX («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factYU462C65I5O5 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
private theorem factIIAVJ3IW74HW : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factYU462C65I5O5 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
private theorem fact3L2LO44SH25B : ¬(TopologyByExample.SequentiallyDiscreteSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factS6JSQRD6IDGJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (unitInterval)))
private theorem fact7PPZYF5KTVV3 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogicNXLAYIACK4BU _ _ _ factIIAVJ3IW74HW fact3L2LO44SH25B (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (unitInterval)))
private theorem fact6XIIH3CZUBZ5 : ¬(TopologyByExample.FSpace (spROBJVJRRFLPH)) :=
  propLogicZ3UQKDYSAYKN _ _ fact7PPZYF5KTVV3 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTSDVCMEN3FYK : ∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h475 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h474 : ∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder := propLogicGN6HEYSAUIFX (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (spROBJVJRRFLPH), @OrderTopology (spROBJVJRRFLPH) _ o.toPreorder) fact4WUNBJAIIFDP fact4WUNBJAIIFDP fact3J46DJHMDNEY fact3J46DJHMDNEY h475
    exact h474
private theorem fact7R4GO6A2U2NP : TopologyByExample.DyadicSpace unitInterval :=
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factPWAVRZOKONXE (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem factBCA2VTA4ZR4Y : TopologyByExample.DyadicSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ fact7R4GO6A2U2NP fact7R4GO6A2U2NP («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact63YWOHQ2NMYU : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factPWAVRZOKONXE (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem factTM2FOQ47ZG3Z : TopologyByExample.EberleinCompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ fact63YWOHQ2NMYU fact63YWOHQ2NMYU («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factEIFD5A5V3QXF : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ fact63YWOHQ2NMYU (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem factCOLUCXBW25M6 : TopologyByExample.CorsonCompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factEIFD5A5V3QXF factEIFD5A5V3QXF («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h489 : Nonempty unitInterval := inferInstance
  exact h489
private theorem factANAKCQ2QTE2Y : ¬(PreconnectedSpace (spROBJVJRRFLPH)) :=
  have _h490 : Nonempty unitInterval := conditionVFLEODVY2N7W
  have _h491 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factTXJCZ2WMHPEY : CompactSpace (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ fact4WUNBJAIIFDP fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem factWMTPECIN65CA : T2Space (spROBJVJRRFLPH) :=
  propLogicY4TS5ZRCONYK _ _ factSS6P6ERTSIAR factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem factHJHOXXDISLR4 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
private theorem factFSQN5ARTVNHX : ¬(SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHJHOXXDISLR4 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factDUWYQPX7FYLT : ¬(Finite TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicHSOW4744KAQM _ _ factFSQN5ARTVNHX (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factUCBLYR23OCE7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_not_hasCountableDispersionSet
private theorem factSNZEYI33UWSD : ¬(Countable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicHSOW4744KAQM _ _ factUCBLYR23OCE7 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factDH4UATE7RBQJ : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum := TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
private theorem factJPPPGJVG44YP : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
private theorem factNC5TQK43M2AY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHJHOXXDISLR4 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact5ECMWJ6FO6OH : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.separableSpace
private theorem factDBG7TWGVDJS2 : ∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact5ECMWJ6FO6OH (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factFVLUUWHWDTRJ : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
private theorem fact3UAFR3PQ5XF2 : SequentialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic2ONNXVYZFURY _ _ factFVLUUWHWDTRJ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factDCYE7SECBQ6Z : TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact3UAFR3PQ5XF2 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factBAJ4ZYLLQVUK : TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic2ONNXVYZFURY _ _ factFVLUUWHWDTRJ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factTACMPUOINL4D : CompactSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.compactSpace
private theorem factQJGMJUS3EPW4 : CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic2ONNXVYZFURY _ _ factTACMPUOINL4D (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factUNZEO2ZXJBFO : SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact3UAFR3PQ5XF2 factQJGMJUS3EPW4 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factXCCX36ZQI4UB : ¬(AlexandrovDiscrete TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicHSOW4744KAQM _ _ factHJHOXXDISLR4 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factCDPVX5F3NGV2 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicX473YDSLEZCU _ _ _ fact3UAFR3PQ5XF2 factXCCX36ZQI4UB (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem fact2TCJCICBGRKS : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicMWKKQGY7A2YT _ _ factDH4UATE7RBQJ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factPZV55ZNLFDG3 : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
private theorem factQGC3ANN36AM2 : ¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPZV55ZNLFDG3 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factHGEWQY6ZFLPM : T2Space TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.t2Space
private theorem factBWCHYF6EEDGB : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factHGEWQY6ZFLPM factPZV55ZNLFDG3 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact76N3RMVGXEAY : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
private theorem fact4UD2UZK54L3P : T1Space TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factHGEWQY6ZFLPM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factJ5ZFXUVEFWDS : ¬(TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUCBLYR23OCE7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factJ43MZ7KRP2MZ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact4UD2UZK54L3P factJ5ZFXUVEFWDS (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factAQNOEKXWCXBE : LocallyPathConnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_locallyPathConnectedSpace
private theorem factHD36JENYUXIG : LocallyConnectedSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAQNOEKXWCXBE (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact2ZWX3QX7BATE : ¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factHD36JENYUXIG factQGC3ANN36AM2 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factIMSLQZLZE3D5 : ¬(TotallySeparatedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJ5ZFXUVEFWDS (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factEFJSLW4VKOPF : ¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factHGEWQY6ZFLPM factIMSLQZLZE3D5 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factU2HC22YXBQOU : TopologyByExample.CompactTests.KOmega false TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic2ONNXVYZFURY _ _ factTACMPUOINL4D (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem fact22Y4O7UZJJXF : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factU2HC22YXBQOU factHGEWQY6ZFLPM (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h1 := h1))
private theorem factFRYWUAAWQE3L : TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2ONNXVYZFURY _ _ factAQNOEKXWCXBE (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factNJLN2ZXSP7UM : ¬(TopologyByExample.Develop.Developable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicHSOW4744KAQM _ _ factHJHOXXDISLR4 (fun _ ↦ «conditional_rule.developable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factPSOBNENHFBEO : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factFRYWUAAWQE3L factNJLN2ZXSP7UM (fun h1 _ ↦ «conditional_rule.open-path-components-sequentially-discrete-implies-developable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h1 := h1))
private theorem factCYU3PESKV2Y7 : ¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicNXLAYIACK4BU _ _ _ fact22Y4O7UZJJXF factPSOBNENHFBEO (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5ZVCSEUTS544 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := by
  have h556 : (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.HellyModDoubleArrow.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
  have h555 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) factPZV55ZNLFDG3 h556
  exact h555
private theorem factDPOVHCP3EWJU : ¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBAJ4ZYLLQVUK factNC5TQK43M2AY (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factNYJ4S3J3LGO3 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factDBG7TWGVDJS2 factNC5TQK43M2AY (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2))
private theorem factGYXOIVJZGVK7 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact5ECMWJ6FO6OH factNC5TQK43M2AY (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)))
private theorem factGPUKXEVH4LDV : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.preconnectedSpace
private theorem factIZB2NACPOOJC : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
private theorem fact2K5BQJCQYRUR : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIZB2NACPOOJC (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factG5LSWRJ6WG7V : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factSBNROG4D4LHI : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factG5LSWRJ6WG7V (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQTKPFTTYH322 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h572 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h572
private theorem factBI3ZXBUNPWKE : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h573 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  propLogicOVQ5B3QYRHE2 _ _ factSBNROG4D4LHI (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factXWYCVWYRWMX5 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
private theorem factVRVS3VZZGT5D : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factXWYCVWYRWMX5 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem fact4GA2HUCK4PST : ¬(SecondCountableTopology (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factVRVS3VZZGT5D («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBYTOK2ZHF4Z4 : ¬(Finite (spRBNNZHQMBTGP)) :=
  propLogicHSOW4744KAQM _ _ fact4GA2HUCK4PST (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spRBNNZHQMBTGP)))
private theorem factCZWNRMI7H5NC : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.not_hasCountableDispersionSet
private theorem fact7TPOASQWI2FK : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factCZWNRMI7H5NC (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factFU7EK7C46VF2 : ¬(Countable (spRBNNZHQMBTGP)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y fact7TPOASQWI2FK («conditional_rule.wedge-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factKGSUQBCJKTGS : ¬(TopologyByExample.Cardinals.density TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) := TopologyByExample.CompactSupercontinuumStar.not_smallDensity
private theorem factJAUUCSAAW7HR : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogicHSOW4744KAQM _ _ factKGSUQBCJKTGS (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-density-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h1 := h1))
private theorem fact3BGFRBV4OKKI : ¬(Cardinal.mk (spRBNNZHQMBTGP) ≤ Cardinal.continuum) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factJAUUCSAAW7HR («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factD2XPTC3LGQGC : ¬(TopologyByExample.WeightAtMostContinuum (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factXWYCVWYRWMX5 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBZONAKATQRLH : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factGN75ZKUNOEBO : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
private theorem factNIPWRXSF7Q33 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2LID34P6SCUI _ _ factGN75ZKUNOEBO (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factQUNFW24RO4ZI : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicMOXRQAPASZVF _ _ _ factXWYCVWYRWMX5 factNIPWRXSF7Q33 (fun _ h2 ↦ «conditional_rule.dyadic-not-weight-at-most-c-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
private theorem factJ7HHOPYS5DLJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factBZONAKATQRLH factQUNFW24RO4ZI (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factSERMCERMWFZJ : ¬(TopologicalSpace.MetrizableSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factJ7HHOPYS5DLJ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQG6BMXCF7JUF : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKGSUQBCJKTGS (fun _ ↦ «conditional_rule.separable-implies-density-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factLEPENRC3AUEM : ¬(TopologicalSpace.SeparableSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factQG6BMXCF7JUF («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factYDULGU4GFM3X : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factPTGROHKRHX5E : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicYCMM5BW4C75D _ _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factYDULGU4GFM3X factJAUUCSAAW7HR (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
private theorem factJNLUCQGLKSV5 : ¬(∀ S : Set (Set (spRBNNZHQMBTGP)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factPTGROHKRHX5E («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factOKC7UMYRLBZA : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factJAUUCSAAW7HR (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factEW3JJSJIVHTW : ¬(FirstCountableTopology (spRBNNZHQMBTGP)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factOKC7UMYRLBZA («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQ5CZUEGIR26O : FrechetUrysohnSpace (spRBNNZHQMBTGP) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factYDULGU4GFM3X Shared01.factWXPKS62Q7WON («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQKGXO2KY2NZV : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factYDULGU4GFM3X (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factCXZMKETAEC64 : SequentialSpace (spRBNNZHQMBTGP) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factQKGXO2KY2NZV Shared01.fact73A2YDVWFGEL («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact6ZMCNJTUCLQF : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQKGXO2KY2NZV (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factUNFWBMVCQVXT : TopologyByExample.CountablyTightSpace (spRBNNZHQMBTGP) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y fact6ZMCNJTUCLQF Shared01.factWUWW5F5PLLSY («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact3HX56MQAQOA2 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factYDULGU4GFM3X (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factMITF3MJLZ2EC : TopologyByExample.RadialSpace (spRBNNZHQMBTGP) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y fact3HX56MQAQOA2 Shared01.fact3OUHSBW5XRRP («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJBXTROKX2JJX : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factBZONAKATQRLH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factNMGHZNL5JFJB : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factQKGXO2KY2NZV factJBXTROKX2JJX (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factUZKEMMWXGLD7 : SeqCompactSpace (spRBNNZHQMBTGP) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factNMGHZNL5JFJB Shared01.factVZAZKBSYJXWU («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDJVSQMCECWSP : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.locallyInjectivelyPathConnectedSpace
private theorem factGS5LLJKJLRTH : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6DA6N4C2DQ5K : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h637 : (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := h1
    let : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)
  have h636 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogicEE4JCWCB7VBZ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) fact2K5BQJCQYRUR factGS5LLJKJLRTH factQG6BMXCF7JUF h637
  exact h636
private theorem factFQR6R7GLC5CN : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DA6N4C2DQ5K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem fact7OQG47BTPYZH : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicX473YDSLEZCU _ _ _ factDJVSQMCECWSP factFQR6R7GLC5CN (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
private theorem factGLEOF5ITGHGH : TopologyByExample.HasNontrivialConvergentSequence (spRBNNZHQMBTGP) :=
  propLogicYS2BP3YFGNSZ _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y fact7OQG47BTPYZH («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQT6CN7LUWDHM : ¬(TopologyByExample.ContainsBetaNat (spRBNNZHQMBTGP)) :=
  propLogic67LCN257G4DQ _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factNIPWRXSF7Q33 Shared01.factNJHGE6OI5GIS («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact2FEILW4WWLTP : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factJBXTROKX2JJX factOKC7UMYRLBZA (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factT3HYXIVX2DAS : ¬(PerfectlyNormalSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y fact2FEILW4WWLTP («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factC2GHT6ZLQATV : TopologyByExample.HereditarilyParacompactSpace (spRBNNZHQMBTGP) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factGN75ZKUNOEBO Shared01.factHTK4GAQM7FTH («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factXEGG5ADLQP7O : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factGN75ZKUNOEBO factG5LSWRJ6WG7V (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factHWA63OHKQFHE : CompletelyNormalSpace (spRBNNZHQMBTGP) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factXEGG5ADLQP7O Shared01.fact5JUGEJL4I5GY («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBKC3FESAINLV : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factQG6BMXCF7JUF (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factZZRITKLJA7YA : ¬(TopologyByExample.HereditarilySeparableSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factBKC3FESAINLV («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factUQ4545XVMR22 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCZWNRMI7H5NC (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factRXP7OFOLLJO6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factSBNROG4D4LHI factUQ4545XVMR22 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factEWZNNIXYLR2P : ¬(TopologyByExample.ScatteredSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factRXP7OFOLLJO6 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factREOGGSKJPBOD : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factVRVS3VZZGT5D (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factAW6NKRMRU25I : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factGS5LLJKJLRTH factREOGGSKJPBOD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem fact5BMUDGAFJL72 : ¬(ZeroDimensionalSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factAW6NKRMRU25I («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact2TXCP3UG7FOY : T2Space (spRBNNZHQMBTGP) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factG5LSWRJ6WG7V Shared01.factTMAJ4LVCAQHY («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factG4ESDLEFKBBI : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUQ4545XVMR22 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factCCOX6UAF7YJT : ¬(TotallySeparatedSpace (spRBNNZHQMBTGP)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factG4ESDLEFKBBI («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factA7B55E6EMCJ6 : ¬(ExtremallyDisconnected (spRBNNZHQMBTGP)) :=
  propLogicPO62FX7M2V75 _ _ _ fact2TXCP3UG7FOY factCCOX6UAF7YJT (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spRBNNZHQMBTGP)))
private theorem factKPQNMXQPI4ON : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factVRVS3VZZGT5D (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
private theorem factDHNFSXN7MKMX : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factKPQNMXQPI4ON factNIPWRXSF7Q33 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
private theorem factGYWM2KNTY4E5 : ¬(TopologyByExample.FSpace (spRBNNZHQMBTGP)) :=
  propLogicNXBXYWRXBIWK _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factDHNFSXN7MKMX («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDLRQW2W2GZLI : ¬(∃ o : LinearOrder (spRBNNZHQMBTGP), @OrderTopology (spRBNNZHQMBTGP) _ o.toPreorder) := by
  have h684 : (∃ o : LinearOrder (spRBNNZHQMBTGP), @OrderTopology (spRBNNZHQMBTGP) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (spRBNNZHQMBTGP)) → (FirstCountableTopology (spRBNNZHQMBTGP)) := by
    clear * -
    let X : Type _ := spRBNNZHQMBTGP
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (spRBNNZHQMBTGP) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (spRBNNZHQMBTGP))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (spRBNNZHQMBTGP))
  have h683 : ¬(∃ o : LinearOrder (spRBNNZHQMBTGP), @OrderTopology (spRBNNZHQMBTGP) _ o.toPreorder) := propLogicCEAWPNL42FWE (TopologyByExample.CountablyTightSpace (spRBNNZHQMBTGP)) (FirstCountableTopology (spRBNNZHQMBTGP)) (∃ o : LinearOrder (spRBNNZHQMBTGP), @OrderTopology (spRBNNZHQMBTGP) _ o.toPreorder) factUNFWBMVCQVXT factEW3JJSJIVHTW h684
  exact h683
private theorem factSKAQ5QGHV7SZ : ¬(TopologyByExample.DyadicSpace (spRBNNZHQMBTGP)) :=
  propLogicBTI3WTX5LYSO _ _ factJNLUCQGLKSV5 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spRBNNZHQMBTGP)))
private theorem factEQ5GYG7KGHUJ : ¬(TopologyByExample.EberleinCompactSpace (spRBNNZHQMBTGP)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y Shared01.factDFQYBYGFA3AR («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factWM64PVRZSXAU : ¬(TopologyByExample.CorsonCompactSpace (spRBNNZHQMBTGP)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y Shared01.factCI6VL4F4WODP («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBEVZIOBAZCD6 : PreconnectedSpace (spRBNNZHQMBTGP) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factGS5LLJKJLRTH Shared01.factR75275RWXWFY («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact3K56H7BXFLLW : CompactSpace (spRBNNZHQMBTGP) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factBI3ZXBUNPWKE Shared01.factRQXBCIJ7576Y factBZONAKATQRLH Shared01.factVAPGUXWYMGFY («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSXLEK2SZJZBE : Nonempty TopologyByExample.CompactUncountableStar := by
  have h698 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  exact h698
private theorem factQMVBRGX3G7DZ : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h699 : Nonempty TopologyByExample.CompactUncountableStar := conditionSXLEK2SZJZBE
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factOWH5NEQNTGSW (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)))
private theorem factJS7WF5DUTIUN : ¬(SecondCountableTopology (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factMPZJ2VF6WR7V («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNQMZQ3UY2GKG : ¬(Finite (spOZQOWB76FIAV)) :=
  propLogicHSOW4744KAQM _ _ factJS7WF5DUTIUN (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spOZQOWB76FIAV)))
private theorem fact47J4WXOPKYDD : ¬(Countable (spOZQOWB76FIAV)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.fact4SK4IFARULU3 («conditional_rule.wedge-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact43TI72HY2FXV : Cardinal.mk (spOZQOWB76FIAV) ≤ Cardinal.continuum :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.fact3OGWXK7UZYFB Shared01.fact6DA7ZVJVMN6T («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factHGOLPQRCM2DQ : TopologyByExample.WeightAtMostContinuum (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factP5JNZK6PNGCC Shared01.factFDD5YIK27DVA («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTMG2UB32K4ZL : ¬(TopologicalSpace.MetrizableSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factKWRMVFIHS4TL («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGMR3ZWGE3XPY : ¬(TopologicalSpace.SeparableSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.fact44KEY54SEEUM («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact7SBRECTA3HHA : ¬(∀ S : Set (Set (spOZQOWB76FIAV)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factRKK3KT7ZCLPV («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factRQXVGEHOCOQH : ¬(FirstCountableTopology (spOZQOWB76FIAV)) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factSKH4VOVNCPJ6 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factRR4BQCTXGF4M : FrechetUrysohnSpace (spOZQOWB76FIAV) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factNVVAFW3PQ733 Shared01.factWXPKS62Q7WON («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factMZEMIR2GPFMK : SequentialSpace (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factUWJXSEPDCOPW Shared01.fact73A2YDVWFGEL («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factHSONSRZVO2KH : TopologyByExample.CountablyTightSpace (spOZQOWB76FIAV) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factZNO5RORIWHNK Shared01.factWUWW5F5PLLSY («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJQHLNKOOL5ZK : TopologyByExample.RadialSpace (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factAZNUW7NH3TQC Shared01.fact3OUHSBW5XRRP («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factC34FTMROLQD4 : SeqCompactSpace (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factIDTJYUKK6EFA Shared01.factVZAZKBSYJXWU («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factYGFSNV5TN5CP : TopologyByExample.HasNontrivialConvergentSequence (spOZQOWB76FIAV) :=
  propLogicYS2BP3YFGNSZ _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.fact2C5KM7FNG662 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factLQEYCODWKPYD : ¬(TopologyByExample.ContainsBetaNat (spOZQOWB76FIAV)) :=
  propLogic67LCN257G4DQ _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factKW5IQ5Y355AG Shared01.factNJHGE6OI5GIS («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factZS5GH7ZUIYPB : ¬(PerfectlyNormalSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factBYQNVQCHXNCG («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factK7Z5FIPUZQ2T : TopologyByExample.HereditarilyParacompactSpace (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factPNE3XBZZVBLZ Shared01.factHTK4GAQM7FTH («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNKTZNE2HR6MO : CompletelyNormalSpace (spOZQOWB76FIAV) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factRTBRELEV4TKA Shared01.fact5JUGEJL4I5GY («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factLDPYIOECISZ7 : ¬(TopologyByExample.HereditarilySeparableSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factNO3ORHT66NGP («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNXBMU64VJM6K : ¬(TopologyByExample.ScatteredSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factJX34WYCF53ZC («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factYH3JSI3NIFHS : ¬(ZeroDimensionalSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factUAL6KRQK2ZJW («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact5TARMYFWQESF : T2Space (spOZQOWB76FIAV) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factJ7GO4QUMDJW6 Shared01.factTMAJ4LVCAQHY («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDG2GQIGAWUS2 : ¬(TotallySeparatedSpace (spOZQOWB76FIAV)) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factGBGUTNRFRY4Y («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factFATUPWR6VQXH : ¬(ExtremallyDisconnected (spOZQOWB76FIAV)) :=
  propLogicPO62FX7M2V75 _ _ _ fact5TARMYFWQESF factDG2GQIGAWUS2 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (spOZQOWB76FIAV)))
private theorem factAJSDNJPN5HEJ : ¬(TopologyByExample.FSpace (spOZQOWB76FIAV)) :=
  propLogicNXBXYWRXBIWK _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factCXRNJOREPHGM («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXICTN6OZIQO3 : ¬(∃ o : LinearOrder (spOZQOWB76FIAV), @OrderTopology (spOZQOWB76FIAV) _ o.toPreorder) := by
  have h752 : (∃ o : LinearOrder (spOZQOWB76FIAV), @OrderTopology (spOZQOWB76FIAV) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (spOZQOWB76FIAV)) → (FirstCountableTopology (spOZQOWB76FIAV)) := by
    clear * -
    let X : Type _ := spOZQOWB76FIAV
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (spOZQOWB76FIAV) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (spOZQOWB76FIAV))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (spOZQOWB76FIAV))
  have h751 : ¬(∃ o : LinearOrder (spOZQOWB76FIAV), @OrderTopology (spOZQOWB76FIAV) _ o.toPreorder) := propLogicCEAWPNL42FWE (TopologyByExample.CountablyTightSpace (spOZQOWB76FIAV)) (FirstCountableTopology (spOZQOWB76FIAV)) (∃ o : LinearOrder (spOZQOWB76FIAV), @OrderTopology (spOZQOWB76FIAV) _ o.toPreorder) factHSONSRZVO2KH factRQXVGEHOCOQH h752
  exact h751
private theorem factKYMYP7RZEUJR : ¬(TopologyByExample.DyadicSpace (spOZQOWB76FIAV)) :=
  propLogicBTI3WTX5LYSO _ _ fact7SBRECTA3HHA (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (spOZQOWB76FIAV)))
private theorem factIKRE6PICHQYO : ¬(TopologyByExample.EberleinCompactSpace (spOZQOWB76FIAV)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factDFQYBYGFA3AR («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact5MMFHK6NJHE3 : ¬(TopologyByExample.CorsonCompactSpace (spOZQOWB76FIAV)) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factCI6VL4F4WODP («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNSQWBW55XCXW : PreconnectedSpace (spOZQOWB76FIAV) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factQFPAA4GTPKVC Shared01.factR75275RWXWFY («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factE6LKE3NVDKL4 : CompactSpace (spOZQOWB76FIAV) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ Shared01.factRQXBCIJ7576Y Shared01.factEWQRZQBN7PUB Shared01.factVAPGUXWYMGFY («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare)))
-- 0011000011111100000000000000: sum(fort-uncountable, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨factR676F3UIEMJI, fact4CZTH2VS4ZDS, factX4CYVVUHO5NS, factVOLE3LFDWV6O, factI7754DTNC2TE, factVGBYT7A2OWNL, factAEAGUYEV7TWY, fact4E4M52CXGXBY, fact6BPI4D6YIDZW, factVT5RV5A4Z5UY, factUEF7HBTHFUM3, factUW6X7AYFVUAR, factVT2ZMZSG5ZXL, factPJLHBNAWGF4O, fact27EMGA4QX7QG, factLAPAQHYQI7XV, fact5DC4RYUJCLGL, factU5L4RZCBNZV4, factZS2YV6YMTRJF, factG4FUNRY4U4DU, fact2JFBLAF2W5XN, factJDUILWWMJRJA, factNTAGNU4JPVQ2, factWFID5KHLTRS7, fact2LOH3QGOMUCC, factDCQTWAMDJ45Q, factETNUZM5WXTPJ, factNFJYWLL3MJDI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16140 : Nat).testBit i.val) :=
  Core.mk_realises 16140 (dec_false factR676F3UIEMJI) (dec_false fact4CZTH2VS4ZDS) (dec_true factX4CYVVUHO5NS) (dec_true factVOLE3LFDWV6O) (dec_false factI7754DTNC2TE) (dec_false factVGBYT7A2OWNL) (dec_false factAEAGUYEV7TWY) (dec_false fact4E4M52CXGXBY) (dec_true fact6BPI4D6YIDZW) (dec_true factVT5RV5A4Z5UY) (dec_true factUEF7HBTHFUM3) (dec_true factUW6X7AYFVUAR) (dec_true factVT2ZMZSG5ZXL) (dec_true factPJLHBNAWGF4O) (dec_false fact27EMGA4QX7QG) (dec_false factLAPAQHYQI7XV) (dec_false fact5DC4RYUJCLGL) (dec_false factU5L4RZCBNZV4) (dec_false factZS2YV6YMTRJF) (dec_false factG4FUNRY4U4DU) (dec_false fact2JFBLAF2W5XN) (dec_false factJDUILWWMJRJA) (dec_false factNTAGNU4JPVQ2) (dec_false factWFID5KHLTRS7) (dec_false fact2LOH3QGOMUCC) (dec_false factDCQTWAMDJ45Q) (dec_false factETNUZM5WXTPJ) (dec_false factNFJYWLL3MJDI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16140 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨factVAVGRT32D4YS, fact3FIZCNPXTQ2I⟩, realises11⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨factZUBAHO4RBC3T, factTUWQSNKJHE2N, factPQXWCSWCAYN6, factT3HR7N6EBU2H, factI2LP4H4DGGKC, factTUBYY6OJY3X3, factEDX6TI5NE63S, fact2HCFEMUTWUQK, fact4HNC3GU7WP26, fact7OETJADIMXLK, factBXLSRUZZVWWC, factRQHBXHXFN57X, fact7OIFLKPJXKES, factL3PGLJAGONEC, factDWT3FXSLDXKV, factKKGNIWRMJ4ZE, factS5QDNNAVWIQP, factHP7QN7ATRRSI, factNSDA7P36JC5G, factCZDUGGBMDNTS, factKXUGDAJ6CFGP, fact3CPKAZW3DEGC, factUZZB3PK7XWJT, factNDFCJSMLJKWE, factFDRC5UROKHVW, factEYTZSIYHZHEJ, factK6AOU3SQILUF, factMW6LXCA3CU3B⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false factZUBAHO4RBC3T) (dec_false factTUWQSNKJHE2N) (dec_true factPQXWCSWCAYN6) (dec_true factT3HR7N6EBU2H) (dec_false factI2LP4H4DGGKC) (dec_false factTUBYY6OJY3X3) (dec_false factEDX6TI5NE63S) (dec_false fact2HCFEMUTWUQK) (dec_true fact4HNC3GU7WP26) (dec_true fact7OETJADIMXLK) (dec_true factBXLSRUZZVWWC) (dec_true factRQHBXHXFN57X) (dec_true fact7OIFLKPJXKES) (dec_true factL3PGLJAGONEC) (dec_false factDWT3FXSLDXKV) (dec_false factKKGNIWRMJ4ZE) (dec_true factS5QDNNAVWIQP) (dec_true factHP7QN7ATRRSI) (dec_false factNSDA7P36JC5G) (dec_false factCZDUGGBMDNTS) (dec_false factKXUGDAJ6CFGP) (dec_false fact3CPKAZW3DEGC) (dec_false factUZZB3PK7XWJT) (dec_false factNDFCJSMLJKWE) (dec_false factFDRC5UROKHVW) (dec_false factEYTZSIYHZHEJ) (dec_false factK6AOU3SQILUF) (dec_false factMW6LXCA3CU3B)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨factSJFP67TU6ZZQ, factJGBGBANKGH6J⟩, realises26⟩
-- 0011000011111100110010000000: sum(double-arrow, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))))) := ⟨factJZHGDKQU6AZL, factS4PTCLT3FWXO, factXQLDXZVYL4IC, factGSPZCZGBWKM3, factDDRAIFVR2HY3, fact7AWOL47OJRRM, factFFYVZS4USP4M, factU57MZKXHHTLI, factFSSCJHWDTUUY, factBWKIRPJ6B7BS, factP7F274D3N7TE, factRC4ETXUU2DPP, factIQQLBCXROVN7, factKYK5GE5CE7D7, fact777IUML2R4ZD, factXKSMMHRAAX4F, factZ2G5YXZZ5M7H, factFZXHCJX6BDDP, factWLKAMF5NL5MC, factWFA6GXPDLWN4, factZV5HUHAJC5RE, factO66D3PKX7MZD, factCGOW5XQY5EMB, factEAMJGZQS6BT2, factWWCVZFLD65P7, factTUAVX2D5W3Y4, factTUIAH5T5TFZX, factCKQH6UBHSWXM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  Core.mk_realises 1261324 (dec_false factJZHGDKQU6AZL) (dec_false factS4PTCLT3FWXO) (dec_true factXQLDXZVYL4IC) (dec_true factGSPZCZGBWKM3) (dec_false factDDRAIFVR2HY3) (dec_false fact7AWOL47OJRRM) (dec_false factFFYVZS4USP4M) (dec_false factU57MZKXHHTLI) (dec_true factFSSCJHWDTUUY) (dec_true factBWKIRPJ6B7BS) (dec_true factP7F274D3N7TE) (dec_true factRC4ETXUU2DPP) (dec_true factIQQLBCXROVN7) (dec_true factKYK5GE5CE7D7) (dec_false fact777IUML2R4ZD) (dec_false factXKSMMHRAAX4F) (dec_true factZ2G5YXZZ5M7H) (dec_true factFZXHCJX6BDDP) (dec_false factWLKAMF5NL5MC) (dec_false factWFA6GXPDLWN4) (dec_true factZV5HUHAJC5RE) (dec_false factO66D3PKX7MZD) (dec_false factCGOW5XQY5EMB) (dec_false factEAMJGZQS6BT2) (dec_false factWWCVZFLD65P7) (dec_false factTUAVX2D5W3Y4) (dec_false factTUIAH5T5TFZX) (dec_false factCKQH6UBHSWXM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1261324 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨factVEXMM5ONHVNR, factRUYQAETJCIWO⟩, realises57⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨factDPASPXVWMY67, factWCPKGYB2JVX5, factDIWWW7SH7ET4, factAAF3IZOSM74T, factMKYCISEAHPAT, factCXOUJ7GFXJDN, factD7QRAP74AYXM, factSPGXZAYXBOJL, factLNLOC4GKVRVI, factFOV3W7CDCCZN, fact2GKRIQEVRVVT, fact6MIULHPDZGB7, factDD4E7RIEZRSZ, factQN37PJXBTNRA, factXAPVLYWOK5BN, factTHW6OIFAU6Y6, fact3ESIU5PZDHFP, fact7FPAVF36SZVO, fact47COKBPEFXQM, fact3VFYPW3U5XIO, fact4S5JKWNDFBQ6, factPLIULLWUXNYW, factLXQZRZJAGAKZ, factOXZ6BA2IZ2MS, fact6GDVRF7WV7J2, factL4K5RRCPR2LQ, factJL5GZQBA3B4B, factSCI35AZLZHPT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false factDPASPXVWMY67) (dec_false factWCPKGYB2JVX5) (dec_true factDIWWW7SH7ET4) (dec_true factAAF3IZOSM74T) (dec_false factMKYCISEAHPAT) (dec_false factCXOUJ7GFXJDN) (dec_false factD7QRAP74AYXM) (dec_false factSPGXZAYXBOJL) (dec_true factLNLOC4GKVRVI) (dec_true factFOV3W7CDCCZN) (dec_true fact2GKRIQEVRVVT) (dec_true fact6MIULHPDZGB7) (dec_true factDD4E7RIEZRSZ) (dec_true factQN37PJXBTNRA) (dec_false factXAPVLYWOK5BN) (dec_false factTHW6OIFAU6Y6) (dec_false fact3ESIU5PZDHFP) (dec_false fact7FPAVF36SZVO) (dec_false fact47COKBPEFXQM) (dec_true fact3VFYPW3U5XIO) (dec_true fact4S5JKWNDFBQ6) (dec_false factPLIULLWUXNYW) (dec_false factLXQZRZJAGAKZ) (dec_false factOXZ6BA2IZ2MS) (dec_false fact6GDVRF7WV7J2) (dec_false factL4K5RRCPR2LQ) (dec_false factJL5GZQBA3B4B) (dec_false factSCI35AZLZHPT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨factCR3SIQ5OCRKA, factYXOEPE22XQIY⟩, realises69⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨Shared01.factGKZQF3ARLCCH, Shared01.factGXKMS3MVKV7M, Shared01.factM3H5PIHFB7P2, Shared01.fact35X5PUNVS27S, Shared01.factCNZIATXH7RDD, Shared01.factNGROP5SNKD6D, Shared01.factV5VTJHSSN3P3, Shared01.factHEXU44SQF4N3, Shared01.factEQVGDS6AE6EQ, Shared01.factJX3FBDEXTSWK, Shared01.factE6XCIZ3EPA4N, Shared01.factVHFYORSRS3CG, Shared01.factLC3GA4QODHDO, Shared01.factOWUOFVWWDV4C, Shared01.factVF3U2OJLET55, Shared01.fact45O62BFZJKVS, Shared01.fact3PCUU5SJFOXK, Shared01.fact6HYWVTPH4SIL, Shared01.factVT6NVYSTNPYD, Shared01.factUC2XKORNQRYO, Shared01.fact7VR2GSCPEPBW, Shared01.factDOX6E3BB5WFO, Shared01.factDLJ232FECOVJ, Shared01.factU3PRJYDN7N5L, Shared01.factX4KCRGOCWSWG, Shared01.factZHM3WHVCBBU4, Shared01.factJ6C33BNT56MB, factYET7AG73DJLR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false Shared01.factGKZQF3ARLCCH) (dec_false Shared01.factGXKMS3MVKV7M) (dec_true Shared01.factM3H5PIHFB7P2) (dec_true Shared01.fact35X5PUNVS27S) (dec_false Shared01.factCNZIATXH7RDD) (dec_true Shared01.factNGROP5SNKD6D) (dec_true Shared01.factV5VTJHSSN3P3) (dec_true Shared01.factHEXU44SQF4N3) (dec_true Shared01.factEQVGDS6AE6EQ) (dec_true Shared01.factJX3FBDEXTSWK) (dec_true Shared01.factE6XCIZ3EPA4N) (dec_true Shared01.factVHFYORSRS3CG) (dec_true Shared01.factLC3GA4QODHDO) (dec_true Shared01.factOWUOFVWWDV4C) (dec_false Shared01.factVF3U2OJLET55) (dec_true Shared01.fact45O62BFZJKVS) (dec_true Shared01.fact3PCUU5SJFOXK) (dec_true Shared01.fact6HYWVTPH4SIL) (dec_true Shared01.factVT6NVYSTNPYD) (dec_false Shared01.factUC2XKORNQRYO) (dec_true Shared01.fact7VR2GSCPEPBW) (dec_false Shared01.factDOX6E3BB5WFO) (dec_false Shared01.factDLJ232FECOVJ) (dec_true Shared01.factU3PRJYDN7N5L) (dec_false Shared01.factX4KCRGOCWSWG) (dec_false Shared01.factZHM3WHVCBBU4) (dec_false Shared01.factJ6C33BNT56MB) (dec_false factYET7AG73DJLR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨Shared01.factWYYTXTCRNNG4, Shared01.fact6RFMG6WABC4G⟩, realises90⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨factZUSVODCIQCTZ, factXSNIGBLH5L2L, factAFBIJHVVYE4K, factAW62MXJ3YTY7, factKZCYCKQVCS4X, fact4QAVEVVVLVDW, factOL73H4P236VT, factS4Y2IHEAHOM6, factZXNJ25U6V3SG, factTEY7I67DOYBL, fact7TZH54MSXFOA, factOPRYE23SEXLD, factNMQJRMYHBMUV, factP2LM7BKUHD54, factW6I5STGOMUB3, fact4CQIKSOTUJXB, factNACAJLW7KUI4, factN6FJDPBQJTRV, factIXFPPU5NL7CX, factUI5UBVJGDSLD, fact35RTSZOWM35K, factIIQHINHNUZ2F, factB2N5EVQRXYMO, factZHJUTFTMB77P, factRMY4IOLEEX2S, factNX22J5GN3AJU, factHUC2VZ6UKX23, factUV7ZKFMCIZZH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false factZUSVODCIQCTZ) (dec_false factXSNIGBLH5L2L) (dec_true factAFBIJHVVYE4K) (dec_true factAW62MXJ3YTY7) (dec_false factKZCYCKQVCS4X) (dec_false fact4QAVEVVVLVDW) (dec_false factOL73H4P236VT) (dec_false factS4Y2IHEAHOM6) (dec_true factZXNJ25U6V3SG) (dec_true factTEY7I67DOYBL) (dec_true fact7TZH54MSXFOA) (dec_true factOPRYE23SEXLD) (dec_true factNMQJRMYHBMUV) (dec_true factP2LM7BKUHD54) (dec_false factW6I5STGOMUB3) (dec_false fact4CQIKSOTUJXB) (dec_false factNACAJLW7KUI4) (dec_false factN6FJDPBQJTRV) (dec_false factIXFPPU5NL7CX) (dec_true factUI5UBVJGDSLD) (dec_true fact35RTSZOWM35K) (dec_false factIIQHINHNUZ2F) (dec_false factB2N5EVQRXYMO) (dec_false factZHJUTFTMB77P) (dec_false factRMY4IOLEEX2S) (dec_true factNX22J5GN3AJU) (dec_true factHUC2VZ6UKX23) (dec_false factUV7ZKFMCIZZH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨factCW36GVAYSHCN, factAH3GSVICFD3R⟩, realises122⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨factJDE4GLSLED7P, fact3JL5YQ5L7BEH, factWUIOKCOUUZ4Q, fact3ASWLB5VMVJW, factPRRRM2TWHDG5, fact4CI4WLUYZKQG, factJ6RLHH5H6GJ4, factFDQI2TG7H4TR, factLNT2QZUWV7GY, factRVLC723S6J34, factWNMLDOKB7JZH, factX5JRXVK5TFJG, factIDCJS6KGWI4M, factJH3IPXBDEYGU, factWPAVBDXNOPN7, factHVP57C53Y5KT, fact6BXCIFTBTAV2, factGHMAYQ7DPETR, factVTII3SO6LRIO, fact2VS6WH6N4HCF, factSMTSV6VQK7TM, factOKRYXPSDCC36, fact6XIIH3CZUBZ5, factTSDVCMEN3FYK, factBCA2VTA4ZR4Y, factTM2FOQ47ZG3Z, factCOLUCXBW25M6, factANAKCQ2QTE2Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false factJDE4GLSLED7P) (dec_false fact3JL5YQ5L7BEH) (dec_true factWUIOKCOUUZ4Q) (dec_true fact3ASWLB5VMVJW) (dec_true factPRRRM2TWHDG5) (dec_true fact4CI4WLUYZKQG) (dec_true factJ6RLHH5H6GJ4) (dec_true factFDQI2TG7H4TR) (dec_true factLNT2QZUWV7GY) (dec_true factRVLC723S6J34) (dec_true factWNMLDOKB7JZH) (dec_true factX5JRXVK5TFJG) (dec_true factIDCJS6KGWI4M) (dec_true factJH3IPXBDEYGU) (dec_false factWPAVBDXNOPN7) (dec_true factHVP57C53Y5KT) (dec_true fact6BXCIFTBTAV2) (dec_true factGHMAYQ7DPETR) (dec_true factVTII3SO6LRIO) (dec_false fact2VS6WH6N4HCF) (dec_false factSMTSV6VQK7TM) (dec_false factOKRYXPSDCC36) (dec_false fact6XIIH3CZUBZ5) (dec_true factTSDVCMEN3FYK) (dec_true factBCA2VTA4ZR4Y) (dec_true factTM2FOQ47ZG3Z) (dec_true factCOLUCXBW25M6) (dec_false factANAKCQ2QTE2Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨factTXJCZ2WMHPEY, factWMTPECIN65CA⟩, realises126⟩
-- 0011011011111100000000000001: helly-mod-double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(Finite TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(Countable TopologyByExample.HellyModDoubleArrow.Space)) ∧ (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) := ⟨factDUWYQPX7FYLT, factSNZEYI33UWSD, factDH4UATE7RBQJ, factJPPPGJVG44YP, factNC5TQK43M2AY, fact5ECMWJ6FO6OH, factDBG7TWGVDJS2, factHJHOXXDISLR4, factFVLUUWHWDTRJ, fact3UAFR3PQ5XF2, factDCYE7SECBQ6Z, factBAJ4ZYLLQVUK, factUNZEO2ZXJBFO, factCDPVX5F3NGV2, fact2TCJCICBGRKS, factQGC3ANN36AM2, factBWCHYF6EEDGB, factPZV55ZNLFDG3, fact76N3RMVGXEAY, factJ43MZ7KRP2MZ, fact2ZWX3QX7BATE, factEFJSLW4VKOPF, factCYU3PESKV2Y7, fact5ZVCSEUTS544, factDPOVHCP3EWJU, factNYJ4S3J3LGO3, factGYXOIVJZGVK7, factGPUKXEVH4LDV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow (TopologyByExample.HellyModDoubleArrow.Space) = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  Core.mk_realises 134233964 (dec_false factDUWYQPX7FYLT) (dec_false factSNZEYI33UWSD) (dec_true factDH4UATE7RBQJ) (dec_true factJPPPGJVG44YP) (dec_false factNC5TQK43M2AY) (dec_true fact5ECMWJ6FO6OH) (dec_true factDBG7TWGVDJS2) (dec_false factHJHOXXDISLR4) (dec_true factFVLUUWHWDTRJ) (dec_true fact3UAFR3PQ5XF2) (dec_true factDCYE7SECBQ6Z) (dec_true factBAJ4ZYLLQVUK) (dec_true factUNZEO2ZXJBFO) (dec_true factCDPVX5F3NGV2) (dec_false fact2TCJCICBGRKS) (dec_false factQGC3ANN36AM2) (dec_false factBWCHYF6EEDGB) (dec_false factPZV55ZNLFDG3) (dec_false fact76N3RMVGXEAY) (dec_false factJ43MZ7KRP2MZ) (dec_false fact2ZWX3QX7BATE) (dec_false factEFJSLW4VKOPF) (dec_false factCYU3PESKV2Y7) (dec_false fact5ZVCSEUTS544) (dec_false factDPOVHCP3EWJU) (dec_false factNYJ4S3J3LGO3) (dec_false factGYXOIVJZGVK7) (dec_true factGPUKXEVH4LDV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HellyModDoubleArrow.Space), inferInstance, ⟨factTACMPUOINL4D, factHGEWQY6ZFLPM⟩, realises142⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨factBYTOK2ZHF4Z4, factFU7EK7C46VF2, fact3BGFRBV4OKKI, factD2XPTC3LGQGC, factSERMCERMWFZJ, factLEPENRC3AUEM, factJNLUCQGLKSV5, factEW3JJSJIVHTW, factQ5CZUEGIR26O, factCXZMKETAEC64, factUNFWBMVCQVXT, factMITF3MJLZ2EC, factUZKEMMWXGLD7, factGLEOF5ITGHGH, factQT6CN7LUWDHM, factT3HYXIVX2DAS, factC2GHT6ZLQATV, factHWA63OHKQFHE, factZZRITKLJA7YA, factEWZNNIXYLR2P, fact5BMUDGAFJL72, factA7B55E6EMCJ6, factGYWM2KNTY4E5, factDLRQW2W2GZLI, factSKAQ5QGHV7SZ, factEQ5GYG7KGHUJ, factWM64PVRZSXAU, factBEVZIOBAZCD6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false factBYTOK2ZHF4Z4) (dec_false factFU7EK7C46VF2) (dec_false fact3BGFRBV4OKKI) (dec_false factD2XPTC3LGQGC) (dec_false factSERMCERMWFZJ) (dec_false factLEPENRC3AUEM) (dec_false factJNLUCQGLKSV5) (dec_false factEW3JJSJIVHTW) (dec_true factQ5CZUEGIR26O) (dec_true factCXZMKETAEC64) (dec_true factUNFWBMVCQVXT) (dec_true factMITF3MJLZ2EC) (dec_true factUZKEMMWXGLD7) (dec_true factGLEOF5ITGHGH) (dec_false factQT6CN7LUWDHM) (dec_false factT3HYXIVX2DAS) (dec_true factC2GHT6ZLQATV) (dec_true factHWA63OHKQFHE) (dec_false factZZRITKLJA7YA) (dec_false factEWZNNIXYLR2P) (dec_false fact5BMUDGAFJL72) (dec_false factA7B55E6EMCJ6) (dec_false factGYWM2KNTY4E5) (dec_false factDLRQW2W2GZLI) (dec_false factSKAQ5QGHV7SZ) (dec_false factEQ5GYG7KGHUJ) (dec_false factWM64PVRZSXAU) (dec_true factBEVZIOBAZCD6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact3K56H7BXFLLW, fact2TXCP3UG7FOY⟩, realises155⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨factNQMZQ3UY2GKG, fact47J4WXOPKYDD, fact43TI72HY2FXV, factHGOLPQRCM2DQ, factTMG2UB32K4ZL, factGMR3ZWGE3XPY, fact7SBRECTA3HHA, factRQXVGEHOCOQH, factRR4BQCTXGF4M, factMZEMIR2GPFMK, factHSONSRZVO2KH, factJQHLNKOOL5ZK, factC34FTMROLQD4, factYGFSNV5TN5CP, factLQEYCODWKPYD, factZS5GH7ZUIYPB, factK7Z5FIPUZQ2T, factNKTZNE2HR6MO, factLDPYIOECISZ7, factNXBMU64VJM6K, factYH3JSI3NIFHS, factFATUPWR6VQXH, factAJSDNJPN5HEJ, factXICTN6OZIQO3, factKYMYP7RZEUJR, factIKRE6PICHQYO, fact5MMFHK6NJHE3, factNSQWBW55XCXW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false factNQMZQ3UY2GKG) (dec_false fact47J4WXOPKYDD) (dec_true fact43TI72HY2FXV) (dec_true factHGOLPQRCM2DQ) (dec_false factTMG2UB32K4ZL) (dec_false factGMR3ZWGE3XPY) (dec_false fact7SBRECTA3HHA) (dec_false factRQXVGEHOCOQH) (dec_true factRR4BQCTXGF4M) (dec_true factMZEMIR2GPFMK) (dec_true factHSONSRZVO2KH) (dec_true factJQHLNKOOL5ZK) (dec_true factC34FTMROLQD4) (dec_true factYGFSNV5TN5CP) (dec_false factLQEYCODWKPYD) (dec_false factZS5GH7ZUIYPB) (dec_true factK7Z5FIPUZQ2T) (dec_true factNKTZNE2HR6MO) (dec_false factLDPYIOECISZ7) (dec_false factNXBMU64VJM6K) (dec_false factYH3JSI3NIFHS) (dec_false factFATUPWR6VQXH) (dec_false factAJSDNJPN5HEJ) (dec_false factXICTN6OZIQO3) (dec_false factKYMYP7RZEUJR) (dec_false factIKRE6PICHQYO) (dec_false fact5MMFHK6NJHE3) (dec_true factNSQWBW55XCXW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨factE6LKE3NVDKL4, fact5TARMYFWQESF⟩, realises156⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
