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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.TsabanDSpace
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
private noncomputable abbrev spB26FD56PNOEU := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)
private noncomputable abbrev spISGMT4DAJNNB := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spOUJMQD4FG3LZ := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spOJKBE2ZUTJMA := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spQ5MVBRGW4KGK := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev spGBOJWPCP735I := (TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4DLU4ESXRCZY := (ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)
private noncomputable abbrev spXM37N6IFOFAG := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev spXV5JRSHAY6KR := (ℕ → Bool) × (TopologyByExample.ContinuumCube)
private theorem fact4WYQMGGGWPRE : ¬(Finite (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBXSG2YASWDCB : ¬(Countable (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5LKDXI22EP6A : ¬(Cardinal.mk (spQ5MVBRGW4KGK) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHTHGEMKGJ2DM : ¬(TopologyByExample.WeightAtMostContinuum (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQEW6FBFZSBZN : ¬(TopologicalSpace.MetrizableSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3LNTKNPOWMEE : ¬(TopologicalSpace.SeparableSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factTXOEWQKU35E5 : ¬(∀ S : Set (Set (spQ5MVBRGW4KGK)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK6FLAPU7GC4J : ¬(FirstCountableTopology (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact3AGWDGPMEXGY : FrechetUrysohnSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factJ6JPJ3RSHJNV («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factTGSKQR7RUFNP : SequentialSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDCC4QNC222MC Shared01.factP4NTPMIEM6TP («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7SKVZEKIWOIJ : TopologyByExample.CountablyTightSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factB5EROFDRKRVN Shared01.factI725FCJH3NVG («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factOJB6E3Y4JFO6 : TopologyByExample.RadialSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDW5VBLM4TWIX Shared01.fact3QMZTUJTHBIP («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factL4NS6VJWR57U : SeqCompactSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYGZG7QJKMZ7F Shared01.factVYGS5PGUWMYV («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factMD35DLVGIQ4Z : TopologyByExample.HasNontrivialConvergentSequence (spQ5MVBRGW4KGK) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factB2O64YOUWKJT : ¬(TopologyByExample.ContainsBetaNat (spQ5MVBRGW4KGK)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact6OWNHUPOCXLM Shared01.factQVCHBRIFVZHN («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact7WNAA3BA5U6G : ¬(PerfectlyNormalSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBHTLVAW7BRTP : ¬(TopologyByExample.HereditarilyParacompactSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LUOAQLE76T3 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDFEDD2ZSHVVU : ¬(CompletelyNormalSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factK7EQZ7JVTK5G («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZURUTQ5CVT2T : ¬(TopologyByExample.HereditarilySeparableSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5BREW45KCPHL : ¬(TopologyByExample.ScatteredSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKFBHHXQGKG22 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factERAFHBHNTGVT : ¬(ZeroDimensionalSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIHLEG57BBU3F («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK7E3JCWQMLKL : ¬(ExtremallyDisconnected (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factHD7L3DGMOTJ5 : ¬(TopologyByExample.FSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factZH65YPUVTMU3 : ¬(∃ o : LinearOrder (spQ5MVBRGW4KGK), @OrderTopology (spQ5MVBRGW4KGK) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.fact3IBJFTWI3RUR Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factICFZZNBKVOIT : ¬(TopologyByExample.DyadicSpace (spQ5MVBRGW4KGK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSOG7RDV7LHCO : ¬(TopologyByExample.EberleinCompactSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIEKGLHO7YNQF («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factTNQHBNOKYRWR : ¬(TopologyByExample.CorsonCompactSpace (spQ5MVBRGW4KGK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUWHX45Y3O24W («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h56 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionMUVINPMIHQEM : Nonempty TopologyByExample.Helly.Space := by
  have h58 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h58
private theorem factU6AMUYM3S3KO : ¬(PreconnectedSpace (spQ5MVBRGW4KGK)) :=
  have _h57 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h59 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJYCLKUQA6PUA : CompactSpace (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.fact3IBJFTWI3RUR («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factULSW5EY327YB : T2Space (spQ5MVBRGW4KGK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factCD4GP2WXJEGX («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem factL5KJQCUKPPUW : ¬(Finite (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGFMKBHEDIBQ5 : ¬(Countable (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factXSVE6KP6Y4KV : ¬(Cardinal.mk (spB26FD56PNOEU) ≤ Cardinal.continuum) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNPEG3SA7JBAB : ¬(TopologyByExample.WeightAtMostContinuum (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factUYI6RPHQB7PJ : ¬(TopologicalSpace.MetrizableSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factXB7ASEDX5CSS : ¬(TopologicalSpace.SeparableSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact6IFHTUA7FPAB : ¬(∀ S : Set (Set (spB26FD56PNOEU)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factVQKTJ2DAES2X : ¬(FirstCountableTopology (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factYWX3IQLXVRG3 : FrechetUrysohnSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2F43EBUMJVVB Shared01.factWXPKS62Q7WON («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJ5M7F7ECQW75 : SequentialSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDCC4QNC222MC Shared01.fact73A2YDVWFGEL («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factXJIHEA7SJBDI : TopologyByExample.CountablyTightSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factB5EROFDRKRVN Shared01.factWUWW5F5PLLSY («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factIDBBQ5CINQWK : TopologyByExample.RadialSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDW5VBLM4TWIX Shared01.fact3OUHSBW5XRRP («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factS72L225SMLCU : SeqCompactSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYGZG7QJKMZ7F Shared01.factVZAZKBSYJXWU («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factF32PRI6X6VPT : TopologyByExample.HasNontrivialConvergentSequence (spB26FD56PNOEU) :=
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factVZPSEOW2CANF : ¬(TopologyByExample.ContainsBetaNat (spB26FD56PNOEU)) :=
  propLogicJZ4QQWTL2QRT _ _ _ Shared01.fact6OWNHUPOCXLM Shared01.factNJHGE6OI5GIS («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDJX7V5GI56CQ : ¬(PerfectlyNormalSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJCBPG6UYEB5M : TopologyByExample.HereditarilyParacompactSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGHTAYTMPYPSB Shared01.factHTK4GAQM7FTH («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact3W6WKWAEXIVO : CompletelyNormalSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPQHVF2AGLFBD Shared01.fact5JUGEJL4I5GY («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGC4LFC2EEO22 : ¬(TopologyByExample.HereditarilySeparableSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factPXHX3YUNM4SA : ¬(TopologyByExample.ScatteredSpace (spB26FD56PNOEU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWCDE3SLWKSBI («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJDPFIEXUGIGP : ¬(ZeroDimensionalSpace (spB26FD56PNOEU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOY2RUHWNAYCK («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact2IYSA3FMWOJK : ¬(ExtremallyDisconnected (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factGDUQG2VNWZ7W : ¬(TopologyByExample.FSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDHVHI5HTMZIO : ¬(∃ o : LinearOrder (spB26FD56PNOEU), @OrderTopology (spB26FD56PNOEU) _ o.toPreorder) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factVAPGUXWYMGFY Shared01.factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factSYPH7YER5ZGF : ¬(TopologyByExample.DyadicSpace (spB26FD56PNOEU)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factYVK2EL5R3U6S : ¬(TopologyByExample.EberleinCompactSpace (spB26FD56PNOEU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDFQYBYGFA3AR («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNRGQ3ODQVXBX : ¬(TopologyByExample.CorsonCompactSpace (spB26FD56PNOEU)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCI6VL4F4WODP («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHTTN73YERMUF : Nonempty TopologyByExample.LexicographicSquare := by
  have h121 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h121
private theorem fact4FG5O3ZHNAMV : ¬(PreconnectedSpace (spB26FD56PNOEU)) :=
  have _h120 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h122 : Nonempty TopologyByExample.LexicographicSquare := conditionHTTN73YERMUF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factAEBMWGTY74WG : CompactSpace (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factVAPGUXWYMGFY («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTKUITB24OZHE : T2Space (spB26FD56PNOEU) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factTMAJ4LVCAQHY («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQ4554BANPSWP : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h130 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h130
private theorem factS7LLJBQ6RMET : ¬(Finite (spISGMT4DAJNNB)) :=
  have _h129 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h131 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factMTZ2POFHIYIR : ¬(Countable (spISGMT4DAJNNB)) :=
  have _h134 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h135 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factPXNI3FVR3RKD : ¬(Cardinal.mk (spISGMT4DAJNNB) ≤ Cardinal.continuum) :=
  have _h138 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h139 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factHCAE5OPU2WI4 : ¬(TopologyByExample.WeightAtMostContinuum (spISGMT4DAJNNB)) :=
  have _h142 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h143 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factOGYLMYMPZWO5 : ¬(TopologicalSpace.MetrizableSpace (spISGMT4DAJNNB)) :=
  have _h146 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h147 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSGSEAUCICLVJ : ¬(TopologicalSpace.SeparableSpace (spISGMT4DAJNNB)) :=
  have _h150 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.factER7QJZGDO7KY («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factWKQ5X2WFEA4T : ¬(∀ S : Set (Set (spISGMT4DAJNNB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h153 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact62OEA2XZYBCB : ¬(FirstCountableTopology (spISGMT4DAJNNB)) :=
  have _h156 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact6AFCMNORAX5T : ¬(SequentialSpace (spISGMT4DAJNNB)) :=
  have _h160 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h161 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factNYIVA6QQ2EW4 : ¬(FrechetUrysohnSpace (spISGMT4DAJNNB)) :=
  propLogicHSOW4744KAQM _ _ fact6AFCMNORAX5T (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spISGMT4DAJNNB)))
private theorem factAN3W6P5VSPGA : ¬(TopologyByExample.CountablyTightSpace (spISGMT4DAJNNB)) :=
  have _h165 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h166 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact7WHZUM2D26SG : ¬(TopologyByExample.RadialSpace (spISGMT4DAJNNB)) :=
  propLogicPJMUZAZIDRS5 _ _ _ _ _ _ _ Shared01.factFQRKGSYNHZJO Shared01.factZURRHSNF35KK Shared01.factSRRF2PPWFUPQ («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factHUQSCKSTOTIL : SeqCompactSpace (spISGMT4DAJNNB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factYGZG7QJKMZ7F Shared01.factMGP5QLGHJWZ5 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factGOJI7I5ZW2ZD : TopologyByExample.HasNontrivialConvergentSequence (spISGMT4DAJNNB) :=
  have _h173 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h174 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factXBTHZGKA47CI : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
private theorem factHEMWJ52YLN37 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicKYWSBY647C7G _ _ factXBTHZGKA47CI («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem factZXMQGIQ6CCQY : TopologyByExample.ScatteredSpace (spISGMT4DAJNNB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factJNCWB67SN4MT factHEMWJ52YLN37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact5ZH36HLZAJVV : ¬(TopologyByExample.ContainsBetaNat (spISGMT4DAJNNB)) :=
  propLogic2LID34P6SCUI _ _ factZXMQGIQ6CCQY (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (spISGMT4DAJNNB)))
private theorem factA4DEZ3QW2RCV : ¬(PerfectlyNormalSpace (spISGMT4DAJNNB)) :=
  have _h183 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factT6BD763F7HXH : ¬(TopologyByExample.HereditarilyParacompactSpace (spISGMT4DAJNNB)) :=
  have _h186 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h187 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factYG6B4VVHTXM5 : ¬(CompletelyNormalSpace (spISGMT4DAJNNB)) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ Shared01.factHZ6YPBRZK2WB Shared01.factFQRKGSYNHZJO Shared01.fact2F43EBUMJVVB Shared01.factY44TPLLBPOZS («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factZPS4V5Z5XNSC : ¬(TopologyByExample.HereditarilySeparableSpace (spISGMT4DAJNNB)) :=
  have _h192 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h193 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicAQEP42RROULG _ _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factGKIL7R4QJ35S : ZeroDimensionalSpace (spISGMT4DAJNNB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factVNEYAVCNQRSQ Shared01.factZIPIIYJQBRDN (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factRX63UG3K3AV7 : ¬(ExtremallyDisconnected (spISGMT4DAJNNB)) :=
  have _h198 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSUIFXLLSA2JA : ¬(TopologyByExample.FSpace (spISGMT4DAJNNB)) :=
  have _h201 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h202 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicAQEP42RROULG _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factUJIJEMEVABF2 : ¬(∃ o : LinearOrder (spISGMT4DAJNNB), @OrderTopology (spISGMT4DAJNNB) _ o.toPreorder) :=
  have _h205 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h206 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQZ76ERMJHLVL : ¬(TopologyByExample.DyadicSpace (spISGMT4DAJNNB)) :=
  have _h209 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h210 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factVO722QLWS2ZU : ¬(TopologyByExample.EberleinCompactSpace (spISGMT4DAJNNB)) :=
  have _h213 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h214 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact5HOKF6RUEQJ4 : ¬(TopologyByExample.CorsonCompactSpace (spISGMT4DAJNNB)) :=
  have _h217 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h218 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factIB3RLORUTLKU : ¬(PreconnectedSpace (spISGMT4DAJNNB)) :=
  have _h221 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h222 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYNUVKO4TE2EY («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factSIH6XVYBEN7W : CompactSpace (spISGMT4DAJNNB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factAIZ67CZPNW6O (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQ62JOX27PAIS : T2Space (spISGMT4DAJNNB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factCYRCHJDVSCFT Shared01.factL544KUHROBJD (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact7WWWKRNSPXR4 : ¬(Finite (spOUJMQD4FG3LZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact6HQUDNRAMTOZ : ¬(Countable (spOUJMQD4FG3LZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact4WCP62ZNK42G : TopologyByExample.HasNontrivialConvergentSequence (spOUJMQD4FG3LZ) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factXUCEQTUZWP2Z : TopologyByExample.ScatteredSpace (spOUJMQD4FG3LZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJNCWB67SN4MT factHEMWJ52YLN37 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factY3G2VEBPW6Y4 : ¬(ExtremallyDisconnected (spOUJMQD4FG3LZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factIB2KS72SAF2L : ¬(TopologyByExample.FSpace (spOUJMQD4FG3LZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factO6MRMVLAYUXH : ¬(PreconnectedSpace (spOUJMQD4FG3LZ)) :=
  have _h241 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h242 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factTAKAMYTOUVUB : ¬(Finite (sp4DLU4ESXRCZY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQZKZSIVWSWKP : ¬(Countable (sp4DLU4ESXRCZY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factRJZJRIZOB4EH : Cardinal.mk (sp4DLU4ESXRCZY) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAWA42PZE7XQ Shared01.fact6DA7ZVJVMN6T («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact73JBCZCS6WEV : TopologyByExample.WeightAtMostContinuum (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factFDD5YIK27DVA («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factMEEHM3GM6X6Y : ¬(TopologicalSpace.MetrizableSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7HCW6MERJF4L («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factWWKA7M7FQSQA : ¬(TopologicalSpace.SeparableSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRFOIPKB3SASC («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factED2XFYAAXT5G : ¬(∀ S : Set (Set (sp4DLU4ESXRCZY)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXMHSY6KLZIVK («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factIOL7KBFH76ND : FirstCountableTopology (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRNSTAMWE3J3H Shared01.factSABXJKGNF5CE («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factVS6UL6P7SZ6U : FrechetUrysohnSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRVTVRTLUXKZB Shared01.factWXPKS62Q7WON («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factJGTM4RD7H6HL : SequentialSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXCM3CNSFADM4 Shared01.fact73A2YDVWFGEL («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factQAK5RVKFOP2O : TopologyByExample.CountablyTightSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUUCO5DOJGJFC Shared01.factWUWW5F5PLLSY («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factA2SWKVHKXRKK : TopologyByExample.RadialSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHDVPNCEIFKI Shared01.fact3OUHSBW5XRRP («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factA6NTXDXWMEJQ : SeqCompactSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factVZAZKBSYJXWU («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact54MY3KJ4WXG2 : TopologyByExample.HasNontrivialConvergentSequence (sp4DLU4ESXRCZY) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factG7M2GDGULLQI : ¬(TopologyByExample.ContainsBetaNat (sp4DLU4ESXRCZY)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factEREFWQ6V76DC Shared01.factNJHGE6OI5GIS («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact5PJNOFT3WP7E : ¬(PerfectlyNormalSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIWK7GRPR53PJ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factUMGDG7L4ISQ5 : TopologyByExample.HereditarilyParacompactSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factX2VNRG3JJ6VV Shared01.factHTK4GAQM7FTH («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factDIDVYZT25ZKJ : CompletelyNormalSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKSLWHEGVZ7VW Shared01.fact5JUGEJL4I5GY («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTBDNJ7AJ2NQ7 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2J54MOTLI527 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factCNKYQCHOXJ5A : ¬(TopologyByExample.ScatteredSpace (sp4DLU4ESXRCZY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact7N5INGZ5HXQR : ¬(ZeroDimensionalSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOY2RUHWNAYCK («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factMKNC2AEKJ5AR : ¬(ExtremallyDisconnected (sp4DLU4ESXRCZY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact5BGATLF2QX5C : ¬(TopologyByExample.FSpace (sp4DLU4ESXRCZY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP2CRYINTRFRK : ∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h291 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h290 : ∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4DLU4ESXRCZY), @OrderTopology (sp4DLU4ESXRCZY) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared01.factD66FVHDWD7OV Shared01.factVAPGUXWYMGFY Shared01.fact5RWTF7NYENFW Shared01.factJ5O263T3T462 h291
    exact h290
private theorem factI2JTCDRJK2HL : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factXMHSY6KLZIVK (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)))
private theorem factCN2SYLJAFQF4 : ¬(TopologyByExample.DyadicSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ factI2JTCDRJK2HL («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factPDJJTD7KP2OR : ¬(TopologyByExample.EberleinCompactSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDFQYBYGFA3AR («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factREP3OUYFS7ZK : ¬(TopologyByExample.CorsonCompactSpace (sp4DLU4ESXRCZY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCI6VL4F4WODP («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h301 : Nonempty (ℕ → Bool) := inferInstance
  exact h301
private theorem factAD4VL74CTSD5 : ¬(PreconnectedSpace (sp4DLU4ESXRCZY)) :=
  have _h302 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h303 : Nonempty TopologyByExample.LexicographicSquare := conditionHTTN73YERMUF
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factNJUMBDJSO5GS : CompactSpace (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factVAPGUXWYMGFY («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factBBRBI7ARSIJ6 : T2Space (sp4DLU4ESXRCZY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factTMAJ4LVCAQHY («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem factTZ35M4CFM7P6 : ¬(Finite (spXM37N6IFOFAG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factG4SVSXFMDGRQ : ¬(Countable (spXM37N6IFOFAG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factAU6FJ2XEJIVY : Cardinal.mk (spXM37N6IFOFAG) ≤ Cardinal.continuum :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZAWA42PZE7XQ Shared01.factLEKF6G35IW7T («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factCPC6Q3LUHIXD : TopologyByExample.WeightAtMostContinuum (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.factP5HOSEHRKAKJ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factBEJZLGOHNG5D : ¬(TopologicalSpace.MetrizableSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGAC6U45AYHAH («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factWSTMRYZ3ZBSI : ¬(TopologicalSpace.SeparableSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOBDQG3PBW3GX («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factUUBP5DB4KRC5 : ¬(∀ S : Set (Set (spXM37N6IFOFAG)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDD45PIVKUR2P («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factVXGXFUVATNHJ : ¬(FirstCountableTopology (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHSXXWUSJ7WKL («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factQ5CVTJZNHK4A : ¬(FrechetUrysohnSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factKUBK4P4Q5P3Y : ¬(SequentialSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact7U2OIM5ZSZL4 : ¬(TopologyByExample.CountablyTightSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factTZZDL6EPP6RN : TopologyByExample.RadialSpace (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGHDVPNCEIFKI Shared01.fact2LH7U5PDNGNT («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factGEB3JFN6JQQC : SeqCompactSpace (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMHGCWFU3HG5 Shared01.factMGP5QLGHJWZ5 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factEA45OAJ75DOW : TopologyByExample.HasNontrivialConvergentSequence (spXM37N6IFOFAG) :=
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factXJIEMNTECAC4 : ¬(TopologyByExample.ContainsBetaNat (spXM37N6IFOFAG)) :=
  propLogicSDYYPOFVIXUN _ _ _ Shared01.factEREFWQ6V76DC Shared01.factNPO35C7KRHRH («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factIDGBYFHECHKM : ¬(PerfectlyNormalSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHZ6YPBRZK2WB («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factVSAAP5NTUMPI : ¬(TopologyByExample.HereditarilyParacompactSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factT7CS6XSJU4MT : CompletelyNormalSpace (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKSLWHEGVZ7VW Shared01.factMTBWGPBT4Z2B («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact3XBAA3NPCAK5 : ¬(TopologyByExample.HereditarilySeparableSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCNBA7FKZPPHI («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factAJ7OHTTYYNUO : ¬(TopologyByExample.ScatteredSpace (spXM37N6IFOFAG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factYP7HRQ7SFLP4 : ZeroDimensionalSpace (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGEQMZFXENIYF Shared01.factZIPIIYJQBRDN («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factJ4JCIYPIC6SS : ¬(ExtremallyDisconnected (spXM37N6IFOFAG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factFX37GK44GNP3 : ¬(TopologyByExample.FSpace (spXM37N6IFOFAG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factM7CUPS5PSTQ3 : ∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h356 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := OnePoint TopologyByExample.OmegaOne
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))
    have h355 : ∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder := propLogicMARAV6SXHC4R (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (spXM37N6IFOFAG), @OrderTopology (spXM37N6IFOFAG) _ o.toPreorder) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared01.factD66FVHDWD7OV Shared01.factAIZ67CZPNW6O Shared01.fact5RWTF7NYENFW Shared01.fact5EG6BHBOUQGK h356
    exact h355
private theorem factPRBSCXPC5NU6 : ¬(TopologyByExample.DyadicSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSOFVYUDEPZTM («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factK4N2M35XRLBW : ¬(TopologyByExample.EberleinCompactSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem factEYXRPWDTW7VF : ¬(TopologyByExample.CorsonCompactSpace (spXM37N6IFOFAG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact2TSKZR7JOB63 : ¬(PreconnectedSpace (spXM37N6IFOFAG)) :=
  have _h364 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h365 : Nonempty (OnePoint TopologyByExample.OmegaOne) := conditionQ4554BANPSWP
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact46OEADJ4ZMPT : CompactSpace (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD66FVHDWD7OV Shared01.factAIZ67CZPNW6O («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact3XP2YNXZWBT3 : T2Space (spXM37N6IFOFAG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factE6LKLEVN3DST Shared01.factL544KUHROBJD («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUNXNLW4PTKIB : Nonempty TopologyByExample.ContinuumCube := by
  have h373 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h373
private theorem factHXFY4SV5O4YY : ¬(Finite (spXV5JRSHAY6KR)) :=
  have _h372 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h374 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factFESY5NR7CTMY : ¬(Countable (spXV5JRSHAY6KR)) :=
  have _h377 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h378 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI4CIH7HY653J («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact7PP27BBFEAOI : ¬(Cardinal.mk (spXV5JRSHAY6KR) ≤ Cardinal.continuum) :=
  have _h381 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h382 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2HO7HLY4YHD5 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact4X2BAGBQVYJX : TopologyByExample.WeightAtMostContinuum (spXV5JRSHAY6KR) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4QQPIY6UIRTA Shared01.fact7AN7E5FVROZP (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factCBFSAIDSE2NK : ¬(TopologicalSpace.MetrizableSpace (spXV5JRSHAY6KR)) :=
  have _h387 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h388 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKYGK5RDDCL2C («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factD7A5YQ3KTR3R : TopologicalSpace.SeparableSpace (spXV5JRSHAY6KR) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factK6ZP6FDQYJS2 Shared01.factJDOIUXKPDRIO (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factW5SW3ZHSPIM7 : ∀ S : Set (Set (spXV5JRSHAY6KR)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factD7A5YQ3KTR3R (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spXV5JRSHAY6KR)))
private theorem fact6VZQWBGS6X3U : ¬(FirstCountableTopology (spXV5JRSHAY6KR)) :=
  have _h395 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factE32VTQX4CQDC («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact2TVXLKOFVJYA : ¬(SequentialSpace (spXV5JRSHAY6KR)) :=
  have _h399 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h400 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factS6ABBSYRORPS («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factGB7KCCJU6WSJ : ¬(FrechetUrysohnSpace (spXV5JRSHAY6KR)) :=
  propLogicHSOW4744KAQM _ _ fact2TVXLKOFVJYA (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spXV5JRSHAY6KR)))
private theorem factPB2UONORRUMM : ¬(TopologyByExample.CountablyTightSpace (spXV5JRSHAY6KR)) :=
  have _h404 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h405 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factEHPASVSTPCOC («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factZX4WQ4D5NPMU : ¬(TopologyByExample.RadialSpace (spXV5JRSHAY6KR)) :=
  have _h408 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h409 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6OKYGISUKMIL («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factPNORORZDQESI : ¬(SeqCompactSpace (spXV5JRSHAY6KR)) :=
  have _h412 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h413 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW4YYHW3DIBXH («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factET2MIURLZAER : TopologyByExample.HasNontrivialConvergentSequence (spXV5JRSHAY6KR) :=
  have _h416 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h417 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogic6MSAPPXFRMD7 _ _ _ Shared01.factGPIYWK2LOKOY («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact237NWHAX2WN2 : TopologyByExample.ContainsBetaNat (spXV5JRSHAY6KR) :=
  have _h420 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h421 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicZFEE2RHE6WBL _ _ _ Shared01.factBFKT7AJ4ANJR («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factGEX2PVYLRC7A : ¬(PerfectlyNormalSpace (spXV5JRSHAY6KR)) :=
  have _h424 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.fact2HKYZ53EGEC6 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factURYBVF2KRMHA : ¬(TopologyByExample.HereditarilyParacompactSpace (spXV5JRSHAY6KR)) :=
  have _h427 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h428 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factIU2LDTKF4KUE («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact2363TMZJ3N5X : ¬(CompletelyNormalSpace (spXV5JRSHAY6KR)) :=
  have _h431 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ Shared01.factB4MSE6J7AVFC («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factY7SU5M6IQPCZ : ¬(TopologyByExample.HereditarilySeparableSpace (spXV5JRSHAY6KR)) :=
  have _h434 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h435 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factLQXZBE3EB473 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factIZJ35CSMCXQL : ¬(TopologyByExample.ScatteredSpace (spXV5JRSHAY6KR)) :=
  have _h438 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h439 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factN7BQDY7N6JQW : ¬(ZeroDimensionalSpace (spXV5JRSHAY6KR)) :=
  have _h442 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h443 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDJKT3LRN2HKN («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factVHRCVAXT6QBU : ¬(ExtremallyDisconnected (spXV5JRSHAY6KR)) :=
  have _h446 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicFMFBO3QBI4TO _ _ Shared01.factYROHH5PF4ZNI («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact7BZVG3UQLRUL : ¬(TopologyByExample.FSpace (spXV5JRSHAY6KR)) :=
  have _h449 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h450 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicAQEP42RROULG _ _ _ Shared01.fact6JGW7JXF7SEC («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factJWYDCGAYLOGT : ¬(∃ o : LinearOrder (spXV5JRSHAY6KR), @OrderTopology (spXV5JRSHAY6KR) _ o.toPreorder) :=
  have _h453 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h454 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicR6F25WCI4NXW _ _ _ _ _ Shared01.factFOH5VJXEUVIA Shared01.factHK5TIWP6YFNR («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factBNRCMKRLPAQR : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factDCUJ4DFITFDL (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem factPWQUE22DE7DD : TopologyByExample.DyadicSpace (spXV5JRSHAY6KR) :=
  propLogicZ5QG5UVBVFQI _ _ _ factBNRCMKRLPAQR Shared01.factGKJEL4QTUVVQ (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factRFLCN2KMDS5T : ¬(TopologyByExample.EberleinCompactSpace (spXV5JRSHAY6KR)) :=
  have _h461 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h462 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFE22QDB5OKHF («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factRSAIQ27EQHWB : ¬(TopologyByExample.CorsonCompactSpace (spXV5JRSHAY6KR)) :=
  have _h465 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h466 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicEORSNBC7IGRK _ _ _ Shared01.factC32RDM2CHI6R («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factZT4U4KCRTRPE : ¬(PreconnectedSpace (spXV5JRSHAY6KR)) :=
  have _h469 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h470 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factJRJBRT4DDHKW : CompactSpace (spXV5JRSHAY6KR) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factD66FVHDWD7OV Shared01.factFOH5VJXEUVIA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem factTYBGUIMU42BF : T2Space (spXV5JRSHAY6KR) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factE6LKLEVN3DST Shared01.factFAWZ44ORGYQK (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact6C43A57HJWUN : ¬(Finite (spOJKBE2ZUTJMA)) :=
  have _h477 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h478 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factFQKAQDVCYZC7 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factSKAKXT2ERZXJ : ¬(Countable (spOJKBE2ZUTJMA)) :=
  have _h481 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h482 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factWH6HOEJ2V4Q6 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDNSCZ2JFDBHQ : ¬(Cardinal.mk (spOJKBE2ZUTJMA) ≤ Cardinal.continuum) :=
  have _h485 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factRCP4VE54YVPK : ¬(TopologyByExample.WeightAtMostContinuum (spOJKBE2ZUTJMA)) :=
  have _h489 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h490 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factGHXVCKOI6VIM : ¬(TopologicalSpace.MetrizableSpace (spOJKBE2ZUTJMA)) :=
  have _h493 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h494 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factVVNV3FSUCPYZ : ¬(TopologicalSpace.SeparableSpace (spOJKBE2ZUTJMA)) :=
  have _h497 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.factER7QJZGDO7KY («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factANPPOCR2WV2J : ¬(∀ S : Set (Set (spOJKBE2ZUTJMA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h500 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXNPGB56ULH4V : ¬(FirstCountableTopology (spOJKBE2ZUTJMA)) :=
  have _h503 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.factDTVAOUG7MAUL («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHMVMRS6URIQ3 : TopologyByExample.CorsonCompactSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factC2LD6EID6CN2 Shared01.factC2LD6EID6CN2 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2ZH3OK6E7QC7 : FrechetUrysohnSpace (spOJKBE2ZUTJMA) :=
  propLogic2ONNXVYZFURY _ _ factHMVMRS6URIQ3 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (spOJKBE2ZUTJMA)))
private theorem fact7GKFVWANJ3FK : SequentialSpace (spOJKBE2ZUTJMA) :=
  propLogic2ONNXVYZFURY _ _ fact2ZH3OK6E7QC7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spOJKBE2ZUTJMA)))
private theorem fact3QZVJT7Z6KG6 : TopologyByExample.CountablyTightSpace (spOJKBE2ZUTJMA) :=
  propLogic2CKVCYCDIU7Q _ _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factCYRCHJDVSCFT Shared01.factB5EROFDRKRVN Shared01.factB5EROFDRKRVN («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXNCCEVWYSINN : TopologyByExample.RadialSpace (spOJKBE2ZUTJMA) :=
  propLogic2ONNXVYZFURY _ _ fact2ZH3OK6E7QC7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (spOJKBE2ZUTJMA)))
private theorem factQNU6XZHXF4O3 : SeqCompactSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factYGZG7QJKMZ7F Shared01.factYGZG7QJKMZ7F (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7E5Y4N575UNR : TopologyByExample.HasNontrivialConvergentSequence (spOJKBE2ZUTJMA) :=
  have _h518 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h519 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicWXYVPW27YQUA _ _ Shared01.factSRRF2PPWFUPQ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factIXQLNWVXE333 : TopologyByExample.ScatteredSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factJNCWB67SN4MT Shared01.factJNCWB67SN4MT (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCPVB6OZLPKF3 : ¬(TopologyByExample.ContainsBetaNat (spOJKBE2ZUTJMA)) :=
  propLogic2LID34P6SCUI _ _ factIXQLNWVXE333 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (spOJKBE2ZUTJMA)))
private theorem factKTHAATXKVVZ3 : ¬(PerfectlyNormalSpace (spOJKBE2ZUTJMA)) :=
  have _h526 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factYF4QLG6RI7AJ : T2Space (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factCYRCHJDVSCFT Shared01.factCYRCHJDVSCFT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factFPJFXVFQIPDT : ¬(CompletelyNormalSpace (spOJKBE2ZUTJMA)) :=
  propLogicIEN7F4XGOQ2R _ _ _ _ _ Shared01.factEQKV4KHPLLF3 Shared01.factFQRKGSYNHZJO Shared01.fact2F43EBUMJVVB Shared01.factY44TPLLBPOZS («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2N5SGYR5I7XC : ¬(TopologyByExample.HereditarilyParacompactSpace (spOJKBE2ZUTJMA)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYF4QLG6RI7AJ factFPJFXVFQIPDT (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (spOJKBE2ZUTJMA)))
private theorem fact7PRFWFOUB55X : ¬(TopologyByExample.HereditarilySeparableSpace (spOJKBE2ZUTJMA)) :=
  have _h535 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h536 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicLIG2RHEBCTDD _ _ Shared01.factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLDMGSH6CEO2U : ZeroDimensionalSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factVNEYAVCNQRSQ Shared01.factVNEYAVCNQRSQ (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2VJHZXUYWIWM : ¬(ExtremallyDisconnected (spOJKBE2ZUTJMA)) :=
  have _h541 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicFMFBO3QBI4TO _ _ Shared01.fact4TQE5EMTVIBU («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factV5BHDCQC2HDR : ¬(TopologyByExample.FSpace (spOJKBE2ZUTJMA)) :=
  have _h544 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h545 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicLIG2RHEBCTDD _ _ Shared01.factQJ3OAQK5RQHC («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCPTOZ6HZLG5G : ¬(∃ o : LinearOrder (spOJKBE2ZUTJMA), @OrderTopology (spOJKBE2ZUTJMA) _ o.toPreorder) :=
  have _h548 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h549 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicUSHU6F4T2OID _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOWR5RUAFFOXI : ¬(TopologyByExample.DyadicSpace (spOJKBE2ZUTJMA)) :=
  have _h552 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h553 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factXL5FRITCNBE5 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factWWW56CVAMOCZ : TopologyByExample.EberleinCompactSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.factD2LAZ6SLI7FY Shared01.factD2LAZ6SLI7FY (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factEMJO4AYDS7QS : ¬(PreconnectedSpace (spOJKBE2ZUTJMA)) :=
  have _h558 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  have _h559 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic7PWUW42FGD5U _ _ Shared01.factYNUVKO4TE2EY («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factC7HRHNAUIZYB : CompactSpace (spOJKBE2ZUTJMA) :=
  propLogic4Q5CNDSGR3JZ _ _ Shared01.fact4WJLSJXGPYTC Shared01.fact4WJLSJXGPYTC (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHOMVSXPXXRRC : ¬(Finite (spGBOJWPCP735I)) :=
  have _h564 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h565 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOHPRJDA7YIRE («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factNMFCWLFZQ6QS : ¬(Countable (spGBOJWPCP735I)) :=
  have _h568 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h569 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXJDGACULZMVI («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factWGUP62QA4C7Z : ¬(Cardinal.mk (spGBOJWPCP735I) ≤ Cardinal.continuum) :=
  have _h572 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h573 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2HO7HLY4YHD5 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6DIUGTA3YBK7 : TopologyByExample.WeightAtMostContinuum (spGBOJWPCP735I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7AN7E5FVROZP Shared01.factB7Q2SONAZNSJ (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factEX2YAZDZZPOG : ¬(TopologicalSpace.MetrizableSpace (spGBOJWPCP735I)) :=
  have _h578 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h579 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKYGK5RDDCL2C («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact5GMJAHQAERFU : TopologicalSpace.SeparableSpace (spGBOJWPCP735I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJDOIUXKPDRIO Shared01.factSSZ5MT6TJ7TC (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factWM2FTFVA54DA : ∀ S : Set (Set (spGBOJWPCP735I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact5GMJAHQAERFU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (spGBOJWPCP735I)))
private theorem factZDYSNXADFBX3 : ¬(FirstCountableTopology (spGBOJWPCP735I)) :=
  have _h586 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ Shared01.factE32VTQX4CQDC («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact2XTAAKYJ5DPO : ¬(SequentialSpace (spGBOJWPCP735I)) :=
  have _h590 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h591 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.factS6ABBSYRORPS («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factU4UBRVCWWXW5 : ¬(FrechetUrysohnSpace (spGBOJWPCP735I)) :=
  propLogicHSOW4744KAQM _ _ fact2XTAAKYJ5DPO (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (spGBOJWPCP735I)))
private theorem factIBPHS5N26XXX : ¬(TopologyByExample.CountablyTightSpace (spGBOJWPCP735I)) :=
  have _h595 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h596 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.factEHPASVSTPCOC («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6KZEVT3S2YBH : ¬(TopologyByExample.RadialSpace (spGBOJWPCP735I)) :=
  have _h599 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h600 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6OKYGISUKMIL («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBU63A6JNDDDA : ¬(SeqCompactSpace (spGBOJWPCP735I)) :=
  have _h603 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h604 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4YYHW3DIBXH («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factMBV2BHVGSUJV : TopologyByExample.HasNontrivialConvergentSequence (spGBOJWPCP735I) :=
  have _h607 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h608 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicVQRFM6QVM4GF _ _ _ Shared01.factWY4UQR5BWIAG («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factQFXNFES23FIR : TopologyByExample.ContainsBetaNat (spGBOJWPCP735I) :=
  have _h611 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h612 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicAEAR3JOLIVIF _ _ _ Shared01.factBFKT7AJ4ANJR («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6EVTA73O2LPJ : ¬(PerfectlyNormalSpace (spGBOJWPCP735I)) :=
  have _h615 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ Shared01.fact2HKYZ53EGEC6 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUPGF3MQFYCCW : ¬(TopologyByExample.HereditarilyParacompactSpace (spGBOJWPCP735I)) :=
  have _h618 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h619 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.factIU2LDTKF4KUE («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factXVXCQTIU77SK : ¬(CompletelyNormalSpace (spGBOJWPCP735I)) :=
  have _h622 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ Shared01.factB4MSE6J7AVFC («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factDKGT7E2VJGZL : ¬(TopologyByExample.HereditarilySeparableSpace (spGBOJWPCP735I)) :=
  have _h625 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h626 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.factLQXZBE3EB473 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factBFCD72QWYDET : ¬(TopologyByExample.ScatteredSpace (spGBOJWPCP735I)) :=
  have _h629 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h630 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2RLT4PHHV6CK («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factIAD22TBHOUEC : ¬(ZeroDimensionalSpace (spGBOJWPCP735I)) :=
  have _h633 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h634 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDJKT3LRN2HKN («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factX7S3W24CZMPC : ¬(ExtremallyDisconnected (spGBOJWPCP735I)) :=
  have _h637 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFMFBO3QBI4TO _ _ Shared01.factMLJIFNBXEYDZ («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factH2QCIQGKFUR4 : ¬(TopologyByExample.FSpace (spGBOJWPCP735I)) :=
  have _h640 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h641 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicNACS6WE5I6RT _ _ _ Shared01.factMBYB7BLQAXG5 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factK7K5ZN2MEPZ6 : ¬(∃ o : LinearOrder (spGBOJWPCP735I), @OrderTopology (spGBOJWPCP735I) _ o.toPreorder) :=
  have _h644 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h645 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicUDR2UYFCEUGC _ _ _ _ _ Shared01.factFOH5VJXEUVIA Shared01.factHK5TIWP6YFNR («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact6262GOCNONK2 : ¬(TopologyByExample.DyadicSpace (spGBOJWPCP735I)) :=
  have _h648 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h649 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGFBWPIXXCZBY («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact37DZGLLOIH6B : ¬(TopologyByExample.EberleinCompactSpace (spGBOJWPCP735I)) :=
  have _h652 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h653 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFE22QDB5OKHF («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factUWZTAUYEU3F7 : ¬(TopologyByExample.CorsonCompactSpace (spGBOJWPCP735I)) :=
  have _h656 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h657 : Nonempty TopologyByExample.Helly.Space := conditionMUVINPMIHQEM
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factC32RDM2CHI6R («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factCWPQW55KZIHI : PreconnectedSpace (spGBOJWPCP735I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJ4KGQ6XFB6NR Shared01.fact6IRTXPYGLMN7 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factFNI2VQTJAKQW : CompactSpace (spGBOJWPCP735I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factFOH5VJXEUVIA Shared01.fact3IBJFTWI3RUR (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factSYEONCYYMVFZ : T2Space (spGBOJWPCP735I) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factFAWZ44ORGYQK Shared01.factCD4GP2WXJEGX (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem factJNQAS4K46L2G : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicSquare) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicSquare_not_hasCountableDispersionSet
private theorem factIMXRTS4PWGPG : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factJNQAS4K46L2G (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.LexicographicSquare)))
private theorem factS4K2O7LIUERN : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factIMXRTS4PWGPG (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.LexicographicSquare)))
private theorem factUOTVWEITLQWO : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
private theorem fact5CIFJ77UID22 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared01.factR75275RWXWFY factUOTVWEITLQWO (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)))
private theorem factVFAALRT6ZRAK : ¬(AlexandrovDiscrete TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ fact5CIFJ77UID22 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)))
private theorem factRMCFBON44BAS : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogicOW3YLCBCYJKC _ _ _ Shared01.factSABXJKGNF5CE factVFAALRT6ZRAK (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
private theorem factZEJNZUMUW6XZ : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factXMHSY6KLZIVK (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact46MYDL2OGH7R : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogicYBXLQPAK6EFF _ _ _ Shared01.factR75275RWXWFY factZEJNZUMUW6XZ (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem factCUCZYZZPCSWB : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ Shared01.factVAPGUXWYMGFY Shared01.factTMAJ4LVCAQHY factS4K2O7LIUERN Shared01.factNJHGE6OI5GIS (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4))
-- 0000000011111100000000000000: sum(fort-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact4WYQMGGGWPRE, factBXSG2YASWDCB, fact5LKDXI22EP6A, factHTHGEMKGJ2DM, factQEW6FBFZSBZN, fact3LNTKNPOWMEE, factTXOEWQKU35E5, factK6FLAPU7GC4J, fact3AGWDGPMEXGY, factTGSKQR7RUFNP, fact7SKVZEKIWOIJ, factOJB6E3Y4JFO6, factL4NS6VJWR57U, factMD35DLVGIQ4Z, factB2O64YOUWKJT, fact7WNAA3BA5U6G, factBHTLVAW7BRTP, factDFEDD2ZSHVVU, factZURUTQ5CVT2T, fact5BREW45KCPHL, factERAFHBHNTGVT, factK7E3JCWQMLKL, factHD7L3DGMOTJ5, factZH65YPUVTMU3, factICFZZNBKVOIT, factSOG7RDV7LHCO, factTNQHBNOKYRWR, factU6AMUYM3S3KO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16128 : Nat).testBit i.val) :=
  Core.mk_realises 16128 (dec_false fact4WYQMGGGWPRE) (dec_false factBXSG2YASWDCB) (dec_false fact5LKDXI22EP6A) (dec_false factHTHGEMKGJ2DM) (dec_false factQEW6FBFZSBZN) (dec_false fact3LNTKNPOWMEE) (dec_false factTXOEWQKU35E5) (dec_false factK6FLAPU7GC4J) (dec_true fact3AGWDGPMEXGY) (dec_true factTGSKQR7RUFNP) (dec_true fact7SKVZEKIWOIJ) (dec_true factOJB6E3Y4JFO6) (dec_true factL4NS6VJWR57U) (dec_true factMD35DLVGIQ4Z) (dec_false factB2O64YOUWKJT) (dec_false fact7WNAA3BA5U6G) (dec_false factBHTLVAW7BRTP) (dec_false factDFEDD2ZSHVVU) (dec_false factZURUTQ5CVT2T) (dec_false fact5BREW45KCPHL) (dec_false factERAFHBHNTGVT) (dec_false factK7E3JCWQMLKL) (dec_false factHD7L3DGMOTJ5) (dec_false factZH65YPUVTMU3) (dec_false factICFZZNBKVOIT) (dec_false factSOG7RDV7LHCO) (dec_false factTNQHBNOKYRWR) (dec_false factU6AMUYM3S3KO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨factJYCLKUQA6PUA, factULSW5EY327YB⟩, realises10⟩
-- 0000000011111100110000000000: sum(fort-two-to-c, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨factL5KJQCUKPPUW, factGFMKBHEDIBQ5, factXSVE6KP6Y4KV, factNPEG3SA7JBAB, factUYI6RPHQB7PJ, factXB7ASEDX5CSS, fact6IFHTUA7FPAB, factVQKTJ2DAES2X, factYWX3IQLXVRG3, factJ5M7F7ECQW75, factXJIHEA7SJBDI, factIDBBQ5CINQWK, factS72L225SMLCU, factF32PRI6X6VPT, factVZPSEOW2CANF, factDJX7V5GI56CQ, factJCBPG6UYEB5M, fact3W6WKWAEXIVO, factGC4LFC2EEO22, factPXHX3YUNM4SA, factJDPFIEXUGIGP, fact2IYSA3FMWOJK, factGDUQG2VNWZ7W, factDHVHI5HTMZIO, factSYPH7YER5ZGF, factYVK2EL5R3U6S, factNRGQ3ODQVXBX, fact4FG5O3ZHNAMV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212736 : Nat).testBit i.val) :=
  Core.mk_realises 212736 (dec_false factL5KJQCUKPPUW) (dec_false factGFMKBHEDIBQ5) (dec_false factXSVE6KP6Y4KV) (dec_false factNPEG3SA7JBAB) (dec_false factUYI6RPHQB7PJ) (dec_false factXB7ASEDX5CSS) (dec_false fact6IFHTUA7FPAB) (dec_false factVQKTJ2DAES2X) (dec_true factYWX3IQLXVRG3) (dec_true factJ5M7F7ECQW75) (dec_true factXJIHEA7SJBDI) (dec_true factIDBBQ5CINQWK) (dec_true factS72L225SMLCU) (dec_true factF32PRI6X6VPT) (dec_false factVZPSEOW2CANF) (dec_false factDJX7V5GI56CQ) (dec_true factJCBPG6UYEB5M) (dec_true fact3W6WKWAEXIVO) (dec_false factGC4LFC2EEO22) (dec_false factPXHX3YUNM4SA) (dec_false factJDPFIEXUGIGP) (dec_false fact2IYSA3FMWOJK) (dec_false factGDUQG2VNWZ7W) (dec_false factDHVHI5HTMZIO) (dec_false factSYPH7YER5ZGF) (dec_false factYVK2EL5R3U6S) (dec_false factNRGQ3ODQVXBX) (dec_false fact4FG5O3ZHNAMV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨factAEBMWGTY74WG, factTKUITB24OZHE⟩, realises25⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨factS7LLJBQ6RMET, factMTZ2POFHIYIR, factPXNI3FVR3RKD, factHCAE5OPU2WI4, factOGYLMYMPZWO5, factSGSEAUCICLVJ, factWKQ5X2WFEA4T, fact62OEA2XZYBCB, factNYIVA6QQ2EW4, fact6AFCMNORAX5T, factAN3W6P5VSPGA, fact7WHZUM2D26SG, factHUQSCKSTOTIL, factGOJI7I5ZW2ZD, fact5ZH36HLZAJVV, factA4DEZ3QW2RCV, factT6BD763F7HXH, factYG6B4VVHTXM5, factZPS4V5Z5XNSC, factZXMQGIQ6CCQY, factGKIL7R4QJ35S, factRX63UG3K3AV7, factSUIFXLLSA2JA, factUJIJEMEVABF2, factQZ76ERMJHLVL, factVO722QLWS2ZU, fact5HOKF6RUEQJ4, factIB3RLORUTLKU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false factS7LLJBQ6RMET) (dec_false factMTZ2POFHIYIR) (dec_false factPXNI3FVR3RKD) (dec_false factHCAE5OPU2WI4) (dec_false factOGYLMYMPZWO5) (dec_false factSGSEAUCICLVJ) (dec_false factWKQ5X2WFEA4T) (dec_false fact62OEA2XZYBCB) (dec_false factNYIVA6QQ2EW4) (dec_false fact6AFCMNORAX5T) (dec_false factAN3W6P5VSPGA) (dec_false fact7WHZUM2D26SG) (dec_true factHUQSCKSTOTIL) (dec_true factGOJI7I5ZW2ZD) (dec_false fact5ZH36HLZAJVV) (dec_false factA4DEZ3QW2RCV) (dec_false factT6BD763F7HXH) (dec_false factYG6B4VVHTXM5) (dec_false factZPS4V5Z5XNSC) (dec_true factZXMQGIQ6CCQY) (dec_true factGKIL7R4QJ35S) (dec_false factRX63UG3K3AV7) (dec_false factSUIFXLLSA2JA) (dec_false factUJIJEMEVABF2) (dec_false factQZ76ERMJHLVL) (dec_false factVO722QLWS2ZU) (dec_false fact5HOKF6RUEQJ4) (dec_false factIB3RLORUTLKU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨factSIH6XVYBEN7W, factQ62JOX27PAIS⟩, realises60⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact7WWWKRNSPXR4, fact6HQUDNRAMTOZ, Shared01.factNYJO34GWZUEZ, Shared01.factT2AUFA56DNSJ, Shared01.factGCAGJQERCYSW, Shared01.factDPDRZAWTH7FS, Shared01.fact2NFOSIXEIDZR, Shared01.factL2WAII3MJK56, Shared01.factF42NMY2N4JIV, Shared01.factBPHNV4U2EARN, Shared01.factKZMQEVBT5TNY, Shared01.fact6KRODGVNXVJM, Shared01.factY5UFCXZV2M3N, fact4WCP62ZNK42G, Shared01.fact2BWIWUGMXA5K, Shared01.factBTEYCEFW4QQQ, Shared01.factK6IEOVML4IIM, Shared01.factEZSBPIMHYRNX, Shared01.factRSX7KJA24Q45, factXUCEQTUZWP2Z, Shared01.fact6CCNVU4PXHJ7, factY3G2VEBPW6Y4, factIB2KS72SAF2L, Shared01.fact6U6QZAVHYWNP, Shared01.factOJRYBSU4GOX2, Shared01.factIOA3GNBTDCYB, Shared01.factJLG5AZFGZMT2, factO6MRMVLAYUXH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact7WWWKRNSPXR4) (dec_false fact6HQUDNRAMTOZ) (dec_false Shared01.factNYJO34GWZUEZ) (dec_false Shared01.factT2AUFA56DNSJ) (dec_false Shared01.factGCAGJQERCYSW) (dec_false Shared01.factDPDRZAWTH7FS) (dec_false Shared01.fact2NFOSIXEIDZR) (dec_false Shared01.factL2WAII3MJK56) (dec_false Shared01.factF42NMY2N4JIV) (dec_false Shared01.factBPHNV4U2EARN) (dec_false Shared01.factKZMQEVBT5TNY) (dec_true Shared01.fact6KRODGVNXVJM) (dec_true Shared01.factY5UFCXZV2M3N) (dec_true fact4WCP62ZNK42G) (dec_false Shared01.fact2BWIWUGMXA5K) (dec_false Shared01.factBTEYCEFW4QQQ) (dec_false Shared01.factK6IEOVML4IIM) (dec_true Shared01.factEZSBPIMHYRNX) (dec_false Shared01.factRSX7KJA24Q45) (dec_true factXUCEQTUZWP2Z) (dec_true Shared01.fact6CCNVU4PXHJ7) (dec_false factY3G2VEBPW6Y4) (dec_false factIB2KS72SAF2L) (dec_false Shared01.fact6U6QZAVHYWNP) (dec_false Shared01.factOJRYBSU4GOX2) (dec_false Shared01.factIOA3GNBTDCYB) (dec_false Shared01.factJLG5AZFGZMT2) (dec_false factO6MRMVLAYUXH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨Shared01.factLG6YCSK2LA6P, Shared01.factOWSKD5YBZ25H⟩, realises71⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨factTAKAMYTOUVUB, factQZKZSIVWSWKP, factRJZJRIZOB4EH, fact73JBCZCS6WEV, factMEEHM3GM6X6Y, factWWKA7M7FQSQA, factED2XFYAAXT5G, factIOL7KBFH76ND, factVS6UL6P7SZ6U, factJGTM4RD7H6HL, factQAK5RVKFOP2O, factA2SWKVHKXRKK, factA6NTXDXWMEJQ, fact54MY3KJ4WXG2, factG7M2GDGULLQI, fact5PJNOFT3WP7E, factUMGDG7L4ISQ5, factDIDVYZT25ZKJ, factTBDNJ7AJ2NQ7, factCNKYQCHOXJ5A, fact7N5INGZ5HXQR, factMKNC2AEKJ5AR, fact5BGATLF2QX5C, factP2CRYINTRFRK, factCN2SYLJAFQF4, factPDJJTD7KP2OR, factREP3OUYFS7ZK, factAD4VL74CTSD5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false factTAKAMYTOUVUB) (dec_false factQZKZSIVWSWKP) (dec_true factRJZJRIZOB4EH) (dec_true fact73JBCZCS6WEV) (dec_false factMEEHM3GM6X6Y) (dec_false factWWKA7M7FQSQA) (dec_false factED2XFYAAXT5G) (dec_true factIOL7KBFH76ND) (dec_true factVS6UL6P7SZ6U) (dec_true factJGTM4RD7H6HL) (dec_true factQAK5RVKFOP2O) (dec_true factA2SWKVHKXRKK) (dec_true factA6NTXDXWMEJQ) (dec_true fact54MY3KJ4WXG2) (dec_false factG7M2GDGULLQI) (dec_false fact5PJNOFT3WP7E) (dec_true factUMGDG7L4ISQ5) (dec_true factDIDVYZT25ZKJ) (dec_false factTBDNJ7AJ2NQ7) (dec_false factCNKYQCHOXJ5A) (dec_false fact7N5INGZ5HXQR) (dec_false factMKNC2AEKJ5AR) (dec_false fact5BGATLF2QX5C) (dec_true factP2CRYINTRFRK) (dec_false factCN2SYLJAFQF4) (dec_false factPDJJTD7KP2OR) (dec_false factREP3OUYFS7ZK) (dec_false factAD4VL74CTSD5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨factNJUMBDJSO5GS, factBBRBI7ARSIJ6⟩, realises84⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨factTZ35M4CFM7P6, factG4SVSXFMDGRQ, factAU6FJ2XEJIVY, factCPC6Q3LUHIXD, factBEJZLGOHNG5D, factWSTMRYZ3ZBSI, factUUBP5DB4KRC5, factVXGXFUVATNHJ, factQ5CVTJZNHK4A, factKUBK4P4Q5P3Y, fact7U2OIM5ZSZL4, factTZZDL6EPP6RN, factGEB3JFN6JQQC, factEA45OAJ75DOW, factXJIEMNTECAC4, factIDGBYFHECHKM, factVSAAP5NTUMPI, factT7CS6XSJU4MT, fact3XBAA3NPCAK5, factAJ7OHTTYYNUO, factYP7HRQ7SFLP4, factJ4JCIYPIC6SS, factFX37GK44GNP3, factM7CUPS5PSTQ3, factPRBSCXPC5NU6, factK4N2M35XRLBW, factEYXRPWDTW7VF, fact2TSKZR7JOB63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false factTZ35M4CFM7P6) (dec_false factG4SVSXFMDGRQ) (dec_true factAU6FJ2XEJIVY) (dec_true factCPC6Q3LUHIXD) (dec_false factBEJZLGOHNG5D) (dec_false factWSTMRYZ3ZBSI) (dec_false factUUBP5DB4KRC5) (dec_false factVXGXFUVATNHJ) (dec_false factQ5CVTJZNHK4A) (dec_false factKUBK4P4Q5P3Y) (dec_false fact7U2OIM5ZSZL4) (dec_true factTZZDL6EPP6RN) (dec_true factGEB3JFN6JQQC) (dec_true factEA45OAJ75DOW) (dec_false factXJIEMNTECAC4) (dec_false factIDGBYFHECHKM) (dec_false factVSAAP5NTUMPI) (dec_true factT7CS6XSJU4MT) (dec_false fact3XBAA3NPCAK5) (dec_false factAJ7OHTTYYNUO) (dec_true factYP7HRQ7SFLP4) (dec_false factJ4JCIYPIC6SS) (dec_false factFX37GK44GNP3) (dec_true factM7CUPS5PSTQ3) (dec_false factPRBSCXPC5NU6) (dec_false factK4N2M35XRLBW) (dec_false factEYXRPWDTW7VF) (dec_false fact2TSKZR7JOB63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact46OEADJ4ZMPT, fact3XP2YNXZWBT3⟩, realises88⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨factHXFY4SV5O4YY, factFESY5NR7CTMY, fact7PP27BBFEAOI, fact4X2BAGBQVYJX, factCBFSAIDSE2NK, factD7A5YQ3KTR3R, factW5SW3ZHSPIM7, fact6VZQWBGS6X3U, factGB7KCCJU6WSJ, fact2TVXLKOFVJYA, factPB2UONORRUMM, factZX4WQ4D5NPMU, factPNORORZDQESI, factET2MIURLZAER, fact237NWHAX2WN2, factGEX2PVYLRC7A, factURYBVF2KRMHA, fact2363TMZJ3N5X, factY7SU5M6IQPCZ, factIZJ35CSMCXQL, factN7BQDY7N6JQW, factVHRCVAXT6QBU, fact7BZVG3UQLRUL, factJWYDCGAYLOGT, factPWQUE22DE7DD, factRFLCN2KMDS5T, factRSAIQ27EQHWB, factZT4U4KCRTRPE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false factHXFY4SV5O4YY) (dec_false factFESY5NR7CTMY) (dec_false fact7PP27BBFEAOI) (dec_true fact4X2BAGBQVYJX) (dec_false factCBFSAIDSE2NK) (dec_true factD7A5YQ3KTR3R) (dec_true factW5SW3ZHSPIM7) (dec_false fact6VZQWBGS6X3U) (dec_false factGB7KCCJU6WSJ) (dec_false fact2TVXLKOFVJYA) (dec_false factPB2UONORRUMM) (dec_false factZX4WQ4D5NPMU) (dec_false factPNORORZDQESI) (dec_true factET2MIURLZAER) (dec_true fact237NWHAX2WN2) (dec_false factGEX2PVYLRC7A) (dec_false factURYBVF2KRMHA) (dec_false fact2363TMZJ3N5X) (dec_false factY7SU5M6IQPCZ) (dec_false factIZJ35CSMCXQL) (dec_false factN7BQDY7N6JQW) (dec_false factVHRCVAXT6QBU) (dec_false fact7BZVG3UQLRUL) (dec_false factJWYDCGAYLOGT) (dec_true factPWQUE22DE7DD) (dec_false factRFLCN2KMDS5T) (dec_false factRSAIQ27EQHWB) (dec_false factZT4U4KCRTRPE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨factJRJBRT4DDHKW, factTYBGUIMU42BF⟩, realises94⟩
-- 0000000011111100000110000110: product(fort-two-to-c, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact6C43A57HJWUN, factSKAKXT2ERZXJ, factDNSCZ2JFDBHQ, factRCP4VE54YVPK, factGHXVCKOI6VIM, factVVNV3FSUCPYZ, factANPPOCR2WV2J, factXNPGB56ULH4V, fact2ZH3OK6E7QC7, fact7GKFVWANJ3FK, fact3QZVJT7Z6KG6, factXNCCEVWYSINN, factQNU6XZHXF4O3, fact7E5Y4N575UNR, factCPVB6OZLPKF3, factKTHAATXKVVZ3, fact2N5SGYR5I7XC, factFPJFXVFQIPDT, fact7PRFWFOUB55X, factIXQLNWVXE333, factLDMGSH6CEO2U, fact2VJHZXUYWIWM, factV5BHDCQC2HDR, factCPTOZ6HZLG5G, factOWR5RUAFFOXI, factWWW56CVAMOCZ, factHMVMRS6URIQ3, factEMJO4AYDS7QS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  Core.mk_realises 102252288 (dec_false fact6C43A57HJWUN) (dec_false factSKAKXT2ERZXJ) (dec_false factDNSCZ2JFDBHQ) (dec_false factRCP4VE54YVPK) (dec_false factGHXVCKOI6VIM) (dec_false factVVNV3FSUCPYZ) (dec_false factANPPOCR2WV2J) (dec_false factXNPGB56ULH4V) (dec_true fact2ZH3OK6E7QC7) (dec_true fact7GKFVWANJ3FK) (dec_true fact3QZVJT7Z6KG6) (dec_true factXNCCEVWYSINN) (dec_true factQNU6XZHXF4O3) (dec_true fact7E5Y4N575UNR) (dec_false factCPVB6OZLPKF3) (dec_false factKTHAATXKVVZ3) (dec_false fact2N5SGYR5I7XC) (dec_false factFPJFXVFQIPDT) (dec_false fact7PRFWFOUB55X) (dec_true factIXQLNWVXE333) (dec_true factLDMGSH6CEO2U) (dec_false fact2VJHZXUYWIWM) (dec_false factV5BHDCQC2HDR) (dec_false factCPTOZ6HZLG5G) (dec_false factOWR5RUAFFOXI) (dec_true factWWW56CVAMOCZ) (dec_true factHMVMRS6URIQ3) (dec_false factEMJO4AYDS7QS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨factC7HRHNAUIZYB, factYF4QLG6RI7AJ⟩, realises121⟩
-- 0011011111111100000000000001: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) ∧ (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (FrechetUrysohnSpace TopologyByExample.Helly.Space) ∧ (SequentialSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) ∧ (SeqCompactSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.Helly.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space)) ∧ (PreconnectedSpace TopologyByExample.Helly.Space) := ⟨Shared01.factJZCPSUPY3D7S, Shared01.factRMK44LP7DE5L, Shared01.factEMGS4N55NZXA, Shared01.factB7Q2SONAZNSJ, Shared01.fact65CBKLQEFMP6, Shared01.factSSZ5MT6TJ7TC, Shared01.factER6KDFUKZQIX, Shared01.factA63NVSGGRKAG, Shared01.factJ6JPJ3RSHJNV, Shared01.factP4NTPMIEM6TP, Shared01.factI725FCJH3NVG, Shared01.fact3QMZTUJTHBIP, Shared01.factVYGS5PGUWMYV, Shared01.factWUNE4IIRDDG3, Shared01.factQVCHBRIFVZHN, Shared01.factNLV2U3WPK5HJ, Shared01.fact3LUOAQLE76T3, Shared01.factK7EQZ7JVTK5G, Shared01.fact4DGTQ2BEY3LT, Shared01.factKFBHHXQGKG22, Shared01.factIHLEG57BBU3F, Shared01.fact5RDMA5SGTLY2, Shared01.factKHRMCBE752CR, Shared01.factGPLGFUPIBT24, Shared01.factGFBWPIXXCZBY, Shared01.factIEKGLHO7YNQF, Shared01.factUWHX45Y3O24W, Shared01.fact6IRTXPYGLMN7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  Core.mk_realises 134234092 (dec_false Shared01.factJZCPSUPY3D7S) (dec_false Shared01.factRMK44LP7DE5L) (dec_true Shared01.factEMGS4N55NZXA) (dec_true Shared01.factB7Q2SONAZNSJ) (dec_false Shared01.fact65CBKLQEFMP6) (dec_true Shared01.factSSZ5MT6TJ7TC) (dec_true Shared01.factER6KDFUKZQIX) (dec_true Shared01.factA63NVSGGRKAG) (dec_true Shared01.factJ6JPJ3RSHJNV) (dec_true Shared01.factP4NTPMIEM6TP) (dec_true Shared01.factI725FCJH3NVG) (dec_true Shared01.fact3QMZTUJTHBIP) (dec_true Shared01.factVYGS5PGUWMYV) (dec_true Shared01.factWUNE4IIRDDG3) (dec_false Shared01.factQVCHBRIFVZHN) (dec_false Shared01.factNLV2U3WPK5HJ) (dec_false Shared01.fact3LUOAQLE76T3) (dec_false Shared01.factK7EQZ7JVTK5G) (dec_false Shared01.fact4DGTQ2BEY3LT) (dec_false Shared01.factKFBHHXQGKG22) (dec_false Shared01.factIHLEG57BBU3F) (dec_false Shared01.fact5RDMA5SGTLY2) (dec_false Shared01.factKHRMCBE752CR) (dec_false Shared01.factGPLGFUPIBT24) (dec_false Shared01.factGFBWPIXXCZBY) (dec_false Shared01.factIEKGLHO7YNQF) (dec_false Shared01.factUWHX45Y3O24W) (dec_true Shared01.fact6IRTXPYGLMN7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234092 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, ⟨Shared01.fact3IBJFTWI3RUR, Shared01.factCD4GP2WXJEGX⟩, realises144⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨factHOMVSXPXXRRC, factNMFCWLFZQ6QS, factWGUP62QA4C7Z, fact6DIUGTA3YBK7, factEX2YAZDZZPOG, fact5GMJAHQAERFU, factWM2FTFVA54DA, factZDYSNXADFBX3, factU4UBRVCWWXW5, fact2XTAAKYJ5DPO, factIBPHS5N26XXX, fact6KZEVT3S2YBH, factBU63A6JNDDDA, factMBV2BHVGSUJV, factQFXNFES23FIR, fact6EVTA73O2LPJ, factUPGF3MQFYCCW, factXVXCQTIU77SK, factDKGT7E2VJGZL, factBFCD72QWYDET, factIAD22TBHOUEC, factX7S3W24CZMPC, factH2QCIQGKFUR4, factK7K5ZN2MEPZ6, fact6262GOCNONK2, fact37DZGLLOIH6B, factUWZTAUYEU3F7, factCWPQW55KZIHI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false factHOMVSXPXXRRC) (dec_false factNMFCWLFZQ6QS) (dec_false factWGUP62QA4C7Z) (dec_true fact6DIUGTA3YBK7) (dec_false factEX2YAZDZZPOG) (dec_true fact5GMJAHQAERFU) (dec_true factWM2FTFVA54DA) (dec_false factZDYSNXADFBX3) (dec_false factU4UBRVCWWXW5) (dec_false fact2XTAAKYJ5DPO) (dec_false factIBPHS5N26XXX) (dec_false fact6KZEVT3S2YBH) (dec_false factBU63A6JNDDDA) (dec_true factMBV2BHVGSUJV) (dec_true factQFXNFES23FIR) (dec_false fact6EVTA73O2LPJ) (dec_false factUPGF3MQFYCCW) (dec_false factXVXCQTIU77SK) (dec_false factDKGT7E2VJGZL) (dec_false factBFCD72QWYDET) (dec_false factIAD22TBHOUEC) (dec_false factX7S3W24CZMPC) (dec_false factH2QCIQGKFUR4) (dec_false factK7K5ZN2MEPZ6) (dec_false fact6262GOCNONK2) (dec_false fact37DZGLLOIH6B) (dec_false factUWZTAUYEU3F7) (dec_true factCWPQW55KZIHI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨factFNI2VQTJAKQW, factSYEONCYYMVFZ⟩, realises151⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨factS4K2O7LIUERN, factIMXRTS4PWGPG, Shared01.fact6DA7ZVJVMN6T, Shared01.factFDD5YIK27DVA, Shared01.fact7HCW6MERJF4L, Shared01.factRFOIPKB3SASC, Shared01.factXMHSY6KLZIVK, Shared01.factSABXJKGNF5CE, Shared01.factWXPKS62Q7WON, Shared01.fact73A2YDVWFGEL, Shared01.factWUWW5F5PLLSY, Shared01.fact3OUHSBW5XRRP, Shared01.factVZAZKBSYJXWU, factRMCFBON44BAS, Shared01.factNJHGE6OI5GIS, Shared01.factIWK7GRPR53PJ, Shared01.factHTK4GAQM7FTH, Shared01.fact5JUGEJL4I5GY, Shared01.fact2J54MOTLI527, Shared01.factWCDE3SLWKSBI, Shared01.factOY2RUHWNAYCK, fact46MYDL2OGH7R, factCUCZYZZPCSWB, Shared01.factJ5O263T3T462, factI2JTCDRJK2HL, Shared01.factDFQYBYGFA3AR, Shared01.factCI6VL4F4WODP, Shared01.factR75275RWXWFY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false factS4K2O7LIUERN) (dec_false factIMXRTS4PWGPG) (dec_true Shared01.fact6DA7ZVJVMN6T) (dec_true Shared01.factFDD5YIK27DVA) (dec_false Shared01.fact7HCW6MERJF4L) (dec_false Shared01.factRFOIPKB3SASC) (dec_false Shared01.factXMHSY6KLZIVK) (dec_true Shared01.factSABXJKGNF5CE) (dec_true Shared01.factWXPKS62Q7WON) (dec_true Shared01.fact73A2YDVWFGEL) (dec_true Shared01.factWUWW5F5PLLSY) (dec_true Shared01.fact3OUHSBW5XRRP) (dec_true Shared01.factVZAZKBSYJXWU) (dec_true factRMCFBON44BAS) (dec_false Shared01.factNJHGE6OI5GIS) (dec_false Shared01.factIWK7GRPR53PJ) (dec_true Shared01.factHTK4GAQM7FTH) (dec_true Shared01.fact5JUGEJL4I5GY) (dec_false Shared01.fact2J54MOTLI527) (dec_false Shared01.factWCDE3SLWKSBI) (dec_false Shared01.factOY2RUHWNAYCK) (dec_false fact46MYDL2OGH7R) (dec_false factCUCZYZZPCSWB) (dec_true Shared01.factJ5O263T3T462) (dec_false factI2JTCDRJK2HL) (dec_false Shared01.factDFQYBYGFA3AR) (dec_false Shared01.factCI6VL4F4WODP) (dec_true Shared01.factR75275RWXWFY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨Shared01.factVAPGUXWYMGFY, Shared01.factTMAJ4LVCAQHY⟩, realises164⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
